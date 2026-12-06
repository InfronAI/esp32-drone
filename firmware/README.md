# E1 MINI firmware guide · 固件指南

[English README](../README.md) · [中文 README](../README.zh-CN.md)

| Goal / 目标 | Input / 输入 | Result / 结果 |
| --- | --- | --- |
| Use the iPhone panel / 使用 iPhone 遥控台 | E1 MINI factory firmware **20261115** | The app bundles the page and connects over WebSocket on TCP 81. / 使用客户端内置页面，通过 TCP 81 上的 WebSocket 连接。 |
| Serve the panel from the aircraft / 从飞控打开本项目网页 | The same **20261115** merged image | The Python tool replaces the embedded HTML and writes an application partition image. / Python 工具替换内置网页并输出应用分区镜像。 |
| Name a controller on your LAN / 为局域网飞控设置主机名 | CF-Drone source at **83ebe61** | The patch adds mDNS to station mode. This revision’s Web RC uses HTTP. / 补丁在 STA 模式下启用 mDNS。此源码版本的网页遥控使用 HTTP。 |

## Embed the page · 打包遥控页面

Download Cherglow’s **E1 MINI 20261115** merged image and save it locally as `e1-mini-20261115.bin`. From this repository’s root, use Python 3 to build the application image. / 从厂商下载 **E1 MINI 20261115** 合并固件，保存为 `e1-mini-20261115.bin`，然后在本仓库根目录运行。[Factory download / 原厂下载](https://docs.cherglowtech.com/e-series/e1-mini/download/)

```sh
python3 tools/build_web_image.py e1-mini-20261115.bin e1-mini-web-app.bin
```

| Check / 核对项 | Value / 值 |
| --- | --- |
| SHA-256 of merged input / 原厂输入哈希 | `516c2c938d4e42942c9377bb6611e20c1a65295a3defe413d28986c4d62ec763` |
| Page source / 网页来源 | [web/index.html](../web/index.html) |
| Output size / 输出大小 | `0x140000` (1,310,720 bytes) |
| Application offset in this exact layout / 该版本应用分区偏移 | `0x10000` |

The tool checks the input hash, embedded resource size and ESP application digest, then recalculates the checksum and digest for the new page. The output contains **only the application partition**. Writing it at address zero would overwrite the bootloader. Keep a private device backup before changing flash.

工具先核验原始镜像哈希、网页预留空间和应用摘要，再为替换后的网页重算校验和及摘要。输出**仅含应用分区**；将它写入零地址会覆盖引导程序。写入前请保留设备备份，并核对分区表。

## Add a LAN hostname · 添加局域网主机名

The patch sets a DHCP hostname and advertises HTTP on port 80 after the station obtains an IP. The serial console prints `e1-mini-XXXXXX.local`, where the suffix is the last three bytes of that controller’s station MAC in hex. This helps locate the upstream HTTP interface. The patch does **not** add the WebSocket service required by this repository’s panel.

补丁在 STA 连接前设置主机名，从路由器取得 IP 后通过 mDNS 广播 80 端口的 HTTP 服务。串口显示的 `e1-mini-XXXXXX.local` 后六位来自该机 STA MAC 的末三字节。该地址可用于访问上游 HTTP 页面。本项目遥控台所需的 WebSocket 服务由 20261115 原厂固件提供。[Pinned upstream web server / 对应版本的服务端](https://github.com/songge8/CF-Drone/blob/83ebe613ae0f893162de7545257fb6330693d8c0/web_rc.ino)

With Git and Arduino CLI, run from the repository root. The compile command uses the **esp32:esp32 3.3.8** board core and **MAVLink 2.0.36** library. / 从本仓库根目录运行以下命令。编译环境使用 Arduino CLI、**esp32:esp32 3.3.8** 板级包与 **MAVLink 2.0.36** 库。

```sh
git clone https://github.com/songge8/CF-Drone.git CF-Drone
git -C CF-Drone checkout --detach 83ebe613ae0f893162de7545257fb6330693d8c0
git -C CF-Drone apply --check ../firmware/cf-drone-83ebe61-mdns.patch
git -C CF-Drone apply ../firmware/cf-drone-83ebe61-mdns.patch
arduino-cli compile --fqbn esp32:esp32:esp32 CF-Drone
```

The firmware originates from CHERGLOW CF-Drone. The Web RC layout, ground station, iPhone integration and station naming are project adaptations (December 2026). / 飞控固件源自琛光 CHERGLOW CF-Drone，本项目于 2026 年 12 月适配了遥控页面、地面站、iPhone 客户端和 STA 主机名。[Upstream hardware project / 上游项目](https://oshwhub.com/songge8/project_qqqyfdkm) · [CF-Drone license / 上游许可](../LICENSES/CF-Drone.txt)
