## 简体中文版

- 支持 Apple 芯片 Mac（如 M1、M2），要求 macOS 13 或更高版本。应用安装包不包含 chiaki-ng，请先把它安装到 `/Applications/chiaki-ng.app`。
- [Releases](../../releases)：下载 `Chiaki-UCR-macOS-arm64.zip`，解压得到 `Chiaki-UCR.app`。下载后可用同一目录的 `.sha256` 文件校验。
- [Actions](../../actions/workflows/build-macos.yml)：没有正式版本时，可在成功的构建页面底部 **Artifacts** 下载。解开外层归档后，再解开其中的应用 ZIP。
- 构建采用临时签名，未经 Apple 公证。只从你信任的仓库下载；macOS 可能会提示确认。
- 推送到 `main`、针对 `main` 的 PR 或手动运行会生成下载包。推送 `v*` 标签会把同一份已验证的 ZIP 和校验文件发布到 Releases。发布新版本时请同时更新 `app/Info.plist` 中的版本号。
- 本版增加键位配置，但不改变内置预设的键位、灵敏度默认值或插件行为。保留原作者及 MIT 许可。

### 自定义键位配置

- 修改按键下拉框会立即生效，并自动写入 `~/Library/Application Support/Chiaki-UCR/keymap.json`。重开应用会加载该文件。
- 点击「打开配置位置」可在 Finder 找到配置。如果还没有文件，会先以当前键位生成一份。[示例配置](examples/keymap.gta-vi.json) 可用作 GTA VI 映射模板。
- 直接编辑 JSON 后，点击「重新读取自定义键位」。切换内置预设不覆盖磁盘上的自定义配置；再次点重新读取即可恢复。
- 配置中 `None` 表示不绑定额外键盘键；不改变 L2/R2 的固定鼠标按键。保留 `version` 和 `bindings` 的全部字段，只改键名。WASD 移动、F8/F6 等固定输入不在本配置范围内，其中 A 仅用于左移，不提供额外绑定。无效配置不会覆盖原文件。

---

<p align="center">
  <img src="assets/logo.png" alt="Chiaki-UCR Logo" width="180" style="border-radius: 50%;">
</p>

<h1 align="center">Chiaki-UCR para macOS</h1>

<p align="center">
  <b>Mapeador nativo de Ratón y Teclado a DualSense Virtual de PlayStation para chiaki-ng en Apple Silicon</b>
</p>

<p align="center">
  <a href="https://github.com/ChrystianLozano/ChiakiUCR/releases/latest">
    <img src="https://img.shields.io/github/v/release/ChrystianLozano/ChiakiUCR?style=for-the-badge&color=007AFF&logo=apple" alt="Última Versión">
  </a>
  <img src="https://img.shields.io/badge/Platform-macOS%20(Apple%20Silicon)-black?style=for-the-badge&logo=apple" alt="macOS Apple Silicon">
  <img src="https://img.shields.io/badge/License-MIT-green?style=for-the-badge" alt="Licencia MIT">
  <a href="https://www.paypal.com/donate/?hosted_button_id=2J23ZH6FKZDN2">
    <img src="https://img.shields.io/badge/Donate-PayPal-00457C?style=for-the-badge&logo=paypal" alt="Donar con PayPal">
  </a>
  <img src="https://img.shields.io/badge/Target-chiaki--ng-blueviolet?style=for-the-badge" alt="chiaki-ng">
</p>

---

## 📖 Acerca del Proyecto

