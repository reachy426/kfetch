# kfetch

Minimal fetch script for macOS and Linux. POSIX `sh`, no dependencies.

极简系统信息脚本，支持 macOS 与 Linux。POSIX `sh`，无依赖。

```
          .:'        os ~ macOS 27.2.1
      __ :'__        sh ~ fish
   .'`__`-'__``.     wm ~ Quartz Compositor
  :__________.-'     kr ~ Darwin 27.2.0
  :_________:        tok ~ 196.7M today / 766.4M total
   :_________`-;
    `.__.-.__.'

    ʕ•ᴥ•ʔ welcome to MBP14, jonathan
```

## Fields / 字段

| Field | Source (macOS) | Source (Linux) |
| --- | --- | --- |
| `os` | `sw_vers -productVersion` | `/etc/os-release` |
| `sh` | `$SHELL` | `$SHELL` |
| `wm` | `Quartz Compositor` (fixed, WindowServer) / 固定值 | `xprop` `_NET_WM_NAME`, X11 only / 仅 X11 |
| `kr` | `uname -s -r` | `uname -s -r` |
| `tok` | pi session logs under `~/.pi/agent` | same / 同左 |

`tok` is omitted when no session logs exist. `tok` is today / all-time token totals read from pi agent session files, cached in `${XDG_CACHE_HOME:-~/.cache}/kfetch/tokens` for one minute. The Apple mark on the left is drawn with plain ASCII, no external logo file.

macOS 没有可选窗口管理器，`wm` 固定输出 `Quartz Compositor`。无会话日志时不显示 `tok`；`tok` 为 pi agent 会话文件里的今日 / 累计 token 总量，缓存在 `${XDG_CACHE_HOME:-~/.cache}/kfetch/tokens`，一分钟刷新一次。左侧苹果图案为纯 ASCII，无外部 logo 文件。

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
