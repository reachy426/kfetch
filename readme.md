# kfetch

Minimal fetch script for macOS and Linux (Nerd Font icon edition). POSIX `sh`, no dependencies.

极简系统信息脚本，支持 macOS 与 Linux（Nerd Font 纯图标版）。POSIX `sh`，无依赖。

```
          .:'         │ fish
      __ :'__         │ macOS 27.3 · Apple M4
   .'`__`-'__``.      │ Quartz · 3840×2160
  :__________.-'      │ Darwin 27.3.0
  :_________:         │ nerd-font
   :_________`-;      │ 171/228G · 11/16G RAM
    `.__.-.__.'       │ 202.0M today / 771.7M total
                      │ 196 pkgs
                      │ 6d 4h · load 1.80

    ʕ•ᴥ•ʔ welcome to MOJO4, kekang
```

## Fields / 字段

| Icon | Field | Source (macOS) | Source (Linux) |
| --- | --- | --- | --- |
| `` | shell | `$SHELL` | `$SHELL` |
| `` / `` | os + cpu | `sw_vers` + `sysctl machdep.cpu.brand_string` | `/etc/os-release` + `/proc/cpuinfo` |
| `` | wm + res | `Quartz` + cached `ioreg` / `system_profiler` resolution | `xprop` `_NET_WM_NAME` + `xrandr` (X11) |
| `` | kernel | `uname -s -r` | `uname -s -r` |
| `` | git | `git rev-parse` + `git status --porcelain` in cwd | same / 同左 |
| `` | disk + ram | `df -k /` + `sysctl hw.memsize` + `vm_stat` | `df -k /` + `/proc/meminfo` |
| `` | tokens | pi session logs under `~/.pi/agent` | same / 同左 |
| `` | brew | `brew --prefix` → `Cellar` + `Caskroom` counts | same (linuxbrew) / 同左 |
| `` | uptime + load | `sysctl kern.boottime` + `vm.loadavg` | `/proc/uptime` + `/proc/loadavg` |

Rows hide themselves when their data is unavailable:

- `git` — outside a git work tree, or `git` not installed. Shows `branch`, plus `±N` when the tree is dirty; detached HEAD shows the short SHA.
- `dsk` — used/total on `/` plus used/total RAM (`df` missing still shows RAM if readable).
- `tok` — no pi session logs yet. Today / all-time token totals from pi agent session files. The totals live in `${XDG_CACHE_HOME:-~/.cache}/kfetch/tokens`; when a session log is newer than that file a rescan starts **in the background**, so the printed row is the last known value and the current run never waits (the first ever run prints no `tok` row).
- `brew` — `brew` not installed, or `brew --prefix` fails. Counts formulae (`Cellar`) plus casks (`Caskroom`) by directory listing, no `brew list` call, ~15 ms, no network.
- `up` — uptime plus 1-minute load average.

数据缺失时对应行不显示：

- `git` — 不在 git 仓库内，或未安装 git。显示分支名，工作区脏时附 `±N`；detached HEAD 显示短 SHA。
- `dsk` — 根分区已用/总量加内存已用/总量（`df` 不可用时仍可单独显示内存）。
- `tok` — 还没有 pi 会话日志。今日 / 累计 token 总量；计数缓存 `${XDG_CACHE_HOME:-~/.cache}/kfetch/tokens`，一旦有日志比缓存新，就在**后台**重扫，本次仍打印上次结果，绝不阻塞（首次运行没有 `tok` 行）。
- `brew` — 未安装 brew，或 `brew --prefix` 失败。用目录列举统计 formula（`Cellar`）加 cask（`Caskroom`），不调 `brew list`，约 15 ms，不联网。
- `up` — 系统已运行时间与 1 分钟平均负载。

Hot path is local-only and fork-lean: one `uname`, one `sw_vers`, one batched `sysctl` (CPU, RAM, boottime, loadavg), one `git status` when inside a repo, one `df`, and cache reads for `tok` and screen resolution (refreshed in the background), plus shell-arithmetic formatting — around **40–50 ms**. Window-manager probing, log scanning, display probing, and network calls never sit on the warm path.

热路径只做本地操作且尽量少开进程：一次 `uname`、一次 `sw_vers`、一次合并 `sysctl`（CPU、内存、开机时间、负载）、仓库内一次 `git status`、一次 `df`，以及 `tok` 与屏幕分辨率的本地缓存读取（后台刷新），其余格式化全走 shell 算术 —— 热启动约 **40–50 ms**。窗口管理器探测、日志扫描、显示器探测与网络请求都不在阻塞路径上。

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
