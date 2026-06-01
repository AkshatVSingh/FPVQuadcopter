# Nano225 Hardware BOM

This BOM keeps the aircraft practical for a 225 g all-up target with 43 g payload reserve. Choose real parts by measured mass, not only catalog mass.

| Subsystem | Recommended part class | Target mass | Notes |
|---|---:|---:|---|
| Frame plates | 1.5-2.0 mm carbon/G10 bottom + 1.5 mm top | 18-24 g | Use the SVG cut templates in `cad/svg`. |
| Optional guards | PETG/nylon 2.5 inch ring guard | 16-26 g | Remove if payload or endurance matters. |
| Motors | 4x 1103/1104 7500-10000 KV | 18-24 g total | 2S/3S capable, 9x9 M2 mount. |
| Props | 2.5 inch bi-blade/tri-blade | 3-5 g | Start with bi-blade for efficiency. |
| FC/ESC | 25.5 x 25.5 AIO F4/F7, 12-20 A ESC | 7-10 g | Betaflight/INAV compatible. |
| Receiver | ELRS 2.4 GHz nano receiver | 0.5-1.5 g | UART receiver recommended. |
| FPV camera | Nano analog/digital camera | 2-8 g | Keep lens protected by front mount. |
| VTX | 25-400 mW nano VTX | 2-6 g | Use legal power levels. |
| Battery | 2S 450-650 mAh LiPo XT30 | 28-42 g | 450 mAh recommended with payload. |
| Hardware | M2 screws, standoffs, straps, wires | 10-18 g | Nylon screws save mass but reduce strength. |
| Payload | Camera/sensor package | up to 43 g | Payload tray is sized for this envelope. |

## Mass budget target

| Category | Target mass |
|---|---:|
| Airframe + printed parts | 34 g |
| Propulsion | 27 g |
| Avionics + video | 22 g |
| Battery | 38 g |
| Wiring/hardware | 18 g |
| Tuning margin | 43 g |
| Payload reserve | 43 g |
| **Maximum takeoff mass** | **225 g** |

Keep the center of gravity within ±5 mm of the motor-center origin after payload installation.
