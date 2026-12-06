# ESP32 Drone · E1 MINI Remote

[简体中文](README.zh-CN.md) · [Hardware list](docs/hardware.md) · [Firmware guide](firmware/README.md)

A browser and iPhone remote for the **Cherglow E1 MINI** quadcopter. Both clients use the same control panel over local Wi-Fi. The left stick controls throttle and yaw, the right stick controls roll and pitch. A ground-station drawer shows attitude, IMU diagnostics and the flight controller’s console output. The interface is in Chinese.

![E1 MINI control panel, disconnected, with both sticks at rest and the flight buttons disabled](docs/remote.png)

## Original documentation and firmware

The hardware list draws on Cherglow’s E1 MINI documentation. Cherglow publishes the assembly guide on its documentation site, the schematics and parts list on OSHWHub, and the component locations in its V1.3Y board drawing. [E1 MINI guide](https://docs.cherglowtech.com/e-series/e1-mini/) · [Schematics and parts list](https://oshwhub.com/songge8/project_qqqyfdkm) · [V1.3Y component locations](https://pcbbom.cherglowtech.com/pcb/E1MiniV1.3Y)

The original flight firmware comes from **CHERGLOW CF-Drone**. This project adapts its Web RC client, and the mDNS patch targets upstream commit `83ebe61`. [Original firmware repository](https://github.com/songge8/CF-Drone) · [Patch base commit](https://github.com/songge8/CF-Drone/commit/83ebe613ae0f893162de7545257fb6330693d8c0)

## Connect to an E1 MINI

Start with the propellers removed and the motors disarmed. The remote expects the WebSocket protocol used by the **20261115 E1 MINI factory firmware**.

1. **Join the controller’s Wi-Fi.** In access-point mode, use the network shown on the aircraft and the factory address `192.168.4.1`. If the controller joins your router in station mode, connect to the same LAN and use the IPv4 address assigned by the router.
2. **Open a client.** In a browser, open `http://192.168.4.1/` or the controller’s LAN address. You'll see the page installed on the controller. To use this repository’s panel in a browser, follow the [embedded page instructions](firmware/README.md). The iPhone app already bundles the panel and can use the compatible factory firmware directly.
3. **Check the link while disarmed.** Open **地面站** (Ground station), then **读取仪表** (Read instruments). Look for the IMU model and roll/pitch readings. A dash means the controller has yet to return that field. If the page opens but stays disconnected, check that the client can reach TCP port `81` on the same controller.

## Build the iPhone app

Open [ios/E1Remote.xcodeproj](ios/E1Remote.xcodeproj) in Xcode. Choose the **E1Remote** scheme. For a physical phone, select your signing team, set a unique bundle identifier and use an iPhone running **iOS 17 or later**. Allow local network access when prompted. Enter a bare IPv4 address or hostname in the app, then tap **进入遥控台** (Open remote).

To check the build on a Mac with Xcode and the iOS Simulator SDK, run this from the repository root:

```sh
xcodebuild -project ios/E1Remote.xcodeproj -scheme E1Remote \
  -destination 'generic/platform=iOS Simulator' CODE_SIGNING_ALLOWED=NO build
```

## Develop the control panel

Edit [web/index.html](web/index.html). To preview the layout without a controller, run the command below and open `http://127.0.0.1:8000/`. Telemetry stays blank and the flight buttons stay disabled. The live panel connects to the page’s host on port `81`; the iPhone app supplies the host you enter.

```sh
python3 -m http.server 8000 --bind 127.0.0.1 --directory web
```

[tools/build_web_image.py](tools/build_web_image.py) embeds the page in the pinned factory image. The [mDNS patch](firmware/cf-drone-83ebe61-mdns.patch) targets a separate CF-Drone source revision with an HTTP control protocol. Use the [firmware guide](firmware/README.md) to choose the matching build.

## Licenses

InfronAI’s original project files carry the repository’s MIT license. The CF-Drone-derived material retains Cherglow’s license and additional terms. [MIT license](LICENSE) · [CF-Drone terms](LICENSES/CF-Drone.txt)
