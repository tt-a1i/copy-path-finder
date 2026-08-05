# 使用 AI Agent 安装 Copy Path

这份提示词适用于能够运行终端命令、并可协助操作 macOS 界面的 AI Agent。它固定到 `v1.1.0`，避免 Agent 自动下载未经验证的“最新版”。

## 可直接复制的提示词

```text
请在这台 Mac 上完整安装并验证 Copy Path for Finder v1.1.0。你已被授权下载官方 Release、验证安装包、在保留旧版本备份的前提下安装到 /Applications，并打开应用。请实际推进，不要只返回一组命令。

唯一允许的下载来源：
- 应用：https://github.com/tt-a1i/copy-path-finder/releases/download/v1.1.0/CopyPath-1.1.0-macOS-universal.zip
- 校验文件：https://github.com/tt-a1i/copy-path-finder/releases/download/v1.1.0/SHA256SUMS.txt
- 预期 SHA-256：0e88b88c18107d6e8c0370617441ef9c83760621c3c094dd169d00cbc21b66fa

按以下顺序执行：
1. 只读预检：确认系统为 macOS 13 或更高版本，记录 CPU 架构，并检查 /Applications/CopyPath.app 是否已经存在。不要打印凭据或无关隐私信息。
2. 在 mktemp 创建的专用临时目录下载两个文件。下载必须使用 HTTPS，并在解压前同时用 SHA256SUMS.txt 和上面的固定哈希核验 ZIP；任一不匹配立即停止。
3. 解压到临时目录，不要直接解压进 /Applications。对解压后的应用执行 codesign --verify --deep --strict，并检查：
   - 主应用 Bundle ID：io.github.tt-a1i.CopyPath
   - Finder 扩展 Bundle ID：io.github.tt-a1i.CopyPath.Finder
   - 版本：1.1.0，构建号：3
   - 主应用和扩展都同时包含 x86_64 与 arm64
4. 所有检查通过后再安装。如果 /Applications/CopyPath.app 已存在，先报告旧版本和 Bundle ID；在替换前创建带时间戳、可恢复且位于 /Applications 之外的备份。不要删除用户旧版本或备份。
5. 将验证过的 CopyPath.app 安装到 /Applications，再对安装位置重复 codesign、版本、Bundle ID 和架构检查，确保复制没有破坏签名。
6. 打开应用。本包是临时签名且未经 Apple 公证：不要运行 xattr -d/-c/-r、不要关闭 Gatekeeper，也不要静默更改系统安全策略。如果 macOS 阻止首次启动，请明确告诉我风险，并请求我通过右键“打开”或“系统设置 → 隐私与安全性 → 仍要打开”批准。
7. 通过应用里的“启用 Finder 扩展”进入官方管理界面，协助启用“复制路径 Finder 扩展”。系统授权必须交给我确认。随后用 pluginkit 检查 io.github.tt-a1i.CopyPath.Finder 的注册/启用状态。
8. 若右键菜单暂未出现，先报告情况；只有得到我的同意后才能重启 Finder。不要重启电脑。
9. 清理仅限本次 mktemp 临时目录；不得清理备份或其他文件。
10. 最后给我一份简洁回执：下载来源、实际 SHA-256、安装版本/构建号、两个 Bundle ID、两个二进制的架构、codesign 结果、安装路径、旧版本备份路径、扩展状态，以及仍需我完成的系统确认。

除非遇到哈希/签名不匹配、系统版本不支持或必须由我批准的 macOS 安全界面，否则不要中途停下询问，持续执行到可完成的最后一步。
```

## Agent 验收标准

| 检查项 | 期望值 |
| --- | --- |
| Release | `v1.1.0` |
| SHA-256 | `0e88b88c18107d6e8c0370617441ef9c83760621c3c094dd169d00cbc21b66fa` |
| 应用版本 | `1.1.0 (3)` |
| 主应用 Bundle ID | `io.github.tt-a1i.CopyPath` |
| 扩展 Bundle ID | `io.github.tt-a1i.CopyPath.Finder` |
| 主应用架构 | `x86_64 arm64` |
| 扩展架构 | `x86_64 arm64` |
| 最低系统 | macOS 13 |
| 安装位置 | `/Applications/CopyPath.app` |
| 签名边界 | ad-hoc + Hardened Runtime，未经 Apple 公证 |

## English

```text
Fully install and verify Copy Path for Finder v1.1.0 on this Mac. You are authorized to download the official Release, validate it, preserve any existing installation as a recoverable backup, install the verified app in /Applications, and open it. Execute the work; do not merely return commands.

The only allowed download sources are:
- App: https://github.com/tt-a1i/copy-path-finder/releases/download/v1.1.0/CopyPath-1.1.0-macOS-universal.zip
- Checksums: https://github.com/tt-a1i/copy-path-finder/releases/download/v1.1.0/SHA256SUMS.txt
- Expected SHA-256: 0e88b88c18107d6e8c0370617441ef9c83760621c3c094dd169d00cbc21b66fa

Proceed in this order:
1. Run a read-only preflight: require macOS 13 or later, record the CPU architecture, and check whether /Applications/CopyPath.app exists. Do not expose credentials or unrelated private information.
2. Download both files over HTTPS into a dedicated mktemp directory. Before extraction, verify the ZIP against both SHA256SUMS.txt and the fixed hash above. Stop immediately on any mismatch.
3. Extract into the temporary directory, never directly into /Applications. Run codesign --verify --deep --strict and verify:
   - Host bundle ID: io.github.tt-a1i.CopyPath
   - Finder extension bundle ID: io.github.tt-a1i.CopyPath.Finder
   - Version 1.1.0, build 3
   - Both host and extension contain x86_64 and arm64
4. Install only after every check passes. If /Applications/CopyPath.app exists, report its version and bundle ID, then create a timestamped recoverable backup outside /Applications before replacing it. Do not delete the old copy or its backup.
5. Install the verified CopyPath.app in /Applications, then repeat the codesign, version, bundle-ID, and architecture checks at the installed location.
6. Open the app. This build is ad-hoc signed and not Apple-notarized: do not run xattr -d/-c/-r, disable Gatekeeper, or silently change security policy. If macOS blocks the first launch, explain the risk and ask me to approve it through Control-click → Open or System Settings → Privacy & Security → Open Anyway.
7. Use the app's Enable Finder Extension button to open Apple's official management UI and help me enable the extension. Leave system authorization to me. Then use pluginkit to inspect io.github.tt-a1i.CopyPath.Finder registration/enabled state.
8. If the contextual menu is still absent, report it first. Restart Finder only with my approval; do not reboot the Mac.
9. Clean up only the dedicated mktemp directory. Never remove backups or unrelated files.
10. Finish with a receipt covering source URLs, actual SHA-256, installed version/build, both bundle IDs, both binary architectures, codesign result, install path, backup path, extension status, and any remaining user action.

Continue autonomously until the last achievable step unless a hash/signature mismatch, unsupported macOS version, or user-only security prompt genuinely blocks progress.
```
