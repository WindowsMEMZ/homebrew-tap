# WindowsMEMZ Homebrew Tap

这里的 `codex` 是 [WindowsMEMZ/codex](https://github.com/WindowsMEMZ/codex/releases) 的非官方定制版，仅适用于 Apple Silicon Mac。它包含滚动历史图片预览、当前工具循环的推理强度与 Fast 切换，以及同一会话内 Esc 中断后的 `/continue`。

## 首次安装

在原生 Apple Silicon 终端中执行以下命令。使用完整名称可以选中这个 Tap 的同名 Cask。无需信任整个 Tap。

```sh
brew install --cask WindowsMEMZ/tap/codex
codex --version
codex --help
```

Homebrew 会把 ZIP 内的 `codex-aarch64-apple-darwin` 链接为 `$(brew --prefix)/bin/codex`。从 `0.180.0-wmemz.3` 开始，定制 CLI 使用 Developer ID Application 签名，标识符为 `com.windowsmemz.codex`，未经 Apple 公证。首次使用钥匙串或切换签名身份时仍可能收到授权提示。macOS 可能要求额外安全确认。请保留系统安全检查。

## 从官方版本迁移

两个 Cask 共用 `codex` 名称和命令路径。先检查目前使用的安装。

```sh
type -a codex
brew list --cask --versions codex
brew info --cask codex
```

仅在确认安装的是 Homebrew 官方 Cask、且决定切换时，执行以下命令。卸载时无需使用 `--zap`。如果先前用 npm 或其他方式安装，请先用原包管理器处理路径冲突。

```sh
brew uninstall --cask homebrew/cask/codex
brew install --cask WindowsMEMZ/tap/codex
type -a codex
ls -l "$(brew --prefix)/bin/codex"
```

## 升级

```sh
brew update
brew upgrade --cask WindowsMEMZ/tap/codex
brew info --cask WindowsMEMZ/tap/codex
brew list --cask --versions codex
codex --version
```

从 `0.180.0-wmemz.2` 可直接运行 `codex update`。更早的版本请先用上面的完整 Homebrew 命令。请在升级后完全退出并重启 CLI。新进程应显示 `codex-cli 0.180.0-wmemz.5`。

## 输出速度

在 `/statusline` 选择 `output-speed`。从 `0.180.0-wmemz.5` 起，工作中尚无可测样本时显示 `— tok/s`，可见文本或计划流式输出时显示估算值，例如 `≈42.3 tok/s`。等待期间保留 `last ≈42.3 tok/s`，审批和工具执行时间不参与测速。回合结束后隐藏。此数值不包含隐藏推理，也不代表计费量。

## Code Mode 与运行时

从 `0.180.0-wmemz.4` 起，安装包包含同版本的 Code Mode 宿主、exec-server 和语音宿主，以及上游的 ripgrep、私有语音库和许可证。请保留整个安装目录。Homebrew 仍只链接 `codex` 命令，辅助程序按真实包路径查找。无需自行下载同名宿主或修改 PATH。此修复不改变 Computer Use 原生服务或访问权限。

## 状态栏

在滚动模式下，状态栏根据终端宽度自动换行。输入区、快捷键和窗口实际高度仍会限制可见区域。可在 `/statusline` 勾选 `output-speed`，或将它加入 `~/.codex/config.toml` 已有的 `tui.status_line` 数组。内置状态栏只在收到连续可见输出时显示类似 `≈42.3 tok/s` 的本地分词估算。工具等待、隐藏推理和首段等待不计入，不能据此推算账单。

## 定制更新通道

从 `0.180.0-wmemz.2` 起，启动检查会读取此仓库 main 分支的 [Casks/codex.rb](Casks/codex.rb)。检测仅读取并核对文本。只有 Tap 版本更新后才提示升级，发布说明链接指向 [WindowsMEMZ/codex](https://github.com/WindowsMEMZ/codex/releases)。

在标准 Apple Silicon Homebrew 路径 `/opt/homebrew` 安装的用户，可在提示中确认或自行运行 `codex update`。程序会检查来源、安装收据、版本和 ZIP 校验和。若本地 Tap 过旧，可能先执行 `brew update`，再执行 `brew upgrade --cask WindowsMEMZ/tap/codex`。不会连带升级独立 daemon。手动安装版仅显示定制发布和迁移指引。

启动检查在后台进行，缓存 20 小时，提示可能在下次启动时显示。旧的官方版本缓存不参与判断。如之前关闭过启动检查，需要开启时可将 `~/.codex/config.toml` 顶层的 `check_for_update_on_startup` 设置为 `true`。设为 `false` 仍可手动执行 `codex update`。

## 在滚动历史中显示原图预览

从 [0.180.0-wmemz.1](https://github.com/WindowsMEMZ/codex/releases/tag/rust-v0.180.0-wmemz.1) 起，直连 iTerm2 会自动使用 [OSC 1337](https://iterm2.com/documentation-images.html) 显示 PNG 缩略图。

如果你的定制终端支持该协议，但仍报告 `TERM_PROGRAM=Apple_Terminal`，用以下命令启动。无需更改终端标识。

```sh
CODEX_ITERM2_IMAGES=1 codex --no-alt-screen
```

如需持续启用，请仅在兼容终端的专用配置中添加 `export CODEX_ITERM2_IMAGES=1`。设为 `0` 可关闭此协议。系统自带的 Apple Terminal 默认保留彩色字符缩略图或文字。请直接在终端中运行，避开 tmux 等复用器。可用 `/raw on` 切换为纯文本，`/raw off` 恢复预览。

## 维护

仅在定制版 Release 已公开、标签指向验证过的提交、资产已下载复验后更新 [Casks/codex.rb](Casks/codex.rb)。将 `version` 设置为去掉 `rust-v` 的标签版本号，保留可能的 `-wmemz.N` 修订后缀，将 `sha256` 设置为下载的 **ZIP 文件**的 SHA256。URL 根据版本固定到 `WindowsMEMZ/codex` 的同名标签。检测器严格匹配 `codex-rs/tui/src/fork_cask.template`，常规更新仅替换版本和 ZIP 校验和。改动格式需先安排兼容迁移。

提交到此 Tap 后查看 [Apple Silicon 安装测试](https://github.com/WindowsMEMZ/homebrew-tap/actions/workflows/test-codex.yml)。测试只读取已发布的定制版，先安装上一版，再用 `codex update` 调用完整包名升级，核对签名、时间戳、证书指纹和二进制摘要。每次更新都要同步固定上一版 Tap 提交、期望版本、旧版及新版二进制 SHA-256、测试脚本提交及校验和。图片和更新 PTY 测试必须实际执行。测试流程不会创建 Release，也不会主动跟踪 OpenAI 上游版本。

参考 [Homebrew Tap 文档](https://docs.brew.sh/Taps)、[Cask Cookbook](https://docs.brew.sh/Cask-Cookbook) 和 [官方 Codex Cask](https://formulae.brew.sh/cask/codex)。
