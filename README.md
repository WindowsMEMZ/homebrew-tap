# WindowsMEMZ Homebrew Tap

这里的 `codex` 是 [WindowsMEMZ/codex](https://github.com/WindowsMEMZ/codex/releases) 的非官方定制版，仅适用于 Apple Silicon Mac。它包含滚动历史图片预览、当前工具循环的推理强度与 Fast 切换，以及同一会话内 Esc 中断后的 `/continue`。

## 首次安装

在原生 Apple Silicon 终端中执行以下命令。使用完整名称可以选中这个 Tap 的同名 Cask。无需信任整个 Tap。

```sh
brew install --cask WindowsMEMZ/tap/codex
codex --version
codex --help
```

Homebrew 会把 ZIP 内的 `codex-aarch64-apple-darwin` 链接为 `$(brew --prefix)/bin/codex`。发行文件采用 ad hoc 签名，未经 Apple Developer ID 签名或公证。macOS 可能要求额外安全确认。请保留系统安全检查。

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

请始终用完整包名升级。CLI 内置更新提示可能来自官方版本，建议跳过该提示。若希望只通过 Homebrew 检查更新，可在 `~/.codex/config.toml` 的顶层设置 `check_for_update_on_startup = false`。此 Tap 不修改用户配置，也不执行上游安装器。

## 在滚动历史中显示原图预览

从 [0.180.0-wmemz.1](https://github.com/WindowsMEMZ/codex/releases/tag/rust-v0.180.0-wmemz.1) 起，直连 iTerm2 会自动使用 [OSC 1337](https://iterm2.com/documentation-images.html) 显示 PNG 缩略图。此修订版的 `codex --version` 仍显示 `codex-cli 0.180.0`，请用 `brew list --cask --versions codex` 确认已安装的修订版号。

如果你的定制终端支持该协议，但仍报告 `TERM_PROGRAM=Apple_Terminal`，用以下命令启动。无需更改终端标识。

```sh
CODEX_ITERM2_IMAGES=1 codex --no-alt-screen
```

如需持续启用，请仅在兼容终端的专用配置中添加 `export CODEX_ITERM2_IMAGES=1`。设为 `0` 可关闭此协议。系统自带的 Apple Terminal 默认保留彩色字符缩略图或文字。请直接在终端中运行，避开 tmux 等复用器。可用 `/raw on` 切换为纯文本，`/raw off` 恢复预览。

## 维护

仅在定制版 Release 已公开、标签指向验证过的提交、资产已下载复验后更新 [Casks/codex.rb](Casks/codex.rb)。将 `version` 设置为去掉 `rust-v` 的标签版本号，保留可能的 `-wmemz.N` 修订后缀，将 `sha256` 设置为下载的 **ZIP 文件**的 SHA256。URL 根据版本固定到 `WindowsMEMZ/codex` 的同名标签。若资产路径或格式有变动，先同步修订 URL、可执行文件路径和测试。

提交到此 Tap 后查看 [Apple Silicon 安装测试](https://github.com/WindowsMEMZ/homebrew-tap/actions/workflows/test-codex.yml)。测试只读取已发布的定制版，先安装首版，再用完整包名升级并确认安装来源、文件和命令。测试流程不会创建 Release，也不会主动跟踪 OpenAI 上游版本。

参考 [Homebrew Tap 文档](https://docs.brew.sh/Taps)、[Cask Cookbook](https://docs.brew.sh/Cask-Cookbook) 和 [官方 Codex Cask](https://formulae.brew.sh/cask/codex)。
