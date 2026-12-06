# E1 MINI hardware list · 硬件清单

[English README](../README.md) · [中文 README](../README.zh-CN.md)

This checklist covers one standard **Cherglow E1 MINI**. Owners of an assembled aircraft can go straight to the connection guide. For a bare PCB build, match the revision printed on the board to the manufacturer’s component list and placement drawing.

以下按一架标准版**琛光 E1 MINI** 列出。已有整机可直接连接飞控。购买散件或焊接裸板时，先核对 PCB 丝印版本，再按该版本的物料表匹配封装、插座和驱动器件。

| Part / 部件 | Qty / 数量 | What to match / 核对要点 |
| --- | ---: | --- |
| E1 MINI airframe PCB / 机架主板 | 1 set / 套 | E1 MINI layout with motor mounts and battery bracket. The reference PCB is 1.6 mm thick. / 含电机座和电池支架，参考板厚 1.6 mm。 |
| ESP32 development board / 开发板 | 1 | Classic 30-pin ESP32. Check the two header rows against the carrier footprint. / 经典款 ESP32，双排共 30 针，核对底板针座。 |
| MPU6500 IMU / 惯性传感器 | 1 | Gyroscope and accelerometer module in the E1 MINI footprint. / 陀螺仪与加速度计模块，封装与底板匹配。 |
| Motor drive and PCB components / 电机驱动及板载元件 | 1 set / 套 | Four brushed motor channels, power components, headers and sockets. See the V1.3Y table below. / 含四路有刷电机驱动、电源器件、排针及插座。V1.3Y 板对应的位号与用量见下表。 |
| Brushed motors / 有刷电机 | 4 | Match motor diameter and shaft to the mounts and propellers. Two rotate each way. / 电机外径、轴径应与电机座和桨叶匹配，正反转各两只。 |
| Propellers / 桨叶 | 4 | Two clockwise and two counterclockwise. Match the direction markings on the PCB. / 正反桨各两只，方向对应 PCB 丝印。 |
| Flight battery / 航模电池 | 1 | High-discharge 1S pack, 3.7 V nominal, 4.2 V fully charged. Check connector polarity and bracket clearance. / 1S 高倍率航模电池，标称 3.7 V、满电 4.2 V，核对插头极性和支架间隙。 |
| Bench equipment / 调试设备 | 1 each / 各一 | USB data cable, compatible 1S charger and a Wi-Fi phone or computer. For a bare board, add soldering tools and a multimeter. / USB 数据线、适配的 1S 充电器、支持 Wi-Fi 的手机或电脑。散件焊接还需焊接工具和万用表。 |

**Optional / 选配** · Propeller guards are available as a printable model. Cherglow’s sensor expansion module adds a barometer, magnetometer, rangefinder and optical flow sensor. Available flight modes depend on the installed hardware and firmware. / 桨叶保护圈有可打印模型。琛光扩展模块含气压计、磁力计、测距和光流传感器，实际可用模式由硬件和固件决定。

## V1.3Y carrier board · V1.3Y 底板器件

Quantities are for one board. MPU1 is the same MPU6500 module listed above. Cherglow marks the LEDs and the two 470 µF capacitors as optional in its assembly guide. / 数量按单块底板统计，MPU1 即上表的 MPU6500 模块。厂商组装指南将指示灯和两颗 470 µF 电容列为可选装器件。[V1.3Y component placement / 官方元件位号图](https://pcbbom.cherglowtech.com/pcb/E1MiniV1.3Y)

| PCB refs / 位号 | Part or value / 型号或数值 | Package / 封装 | Qty / 数量 |
| --- | --- | --- | ---: |
| Q1–Q4 | AO3416 MOSFET | SOT-23-3 | 4 |
| D1–D4 | B5819W Schottky diode / 肖特基二极管 | SOD-123 | 4 |
| U1 | ME6118A33PG regulator / 稳压器 | SOT-89-3 | 1 |
| H1, H2 | ESP32 sockets / 开发板排母 | 1 × 15, 2.54 mm | 2 |
| U2 | WAFER-PH2.0-2PWZ | 2-pin, 2.00 mm | 1 |
| U3–U6 | ZX-MX1.25-2PWZ | 2-pin, 1.25 mm | 4 |
| R1, R3, R5, R7 | 47 Ω | 0603 | 4 |
| R2, R4, R6, R8, R11 | 10 kΩ | 0603 | 5 |
| R9, R12–R15 | 1 kΩ | 0603 | 5 |
| R10 | 33 kΩ | 0603 | 1 |
| C1–C4, C6, C8, C9 | 100 nF | 0603 | 7 |
| C5, C7 | 22 µF | 0805 | 2 |
| C10, C11 | 470 µF electrolytic / 电解电容 | SMD, Ø6.3 mm | 2 |
| LED1–LED5 | Indicator LEDs / 指示灯 | 0805 | 5 |

## Manufacturer references · 厂商资料

- Assembly photos, PCB thickness, motor direction and battery requirements / 组装照片、板厚、电机方向和电池规格。[E1 MINI assembly guide / 快速上手](https://docs.cherglowtech.com/e-series/e1-mini/quick-start/)
- Schematics and the manufacturer’s parts spreadsheet under **附件** / 原理图和完整的物料清单表格见项目页“附件”。[E1 MINI hardware project / 硬件工程](https://oshwhub.com/songge8/project_qqqyfdkm)
- Board-revision-specific component placement and polarity / 核对 PCB 版本、元件位置与极性。[Manufacturer FAQ / 厂商常见问题](https://docs.cherglowtech.com/e-series/e1-mini/faq/)
- Factory firmware and printable propeller guard / 原厂固件与保护圈模型。[Downloads / 下载](https://docs.cherglowtech.com/e-series/e1-mini/download/)
