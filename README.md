<p align="center">
  <img src="assets/logo.png" alt="Chiaki-UCR 图标" width="160">
</p>

# Chiaki-UCR for macOS

在 Apple 芯片 Mac 上，用键盘和鼠标通过 [chiaki-ng](https://github.com/chiaki-ng/chiaki-ng) 串流控制 PS5 或 PS4。UCR 提供 SwiftUI 控制面板，插件在兼容的 chiaki-ng 进程里创建 SDL2 虚拟 DualSense。键鼠输入会映射到手柄，不是把游戏变成原生键鼠版。**无需破解主机。**

[下载中文版](../../releases) · [自动构建](../../actions/workflows/build-macos.yml) · [示例键位](examples/keymap.gta-vi.json) · [原项目](https://github.com/ChrystianLozano/ChiakiUCR)

## 安装与初次使用

1. 使用 Apple 芯片 Mac（arm64）。UCR 的构建目标是 macOS 13+；搭配 **chiaki-ng 1.10.1** 时，其[上游要求](https://github.com/chiaki-ng/chiaki-ng/releases/tag/v1.10.1)是 **macOS 15+**。这不是每种系统和 SDL 组合的兼容保证。
2. 从上游安装 chiaki-ng，并先单独启动、配对主机、确认可以串流。当前 UCR 启动器查找的路径是 `/Applications/chiaki-ng.app`。
3. 从本仓库 [Releases](../../releases) 下载 `Chiaki-UCR-macOS-arm64.zip`。这是 UCR 应用包，不含 chiaki-ng。若同时下载了校验文件，在下载目录运行：
   ```bash
   shasum -a 256 -c Chiaki-UCR-macOS-arm64.zip.sha256
   ```
   没有正式发布时，也可从成功的 [Actions](../../actions/workflows/build-macos.yml) 运行页面下载构建产物，解开外层 ZIP 后再解压应用 ZIP。不要把 GitHub 自动生成的 **Source code** 压缩包当作应用。
4. 解压，将 `Chiaki-UCR.app` 拖到「应用程序」。更新时先退出 UCR 和 chiaki-ng，再在 Finder 中选择「替换」。键位文件在应用包之外，不会被替换操作删除。临时签名的新构建仍可能需要重新授权，并非同名覆盖就能继承。
5. 打开 UCR，点「打开 chiaki-ng（启用 UCR）」，再在 chiaki-ng 中连接主机。按照系统提示，仅向确实需要授权且来源可信的应用授予「输入监控」或「辅助功能」。如果连普通串流都打不开，先修复 chiaki-ng，本项目不负责配对。
6. 游戏中用 **F8**（或 **Option + M**）锁定／释放鼠标，用 **F6** 切换驾驶模式。若功能键被系统媒体键占用，可试 **Fn + F8／F6**。驾驶模式中的 W/S 扳机映射取决于界面中的对应开关。

<p align="center">
  <img src="assets/screenshot.png" alt="上游版本控制面板示意图；中文版界面以当前版本为准" width="850">
</p>

## 默认键位与调校

以下是 **GTA VI 预设**。实际动作由游戏场景和游戏内手柄设置决定。Arc Raiders 预设不同，例如方块主键为 R、L1 为 Q、R1 为 G。

| 手柄输入 | 默认键鼠 | 常见用途 |
| --- | --- | --- |
| 左摇杆 | WASD；左 Ctrl 慢走 | 移动 |
| 右摇杆 | 鼠标移动 | 转视角、瞄准 |
| L2 / R2 | 鼠标右键 / 左键 | 瞄准 / 射击；驾驶模式可用 S / W 刹车、加速 |
| L3 / R3 | 左 Shift / V 或鼠标中键 | 奔跑 / 回头看 |
| ✕ 叉键 | 空格 | 跳跃、攀爬；驾驶时可作手刹 |
| ○ 圆圈键 | C | 蹲下等 |
| □ 方块键 | F，备用 R | 近战或场景动作 |
| △ 三角键 | E 或滚轮向上 | 互动、上下车等 |
| L1 / R1 | Tab / Q | 轮盘或收起武器 / 找掩护 |
| 十字键 ↑→↓← | 1、2、3、4，或对应方向键 | 手机、收音机、地图等 |
| 触摸板 / Options / PS | M / P（也可 Enter）/ F10 | 地图 / 暂停 / 主界面 |

- **横向／纵向灵敏度**控制普通视角速度，可以分开调。**ADS 倍率**只影响瞄准时的相对速度；1.00 是不额外加减速，不是游戏内灵敏度。
- **游戏死区**和**反死区补偿**一起影响小幅动作能否推动视角。补偿过高会在刚动鼠标时跳一下。**指数曲线**的 1.0 是线性；加大**平滑**可以减轻抖动，但也会增加拖滞感。
- 按住 **L1** 时，启用的武器轮盘辅助会让鼠标维持轮盘选区；可单独调节轮盘灵敏度，或在不需要时关闭。界面中的实时输入可以辅助判断映射有没有生效。

## 自定义键位配置（v1.2.1 起）

- 在「键盘和鼠标 → DualSense 按键映射」改下拉框，立即生效，并自动保存到：
  ```text
  ~/Library/Application Support/Chiaki-UCR/keymap.json
  ```
- 点「打开配置位置」可在 Finder 找到该文件；还没有文件时，会用当前键位生成一份。备份或换 Mac 时，拷贝这个 JSON 文件，不用拷贝应用包或共享内存文件。
- 用文本编辑器手动改 JSON 后，点「重新读取自定义键位」，或重开 UCR。点内置预设只切换当前键位，不会覆盖自定义文件；点「重新读取自定义键位」可恢复。如果在预设上继续手动改键，会以这套当前键位更新自定义文件。
- 可用 [GTA VI 完整示例](examples/keymap.gta-vi.json) 作为起点。保留 `version` 和 `bindings` 里的全部字段，只改值。比如 `"triangle": "E"` 是用键盘 E 触发手柄 **△ 三角键**；`"l2": "None"` 是不额外绑键盘键，鼠标右键仍是 L2。常用键名如 `Space`、`LeftShift`、`Tab`、`Enter`、`Up`、`None`。
- WASD 移动、F8/F6 以及默认鼠标按钮是固定映射。A 用于左移，不提供额外绑定。若 JSON 缺字段、有不支持的键名或格式错误，UCR 不会覆盖原文件；修正后重新读取即可。此文件只保存键位，不是灵敏度配置。

## 本地编译和打包

在 **Apple 芯片 Mac** 上操作。尚未安装开发工具时运行 `xcode-select --install`，等安装完成后再执行：

```bash
git clone https://github.com/Jack1c/ChiakiUCR.git
cd ChiakiUCR
make release
```

- `make test-keymap`：运行配置读写、无效键名及错误版本的测试。
- `make`：构建插件和 `Chiaki-UCR.app`。
- `make release`：先跑配置测试，再构建并输出 `Chiaki-UCR-macOS-arm64.zip`。当前流程使用临时签名（ad hoc），**不等于 Developer ID 签名或 Apple 公证**。
- GitHub Actions 在 macOS arm64 runner 上执行同样的打包，检查应用包、主程序／插件架构和签名校验。推送 `v*` 标签会把经过检查的 ZIP 和校验文件发布到 Releases；构建通过不代表已经在每个系统版本上实测串流。

## 签名、权限与插件未加载

### 1. 先区分两种签名

| 签名对象 | 用途 |
| --- | --- |
| `Chiaki-UCR.app` 和随包插件 | 关系到 UCR 应用能否正常打开、系统如何识别它，以及后续更新能否继续使用已有隐私授权。 |
| `chiaki-ng.app` | 这是加载插件的目标进程。它自身的 Hardened Runtime 和签名权限决定是否允许该插件加载；只重签 UCR 不会改变 chiaki-ng 的规则。 |

验证已经安装的 UCR：

```bash
codesign --verify --deep --strict --verbose=2 /Applications/Chiaki-UCR.app
codesign -dv --verbose=4 /Applications/Chiaki-UCR.app 2>&1
```

若准备给他人分发由你维护的 UCR 构建，应使用自己的 **Developer ID Application** 证书：先签包内的 `Contents/Frameworks/libchiaki_ucr.dylib`，再签外层 `.app`，均启用 Hardened Runtime 与时间戳；验证后用 `notarytool` 提交 Apple 公证，用 `stapler` 将票据附到应用，然后重新打包。不要分发本地重签的 chiaki-ng。参见 Apple 的[发行签名](https://developer.apple.com/documentation/xcode/creating-distribution-signed-code-for-the-mac/)与[公证文档](https://developer.apple.com/documentation/security/notarizing-macos-software-before-distribution/)。

### 2. 诊断 chiaki-ng 1.10.1

上游确认 [1.10.1 的 macOS 应用采用签名和公证](https://github.com/chiaki-ng/chiaki-ng/releases/tag/v1.10.1)。已出现过这样的诊断组合：安装路径、进程、插件文件和共享内存存在，但未观察到动态库加载；签名输出包含 `flags=0x10000(runtime)`，且未发现以下两项授权：

- [允许 DYLD 环境变量](https://developer.apple.com/documentation/bundleresources/entitlements/com.apple.security.cs.allow-dyld-environment-variables)：关系到这个应用是否接受 `DYLD_*` 环境变量。
- [禁用库验证](https://developer.apple.com/documentation/bundleresources/entitlements/com.apple.security.cs.disable-library-validation)：关系到能否加载签名团队不同的动态库。

这种组合使签名限制成为**优先排查项**，但仅看到共享内存或看到签名标志都不能证明根因，修复效果也需要在本机确认。先用只读命令检查：

```bash
chiaki=/Applications/chiaki-ng.app
ucr=/Applications/Chiaki-UCR.app
codesign -dv --verbose=4 "$chiaki" 2>&1
codesign -d --entitlements :- "$chiaki"
file "$ucr/Contents/Frameworks/libchiaki_ucr.dylib"
```

先确认打开的是 UCR 启动的 chiaki-ng，而不是 Finder 中开的另一个副本。若没有进一步可信证据，不要改签名。

### 3. 本地兼容性测试：只重签副本

优先保留上游原版。若你愿意在**自己的 Mac 上**为可信插件测试兼容性，以下操作只改一个本地副本的签名；**无需关闭 SIP 或全局 Gatekeeper，不建议加 sudo**。此操作不会保留该副本的原厂签名或公证，并降低这个进程的库加载保护。若不愿接受这一取舍，请使用原厂 chiaki-ng 和实体手柄。

先从菜单完全退出 UCR 和 chiaki-ng。下面把原版复制到一个新的目录，在副本上保留现有授权、追加两项例外并验证签名；**不会修改 `/Applications` 内的原版**。

```bash
(
  set -eu
  original=/Applications/chiaki-ng.app
  work="$(mktemp -d "$HOME/chiaki-ucr-sign.XXXXXX")"
  copy="$work/chiaki-ng.app"
  entitlements="$work/chiaki-entitlements.plist"

  ditto "$original" "$copy"
  codesign -d --entitlements :- "$original" > "$entitlements"
  plutil -lint "$entitlements"

  for key in \
    com.apple.security.cs.allow-dyld-environment-variables \
    com.apple.security.cs.disable-library-validation
  do
    /usr/libexec/PlistBuddy -c "Delete :$key" "$entitlements" 2>/dev/null || true
    /usr/libexec/PlistBuddy -c "Add :$key bool true" "$entitlements"
  done

  codesign --force --sign - --options runtime --entitlements "$entitlements" "$copy"
  codesign --verify --deep --strict --verbose=2 "$copy"
  codesign -d --entitlements :- "$copy"
  printf '已验证本地副本：%s\n' "$copy"
)
```

任一步失败就先停，不要替换原版；尤其不要用空 plist 覆盖原来的授权，也不要用 `--deep` 强制重签整个包。若命令成功并决定测试，先在 Finder 将原版移到单独的备份目录，再把副本移入「应用程序」，保持文件名为 `chiaki-ng.app`。任何系统安全提示都按 Apple 的[应用打开指引](https://support.apple.com/guide/mac-help/open-a-mac-app-from-an-unidentified-developer-mh40616/mac)和你的信任判断处理，不要关闭全局保护。

### 4. 验证、排错和回退

1. 打开 UCR，点「打开 chiaki-ng（启用 UCR）」，先检查连接状态，再观察鼠标移动、按键和虚拟手柄输入。绿色状态只是辅助信号，不等于已经在游戏中验证。
2. 如需要确认库是否加载，先用 `pgrep -x chiaki` 找到这次启动的进程 PID，然后把下面的 `12345` 换成实际数字：
   ```bash
   lsof -p 12345 | grep -F libchiaki_ucr.dylib
   ```
   找到对应动态库是正向证据；无输出还要排除查错进程、权限或进程已退出，不能单凭这一条断定仍是签名问题。
3. **库已加载但键鼠无效**：查看「系统设置 → 隐私与安全性」里对应进程的输入监控／辅助功能权限，确认窗口在前台并按 F8。**库没有加载**：再核对应用路径、arm64 架构，以及该 chiaki-ng 版本的 SDL 兼容性。
4. **回退**：退出两款应用，在 Finder 将测试副本移出「应用程序」，把未修改的官方原版移回原位，或从上游重新下载。配对数据通常不随应用包替换，但不要删除 chiaki-ng 的用户数据目录。更新 chiaki-ng 会替换原应用，不要假定原来的本地签名仍在。使用临时签名更新任一应用，macOS 也可能重新要求输入权限；参见 [Apple 对代码身份的说明](https://developer.apple.com/documentation/technotes/tn3127-inside-code-signing-requirements/)。

## 作者与许可

原作者：[Chrystian Lozano](https://github.com/ChrystianLozano) · [联系原作者](mailto:hola@chrystian.dev) · [支持原项目](https://www.paypal.com/donate/?hosted_button_id=2J23ZH6FKZDN2)。

本项目采用 [MIT 许可证](LICENSE)，不是 Sony 或 chiaki-ng 的官方发行版。
