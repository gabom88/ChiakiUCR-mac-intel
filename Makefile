CXX = clang++
SWIFTC = swiftc

# Arquitecturas a compilar. Por defecto, la del Mac actual (x86_64 = Intel, arm64 = Apple Silicon).
# Binario universal: make clean && make ARCHS="x86_64 arm64"
ARCHS ?= $(shell uname -m)
MACOS_MIN = 13.0

ARCH_LABEL = $(if $(word 2,$(ARCHS)),universal,$(strip $(ARCHS)))
RELEASE_ZIP = Chiaki-UCR-macOS-$(ARCH_LABEL).zip

PLUGIN_SRC = plugin/libchiaki_ucr.mm
PLUGIN_OUT = plugin/libchiaki_ucr.dylib
SHARED_HDR = plugin/chiaki_ucr_shared.h

APP_SRC = app/ChiakiUCRApp.swift
APP_OUT = Chiaki-UCR.app/Contents/MacOS/Chiaki-UCR
APP_SLICES = $(foreach a,$(ARCHS),build/$(a)/Chiaki-UCR)

all: $(PLUGIN_OUT) $(APP_OUT)

$(PLUGIN_OUT): $(PLUGIN_SRC) $(SHARED_HDR)
	$(CXX) -dynamiclib -std=c++17 -O2 $(foreach a,$(ARCHS),-arch $(a)) \
		-mmacosx-version-min=$(MACOS_MIN) \
		-framework Cocoa -framework CoreGraphics -framework Carbon \
		$(PLUGIN_SRC) -o $(PLUGIN_OUT)
	codesign --force --sign - $(PLUGIN_OUT)

# swiftc compila una sola arquitectura por invocación; lipo las une después
build/%/Chiaki-UCR: $(APP_SRC) $(SHARED_HDR)
	mkdir -p $(dir $@)
	TMPDIR=/tmp $(SWIFTC) -O -parse-as-library -module-cache-path /tmp/swift-module-cache \
		-target $*-apple-macosx$(MACOS_MIN) \
		-import-objc-header $(SHARED_HDR) \
		$(APP_SRC) -o $@

$(APP_OUT): $(APP_SLICES) $(PLUGIN_OUT) app/Info.plist
	mkdir -p Chiaki-UCR.app/Contents/MacOS Chiaki-UCR.app/Contents/Frameworks Chiaki-UCR.app/Contents/Resources
	cp app/Info.plist Chiaki-UCR.app/Contents/Info.plist
	cp app/AppIcon.icns Chiaki-UCR.app/Contents/Resources/AppIcon.icns
	cp app/AppIcon.png Chiaki-UCR.app/Contents/Resources/AppIcon.png
	cp $(PLUGIN_OUT) Chiaki-UCR.app/Contents/Frameworks/
	lipo -create $(APP_SLICES) -output $(APP_OUT)
	rm -f Chiaki-UCR.app/Icon*
	xattr -cr Chiaki-UCR.app
	codesign --force --deep --sign - Chiaki-UCR.app

release: all
	rm -f $(RELEASE_ZIP)
	ditto -c -k --sequesterRsrc --keepParent Chiaki-UCR.app $(RELEASE_ZIP)
	@echo "Release bundle created: $(RELEASE_ZIP)"

clean:
	rm -rf $(PLUGIN_OUT) $(APP_OUT) build Chiaki-UCR.app/Contents/Frameworks Chiaki-UCR-macOS-*.zip

.PHONY: all release clean