**Chiaki-UCR** es un sistema compuesto por un **plugin nativo C++/Objective-C++** inyectado por `DYLD_INSERT_LIBRARIES` y una **aplicación de control en SwiftUI** para macOS. Permite jugar en tu PlayStation (PS5 / PS4) mediante **[chiaki-ng](https://github.com/streetpea/chiaki-ng)** utilizando tu **ratón y teclado** como si fueran un mando **DualSense** real.

A diferencia de soluciones externas lentas o que requieren drivers de kernel pesados, Chiaki-UCR se integra directamente con el subsistema virtual de **SDL2** (`SDL_VirtualJoystickDesc`) a **125 Hz**, logrando latencia imperceptible, emulación precisa del stick analógico derecho y compatibilidad directa con Remote Play.

<p align="center">
  <img src="assets/screenshot.png" alt="Chiaki-UCR Panel de Control" width="850">
</p>

---

## ✨ Características Principales

* **🕹️ Emulación DualSense Virtual Nativa (125 Hz):** Chiaki detecta un control PlayStation DualSense real gracias a la API de SDL2, sin emuladores de gamepad externos.
* **🎯 Motor Anti-Deadzone y Curva de Ratón:**
  * Compensación de la zona muerta interna de juegos de PS5 (0 a 100%).
  * Ajuste de sensibilidad independiente para ejes X e Y.
  * Multiplicador ADS para apuntar con precisión (clic derecho).
  * Curvas de respuesta (lineal / exponencial) y suavizado de micro-movimientos.
* **🚗 Modo Vehículo Inteligente (F6):** Conduce en juegos estilo GTA VI alternando el modo vehículo donde `W` se convierte en acelerador analógico (`R2`), `S` en freno/reversa (`L2`) y las flechas Arriba/Abajo controlan el cabeceo en aeronaves y motos.
* **⚡ Telemetría y Monitoreo en Tiempo Real:** La app SwiftUI se sincroniza a alta velocidad con el plugin inyectado mediante memoria compartida POSIX (`/tmp/chiaki_ucr_state.shm`).
* **🔒 Captura de Cursor Fluida:** Alterna el bloqueo/liberación del puntero en cualquier momento con `F8` (o `Option + M`).
* **🎨 Perfiles Rápidos:** Cambia entre perfiles optimizados para *Shooters / FPS* (*Arc Raiders*) y el esquema oficial de *GTA VI*.

---

## 📥 Descarga e Instalación Rápida

### 1. Requisitos Previos
* Mac con procesador **Apple Silicon (M1 / M2 / M3 / M4)** con macOS 13 (Ventura) o posterior.
* Tener instalado **[chiaki-ng](https://github.com/streetpea/chiaki-ng/releases)** en tu carpeta de `/Applications/chiaki-ng.app`.

### 2. Descargar la App
1. Ve a la sección de **[Releases](https://github.com/ChrystianLozano/ChiakiUCR/releases/latest)**.
2. Descarga el archivo **`Chiaki-UCR-macOS-arm64.zip`**.
3. Descomprímelo y arrastra **`Chiaki-UCR.app`** a tu carpeta `/Applications`.

### 3. Permitir la Ejecución en macOS (Gatekeeper)
Al ser una aplicación de código abierto descargada de internet sin firma de pago de Apple, macOS puede mostrar el aviso *"La aplicación está dañada y no se puede abrir"* o bloquearla. Para habilitarla de inmediato:

Abre la **Terminal** de tu Mac y ejecuta:

```bash
xattr -cr /Applications/Chiaki-UCR.app
```

> **Nota sobre Permisos:** Cuando abras la app y bloquees el ratón por primera vez, macOS puede solicitar permisos de **Accesibilidad** o **Monitorización de entrada** (*Ajustes del Sistema > Privacidad y Seguridad*). Acéptalos para que el cursor y las teclas se capturen correctamente durante la sesión de juego.

---

## 🎮 Guía de Uso

1. Abre **`Chiaki-UCR.app`**.
2. En la barra superior, haz clic en el botón azul **"Abrir chiaki-ng con UCR"**.
   * Chiaki-ng se abrirá automáticamente con el plugin DualSense inyectado.
3. Inicia la transmisión con tu PS5 o PS4 en chiaki-ng.
4. **Atajos en partida:**
   * **`F8`** (o **`Option + M`**): Bloquea el ratón dentro del juego y activa el control DualSense. Vuelve a presionarlo para liberar el cursor y usar tu Mac normalmente.
   * **`F6`**: Alterna el **Modo Conducción / Vehículo** (W = Acelerar R2 / S = Frenar L2).

### ⌨️ Mapeo de Teclas (Perfil GTA VI & Shooter Híbrido)

| Botón DualSense | Tecla / Acción | Funciones en GTA VI (9 Modos) |
| :--- | :--- | :--- |
| **Stick Izquierdo (Movimiento)** | `W`, `A`, `S`, `D` (`Ctrl Izq` = Caminar lento) | Moverse / Girar (En Modo Vehículo `F6`: `Flechas ↑/↓` = Cabeceo aeronave) |
| **Stick Derecho (Cámara / Mirilla)** | Movimiento del **Ratón** | Mirar / Apuntar con precisión |
| **L2 (Gatillo Izquierdo)** | **Clic Derecho** (En Vehículo `F6`: `S`) | Apuntar / Interactuar, Frenar/Reversa, Desacelerar, Freno Izq Paracaídas |
| **R2 (Gatillo Derecho)** | **Clic Izquierdo** (En Vehículo `F6`: `W`) | Disparar, Agarrar (Melee), Acelerar, Pedalear, Freno Der Paracaídas |
| **L3 (Stick Izquierdo Click)** | `Shift Izquierdo` | **Correr** (A pie / Apuntando), **Claxon/Nitro**, **Tren de aterrizaje**, **Nadar rápido** |
| **Cruz (X)** | `Espacio` | **Saltar/Trepar**, **Bloquear/Esquivar**, **Freno de mano**, **Ascender** (Nado), **Abrir paracaídas** |
| **Círculo (O)** | `C` (o Botón Ratón 4) | **Agacharse**, **Faros** (Vehículo), **Virar Derecha** (Aeronave), **Salto de conejo** (Bici) |
| **Cuadrado (□)** | `F` (Alternativa: `R`) | **Cuerpo a cuerpo / Golpear/Patear**, **Virar Izquierda** (Aeronave) |
| **Triángulo (△)** | `E` (o Rueda Arriba) | **Interactuar**, **Cambiar rápido de arma** (Al apuntar), **Salir de vehículo**, **Soltar paracaídas** |
| **L1 (Bumper Izquierdo)** | `Tab` (En Shooter: `Q`) | **Enfundar** (A pie/Vehículo), **Inventario / Rueda radial** (Al apuntar) |
| **R1 (Bumper Derecho)** | `Q` (En Shooter: `G` / Botón Ratón 5) | **Cubrirse** (A pie), **Lanzamiento rápido** (Al apuntar), **Disparar** (Vehículo/Aeronave/Bici), **Descender** (Nado) |
| **R3 (Stick Derecho Click)** | `V` (o Clic Central del ratón) | **Mirar atrás**, **Trayectoria de lanzamiento** (Al apuntar) |
| **D-Pad Arriba (↑)** | `1` o `Flecha Arriba` | **Celular**, **Acercar Zoom** (Al apuntar) |
| **D-Pad Derecha (→)** | `2`, `Flecha Derecha` o `Rueda Abajo` | **Controles del Radio**, **Cambiar de lado/hombro** (Al apuntar), **Indicar Derecha** |
| **D-Pad Abajo (↓)** | `3` o `Flecha Abajo` | **Objetivo / Minimapa**, **Alejar Zoom** (Al apuntar) |
| **D-Pad Izquierda (←)** | `4` o `Flecha Izquierda` | **Detonar Explosivos**, **Menú de Pareja**, **Indicar Izquierda** |
| **Touchpad Click** | `M` (En Shooter: `Tab`) | **Mapa** |
| **Options** | `P` o `Enter` | **Pausa** |

> **🎡 Asistente de Rueda de Armas:** mientras mantienes `L1`, el ratón mueve un cursor virtual que deja el stick derecho apuntando al elemento elegido (no regresa al centro al detener el ratón). Se activa/desactiva y se ajusta su sensibilidad desde la app.

*Todos los controles y sensibilidades se pueden ajustar en tiempo real desde el panel de control de la app.*

---

## 🛠️ Compilación desde el Código Fuente

Si deseas compilar el proyecto tú mismo:

```bash
# 1. Clonar el repositorio
git clone https://github.com/ChrystianLozano/ChiakiUCR.git
cd ChiakiUCR

# 2. Compilar la aplicación y el plugin dylib
make

# 3. (Opcional) Empaquetar el ZIP de distribución
make release
```

El ejecutable quedará generado en `Chiaki-UCR.app`.

---

## 📄 Licencia

Este proyecto está distribuido bajo la licencia **MIT**. Consulta el archivo [LICENSE](LICENSE) para más información.

---

<p align="center">
  Desarrollado con ❤️ por <a href="https://github.com/ChrystianLozano">Chrystian Lozano</a> (<a href="mailto:hola@chrystian.dev">hola@chrystian.dev</a>)<br>
  <a href="https://www.paypal.com/donate/?hosted_button_id=2J23ZH6FKZDN2">☕ <b>Apoya el proyecto con una donación en PayPal</b></a>
</p>
