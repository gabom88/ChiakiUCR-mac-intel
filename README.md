<p align="center">
  <img src="assets/logo.png" alt="Logo de Chiaki-UCR" width="160">
</p>

<h1 align="center">Chiaki-UCR para Mac con Intel</h1>

<p align="center">
  <b>Juega a tu PS5 o PS4 en el Mac con ratón y teclado, como si fueran un mando DualSense.</b>
</p>

Esta es una adaptación para **Mac con procesador Intel** de [Chiaki-UCR](https://github.com/ChrystianLozano/ChiakiUCR), creado por Chrystian Lozano para Apple Silicon. Funciona junto a [chiaki-ng](https://github.com/chiaki-ng/chiaki-ng), la app que transmite la consola a tu Mac.

<p align="center">
  <img src="assets/panel.png" alt="Panel de control de Chiaki-UCR" width="850">
</p>

**Contenido:** [Requisitos](#requisitos) · [Instalación](#instalación) · [Guía de uso](#guía-de-uso) · [Controles](#controles) · [Ajustes](#ajustes) · [Solución de problemas](#solución-de-problemas) · [Cambios frente al original](#cambios-frente-al-original)

## Requisitos

- Un Mac con Intel y **macOS 15 (Sequoia)** o posterior.
- Una PS5 o PS4 con el **Uso a distancia** activado.
- Conexión a internet para la instalación (unos 200 MB, más las herramientas de Apple si no las tienes).

## Instalación

1. Abre la **Terminal** y descarga el proyecto:

   ```bash
   git clone https://github.com/gabom88/ChiakiUCR-mac-intel.git ~/ChiakiUCR-mac-intel
   ```

   Si el Mac te pide instalar las herramientas de desarrollo, acepta y repite el comando cuando termine.

2. Ejecuta el instalador:

   ```bash
   bash ~/ChiakiUCR-mac-intel/instalar-intel.command
   ```

El instalador descarga chiaki-ng 1.10.0 si no lo tienes, compila Chiaki-UCR y deja las dos apps en Aplicaciones.

> [!IMPORTANT]
> **No actualices chiaki-ng.** La 1.10.0 es la última versión para Intel; las siguientes solo funcionan en Apple Silicon.

## Guía de uso

### 1. Prepara la consola (solo la primera vez)

En la PS5, entra en **Ajustes > Sistema > Uso a distancia** y activa **Activar Uso a distancia**. Ahí mismo, **Vincular dispositivo** muestra el código que te pedirá chiaki-ng.

### 2. Abre chiaki-ng desde Chiaki-UCR

Abre **Chiaki-UCR** y pulsa el botón azul **Abrir chiaki-ng con UCR**. Ábrelo siempre así: si abres chiaki-ng por su cuenta, el ratón y el teclado no funcionarán como mando.

Cuando el indicador de arriba se pone **verde**, el mando virtual está activo.

<p align="center">
  <img src="assets/panel-conectado.png" alt="Panel con el indicador verde: conectado a chiaki-ng" width="850">
</p>

### 3. Conecta con la consola

En chiaki-ng, elige tu consola. La primera vez tendrás que registrarla con el código del paso 1. Si macOS pide acceso a la **red local**, acéptalo: sin él no encontrará la consola.

La primera vez, chiaki-ng también pregunta si quieres crear un acceso directo en Steam. Pulsa **No** (o la tecla `C`, que es Círculo).

<p align="center">
  <img src="assets/permiso-red.png" alt="Permiso de red local de macOS y aviso de Steam en chiaki-ng" width="700">
</p>

### 4. Elige un perfil

En el panel de Chiaki-UCR, pulsa **Arc Raiders** (juegos de disparos) o **GTA VI**. Después puedes cambiar cualquier tecla en la lista de la derecha.

### 5. Juega

Con la ventana de chiaki-ng delante:

| Atajo | Con Touch Bar | Qué hace |
| :--- | :--- | :--- |
| `F8` | `Option + M` | Captura o suelta el ratón |
| `F6` | `Option + B` | Activa o desactiva el modo vehículo |

El teclado funciona siempre; el ratón, solo mientras está capturado. Al cambiar de app o pulsar `Cmd`, el ratón se suelta solo.

Un indicador en la parte inferior de chiaki-ng muestra el estado. En **verde**, el ratón está capturado:

<p align="center">
  <img src="assets/chiaki.png" alt="chiaki-ng con el indicador verde de ratón y teclado activos" width="850">
</p>

## Controles

| Mando | Perfil Arc Raiders | Perfil GTA VI |
| :--- | :--- | :--- |
| Stick izquierdo | `W` `A` `S` `D` | `W` `A` `S` `D` |
| Caminar despacio | `Control` izquierdo | `Control` izquierdo |
| Stick derecho | Ratón | Ratón |
| L2 (apuntar) | Clic derecho | Clic derecho |
| R2 (disparar) | Clic izquierdo | Clic izquierdo |
| Cruz | `Espacio` | `Espacio` |
| Círculo | `C` o botón 4 del ratón | `C` o botón 4 del ratón |
| Cuadrado | `R` o `F` | `F` o `R` |
| Triángulo | `E` o rueda arriba | `E` o rueda arriba |
| L1 | `Q` | `Tab` |
| R1 | `G` o botón 5 del ratón | `Q` o botón 5 del ratón |
| L3 | `Shift` izquierdo | `Shift` izquierdo |
| R3 | `V` o clic central | `V` o clic central |
| Panel táctil | `Tab` | `M` |
| Options | `M` o `Enter` | `P` o `Enter` |
| Share | `F12` | `F12` |
| Botón PS | `F10` | `F10` |
| Cruceta ↑ → ↓ ← | `1` `2` `3` `4` o flechas | `1` `2` `3` `4` o flechas |

La rueda hacia abajo también pulsa la cruceta derecha.

**Modo vehículo:** `W` acelera (R2), `S` frena (L2), `A` y `D` giran, y las flechas ↑ y ↓ controlan el cabeceo de aeronaves y motos.

**Rueda de armas:** mantén L1 y mueve el ratón hacia el arma; el stick se queda apuntando ahí hasta que sueltes la tecla.

## Ajustes

Los cambios se aplican al momento y se guardan solos, también al reiniciar el Mac.

| Ajuste | Para qué sirve |
| :--- | :--- |
| Sensibilidad X / Y | Velocidad de la cámara. Empieza por aquí. |
| Mult. Apuntado | Reduce la velocidad al apuntar con clic derecho. |
| Zona Muerta y Compensación | Súbelas si los movimientos pequeños no mueven la cámara; bájalas si salta. |
| Curva Exponencial | Por debajo de 1 responde antes; por encima, da más precisión en movimientos cortos. |
| Suavizado | Quita temblor a cambio de un poco de retraso. |

## Solución de problemas

- **El indicador sigue naranja.** Cierra chiaki-ng y ábrelo con el botón azul de Chiaki-UCR.
- **No encuentra la consola.** Comprueba que está en la misma red y que chiaki-ng tiene permiso en *Ajustes del Sistema > Privacidad y seguridad > Red local*.
- **macOS dice que la app está dañada o no la deja abrir.** Ejecuta en la Terminal:

  ```bash
  xattr -cr /Applications/chiaki-ng.app /Applications/Chiaki-UCR.app
  ```

- **El vídeo se ve mal o en negro.** En los ajustes de vídeo de chiaki-ng, cambia el renderizador de Vulkan a **OpenGL**.
- **Touch Bar sin F10 o F12.** Mantén pulsada `fn`, o fija las teclas de función en *Ajustes del Sistema > Teclado > Ajustes de la Touch Bar*.

### Actualizar

Usa la Terminal; la descarga que ofrece la app es la original, solo para Apple Silicon.

```bash
git -C ~/ChiakiUCR-mac-intel pull
```

```bash
bash ~/ChiakiUCR-mac-intel/instalar-intel.command
```

La versión instalada aparece en **Acerca de**:

<p align="center">
  <img src="assets/acerca.png" alt="Ventana Acerca de" width="420">
</p>

## Cambios frente al original

- Compila para Intel y tiene instalador propio.
- Atajo `Option + B` para el modo vehículo, pensado para la Touch Bar.
- Los ajustes y las teclas se conservan al cerrar la app o reiniciar.
- Cámara estable con trackpad y ratones lentos.
- `Option + M` ya no abre la pausa o el mapa, `Cmd` suelta todos los botones y las flechas en modo vehículo ya no pulsan la cruceta.
- Avisos cuando falta chiaki-ng, no es compatible o no carga el plugin.
- El indicador ya no tapa los botones de chiaki-ng.
- El archivo de estado compartido es privado para cada usuario.

## Compilar a mano

```bash
make
```

El resultado queda en `Chiaki-UCR.app`. Para un binario universal (Intel y Apple Silicon):

```bash
make clean && make ARCHS="x86_64 arm64"
```

## Créditos y licencia

Proyecto original de [Chrystian Lozano](https://github.com/ChrystianLozano/ChiakiUCR); puedes [apoyarle con una donación](https://www.paypal.com/donate/?hosted_button_id=2J23ZH6FKZDN2). Licencia [MIT](LICENSE). No está afiliado con Sony ni con chiaki-ng.
