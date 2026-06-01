# Wiring Guide

## Core wiring

| Connection | Recommendation |
|---|---|
| Battery | XT30 to AIO VBAT/GND |
| Motors | Direct solder to AIO ESC pads M1-M4 |
| Receiver | UART RX/TX + 5V/GND, CRSF/ELRS protocol |
| FPV camera | 5V/GND/video to VTX or FC OSD camera pads |
| VTX | 5V/9V regulated pad if available, video from FC OSD |
| Buzzer | Optional self-powered buzzer on buzzer pads |
| Payload | Dedicated 5V/BEC pad only if current is within regulator limit |

## Noise control

- Twist battery leads lightly.
- Keep camera/VTX video wire away from motor phases.
- Add low-ESR capacitor near VBAT if the AIO manufacturer recommends it.
- Use soft mounting for the flight controller.

## Payload power warning

The 43 g payload should not automatically be powered from the FC regulator. If payload draw is above the regulator rating, use a separate micro BEC and common ground.
