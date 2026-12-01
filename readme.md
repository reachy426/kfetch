# kfetch

Minimal fetch script for macOS and Linux. POSIX `sh`, no dependencies.

极简系统信息脚本，支持 macOS 与 Linux。POSIX `sh`，无依赖。

```
          .:'        os  ~ macOS 27.2.1
      __ :'__        sh  ~ fish
   .'`__`-'__``.     wm  ~ Quartz Compositor
  :__________.-'     kr  ~ Darwin 27.2.0
  :_________:        git ~ master ±1
   :_________`-;     dsk ~ 260G free
    `.__.-.__.'      tok ~ 202.0M today / 771.7M total
                     bal ~ ¥12.96

    ʕ•ᴥ•ʔ welcome to MBP14, jonathan
```

## Fields / 字段

| Field | Source (macOS) | Source (Linux) |
| --- | --- | --- |
| `os` | `sw_vers -productVersion` | `/etc/os-release` |
| `sh` | `$SHELL` | `$SHELL` |
| `wm` | `Quartz Compositor` (fixed, WindowServer) / 固定值 | `xprop` `_NET_WM_NAME`, X11 only / 仅 X11 |
| `kr` | `uname -s -r` | `uname -s -r` |
| `git` | `git rev-parse` + `git status --porcelain` in cwd | same / 同左 |
| `dsk` | `df -k /`, free space / 根分区剩余 | same / 同左 |
| `tok` | pi session logs under `~/.pi/agent` | same / 同左 |
| `bal` | `api.deepseek.com/user/balance` | same / 同左 |

Rows hide themselves when their data is unavailable:

- `git` — outside a git work tree, or `git` not installed. Shows `branch`, plus `±N` when the tree is dirty; detached HEAD shows the short SHA.
- `dsk` — `df` missing or unparsable.
- `tok` — no pi session logs. Today / all-time token totals from pi agent session files, cached in `${XDG_CACHE_HOME:-~/.cache}/kfetch/tokens` for one minute.
- `bal` — no key (`$DEEPSEEK_API_KEY`, else `providers.Deepseek.apiKey` in `~/.pi/agent/models.json`), no `curl`, or the request fails with no cache to fall back on. Cached in `${XDG_CACHE_HOME:-~/.cache}/kfetch/balance` for ten minutes, `curl -m 3`. The key is never printed.

数据缺失时对应行不显示：

- `git` — 不在 git 仓库内，或未安装 git。显示分支名，工作区脏时附 `±N`；detached HEAD 显示短 SHA。
- `dsk` — `df` 缺失或无法解析。
- `tok` — 无 pi 会话日志。今日 / 累计 token 总量，缓存 `${XDG_CACHE_HOME:-~/.cache}/kfetch/tokens`，一分钟刷新。
- `bal` — 无 key（优先 `$DEEPSEEK_API_KEY`，否则 `~/.pi/agent/models.json` 中的 `providers.Deepseek.apiKey`）、无 `curl`、或请求失败且无缓存可回落。缓存 `${XDG_CACHE_HOME:-~/.cache}/kfetch/balance` 十分钟，`curl -m 3`。key 不会输出。

The Apple mark on the left is plain ASCII, no external logo file.

左侧苹果图案为纯 ASCII，无外部 logo 文件。

## Install / 安装

```sh
git clone https://github.com/reachy426/kfetch
cd kfetch
make install          # /usr/local on macOS, /usr on Linux
sudo make install     # when the prefix is not writable / 前缀不可写时
```

Custom prefix / 自定义前缀: `make install PREFIX=$HOME/.local`

Uninstall / 卸载: `make uninstall`

## Configure / 配置

Edit `kfetch` directly — colors are the `esc` block, rows are the final `printf`. Drop a row by deleting its variable, add one by extending the format string.

直接改 `kfetch`：颜色在 `esc` 段，条目在末尾 `printf`。删条目则删对应变量，加条目则扩展格式串。

## License

MIT — see [license](./license).
