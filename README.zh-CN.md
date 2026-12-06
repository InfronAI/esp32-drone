# ESP32 Drone · E1 MINI 遥控台

[English](README.md) · [硬件清单](docs/hardware.md) · [固件指南](firmware/README.md)

用浏览器或 iPhone 通过本地 Wi-Fi 遥控**琛光 E1 MINI 四轴飞行器**。两个客户端共用同一套中文界面。左杆控制油门和偏航，右杆控制横滚和俯仰。展开地面站，可以查看机体姿态、IMU 诊断信息和飞控日志，也可以打开命令终端。

![未连接飞控时的 E1 MINI 遥控台，双摇杆归位，飞行操作按钮禁用](docs/remote.png)

## 原始文档与固件源码

本项目的硬件清单依据琛光科技发布的 E1 MINI 资料整理。组装指南见琛光官方文档，原理图和原始物料清单见立创开源硬件平台的项目页，底板元件位号可在 V1.3Y 元件位置图中核对。[E1 MINI 官方文档](https://docs.cherglowtech.com/e-series/e1-mini/) · [原理图与物料清单](https://oshwhub.com/songge8/project_qqqyfdkm) · [V1.3Y 元件位置图](https://pcbbom.cherglowtech.com/pcb/E1MiniV1.3Y)

原始飞控固件来自**琛光 CHERGLOW CF-Drone** 项目。本项目的网页遥控台基于其 Web RC 客户端改编，mDNS 补丁以该仓库的 `83ebe61` 提交为基准。[原始固件代码仓库](https://github.com/songge8/CF-Drone) · [补丁对应的上游提交](https://github.com/songge8/CF-Drone/commit/83ebe613ae0f893162de7545257fb6330693d8c0)

## 连接飞控

首次检查时，先拆下桨叶，保持电机上锁。本遥控台使用 **E1 MINI 20261115 原厂固件**提供的 WebSocket 协议。

1. **连接 Wi-Fi。** 飞控处于热点模式时，连接机身标注的无线网络，默认地址为 `192.168.4.1`。如果飞控已接入路由器，让手机或电脑加入同一局域网，再从路由器查看飞控获分配的 IPv4 地址。
2. **打开遥控台。** 浏览器访问 `http://192.168.4.1/` 或飞控的局域网地址，即可打开飞控内置的页面。要在浏览器使用本仓库的界面，请按[固件指南](firmware/README.md)替换内置页面。iPhone 客户端自带本仓库的界面，可直接连接兼容的原厂固件。
3. **在上锁状态下检查连接。** 打开**地面站**，点**读取仪表**，查看 IMU 型号及横滚、俯仰读数。显示横线表示该字段尚未收到回传。如果网页能打开但一直显示“未连接”，检查客户端能否访问同一飞控的 TCP `81` 端口。

## 构建 iPhone 客户端

在 Xcode 中打开 [ios/E1Remote.xcodeproj](ios/E1Remote.xcodeproj)，选择 **E1Remote** 方案。真机安装时，在签名设置中选择自己的开发团队，填写唯一的 Bundle Identifier，并使用 **iOS 17 或更高版本**的 iPhone。首次连接时允许访问本地网络。在连接页输入飞控的 IPv4 地址或主机名，省略协议和端口，然后点**进入遥控台**。

在已安装 Xcode 和 iOS 模拟器 SDK 的 Mac 上，从仓库根目录运行以下命令即可检查构建：

```sh
xcodebuild -project ios/E1Remote.xcodeproj -scheme E1Remote \
  -destination 'generic/platform=iOS Simulator' CODE_SIGNING_ALLOWED=NO build
```

## 开发遥控页面

编辑 [web/index.html](web/index.html)。运行以下命令，再打开 `http://127.0.0.1:8000/`，即可离线预览布局。离线时遥测读数为空，飞行操作按钮禁用。浏览器连接页面所在主机的 `81` 端口，iPhone 客户端使用连接页填写的主机。

```sh
python3 -m http.server 8000 --bind 127.0.0.1 --directory web
```

[镜像工具](tools/build_web_image.py)可以将网页嵌入指定版本的原厂固件。[mDNS 补丁](firmware/cf-drone-83ebe61-mdns.patch)面向另一个使用 HTTP 遥控协议的 CF-Drone 源码版本。两条构建路径的适用条件见[固件指南](firmware/README.md)。

## 许可

InfronAI 原创部分沿用仓库的 MIT 许可证，CF-Drone 衍生部分保留琛光的许可及附加条款。[MIT 许可证](LICENSE) · [CF-Drone 许可全文](LICENSES/CF-Drone.txt)
