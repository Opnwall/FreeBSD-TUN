# FreeBSD-TUN

分别构建 sing-box 和 Mihomo，目标为 FreeBSD amd64（GOAMD64=v1）。两者均支持 system、gvisor 和 mixed 三种 TUN 栈。

| 内核与配置 | 独立编译 | 发布文件 | 本地命令 |
| --- | --- | --- | --- |
| [sing-box](sing-box/README.md) · [模板](sing-box/template.json) | [Actions](https://github.com/Opnwall/FreeBSD-TUN/actions/workflows/sing-box.yml) | `bsd-box-freebsd-amd64.xz` | `make sing-box` |
| [Mihomo](mihomo/README.md) · [模板](mihomo/template.yaml) | [Actions](https://github.com/Opnwall/FreeBSD-TUN/actions/workflows/mihomo.yml) | `clash-meta-freebsd-amd64.xz` | `make mihomo` |

## 下载与校验

在 [Releases](https://github.com/Opnwall/FreeBSD-TUN/releases) 中按内核选择以 `sing-box-v` 或 `mihomo-v` 开头的标签。请从同一次发布下载压缩包和 SHA256SUMS，在独立目录运行 `sha256sum -c SHA256SUMS`。build-info.txt 记录依赖和编译参数。

## 自动构建

两个工作流独立跟踪各自上游的最新正式版，每小时检查一次。修改单个内核仅触发对应工作流。也可在 Actions 中选择内核并点击 Run workflow。两个工作流共用构建流程，各自使用独立缓存、补丁、测试和发布标签。

main 分支构建通过 FreeBSD 14.3 虚拟机的三栈 IPv4/IPv6、TCP/UDP 转发和清理测试后才发布。拉取请求只验证。自动迁移的补丁经测试后才写回。模板默认关闭自动路由，实际网关仍需单独验证路由和防火墙。

## 本地构建

在 Linux 或 macOS 安装 Go 1.27.4、Make、Bash、Git、Python 3、curl、jq、patch、tar 和 xz，确保能访问 GitHub 与 Go 模块源。运行上表命令或 `make -j2 -k all` 并行编译。结果分别在 `sing-box/dist/` 和 `mihomo/dist/`。本地使用各目录 build.env 中的版本，可通过 SING_BOX_VERSION 或 MIHOMO_VERSION 指定版本号（不含 v）。重新准备源码前清理对应内核生成的 .build 目录。

## 源码来源

合并自 [Opnwall/freebsd-sing-box](https://github.com/Opnwall/freebsd-sing-box/tree/ffe034c758b9e03ead87d7a921d96c4d57d76618) 和 [Opnwall/freebsd-mihomo](https://github.com/Opnwall/freebsd-mihomo/tree/8573a52acfa4702a12fa93b1982ba5fd8d979ccc)。两套补丁及其基线独立维护，来源和使用限制见各内核说明。
