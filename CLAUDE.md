# Brewforge More

Homebrew tap (`brewforge/more`)，同时提供 cask 与 formula（三个 tap 里唯一有 formula 的）。

## 仓库结构

```text
Casks/{cask-name}.rb     # 平铺，无首字母目录
Formula/{name}.rb        # 同上
```

## 收录判据

见共享仓库的 [CASK-POLICY.md](https://github.com/Brewforge/.github/blob/main/CASK-POLICY.md)
（三个 tap 共用一份）。最常触发的三条：

- **App Store 有 macOS 版 → 用 `mas install <app-id>`，不收 cask**
- 下载地址必须能自动化：免鉴权直链或公开版本清单；`auth_key`/`SESSID` 这类会话签名链接不可用
- `sha256` 默认固定，`version :latest` + `sha256 :no_check` 需在 PR 里说明理由

## 校验

`.github/workflows/validate.yml` 调用共享 workflow（`validate / Validate` 是 main 的
required check）：全 tap `brew style` / `readall` / 离线 `audit`，变更条目的在线 `audit`
与 `brew fetch`，并且**开着 `install-and-test`** —— 下载元数据变了的条目会真安装、
formula 还会跑 `brew test`。所以 formula 的 test 块必须能真跑通。

## 已知坑（都已踩过）

- **`head` 不要写 `branch:`，也不要带 `.git` 后缀**：Homebrew 7.0.18 把 spec 的
  `specs` 当 curl 参数传下去，`{branch: "main"}` 变成 `curl --branch main`（退出码 2），
  在线审计就会报 `HEAD: The source URL … is not reachable`。见 Homebrew/brew#24858。
- **`livecheck do url :url; strategy :github_latest end` 对 tarball URL 无效**，策略读不出
  版本；应指 `url :head`（仓库页）。
- **test 块只能引用真正会安装的二进制与真正存在的 flag**：`easytier` 曾检查从未安装的
  `easytier-web`，`hexinsuyangsummary` 曾用不存在的 `-v`，两者都让 `brew test` 永远失败。
- 资产名比 tag 更精确时（`1.1.33.272` vs tag `1.1.33`），`version` 用构建号、`url` 用
  `version.major_minor_patch` 拼 tag，`livecheck` 用 `:github_releases` 的 block 形式读资产名。
