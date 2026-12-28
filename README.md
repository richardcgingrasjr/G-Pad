# G-Pad
Open Source PC Gaming pad using QMK/ZMK firmware

## Original Draft Design
Originally designed around the [postage board](https://github.com/LifeIsOnTheWire/Postage-Board) using the QMK firmware. Works well but since the board is no longer produced makes the current design outdated. In theory could work with other boards that fit the form factor but have not been tested.

The qmk firmware is located in [version_1_qmk](./firmware/qmk_postage_board/README.md)

The hardware files are located in [version_1_hardware](./hardware/V1/README.md)

![image of the final device assembled](./images/version_1_assembled.jpg)
![handwiring for the board](./images/version_1_handwired.jpg)
![Controller soldered to the switches](./images/version_1_controller.jpg)

## Version 2
Version 2 was been re-created in OpenSCAD to allow the ability to customize it, as well as more easily add support for different control boards.
![Complete Version2](./images/version_2_framework.jpg)

### Bill of Materials
- Approximately 170 grams fo PLA
- 50 IN41481N diodes
- 48 Switches
- 2 encoders
- 1 encoder cap
- 4 rubber feet with diameter of about 13mm
- couple feet of wire
- 1 Framework Control Board


### Printing
Print all 6 parts (angle.stl, bottom.stl, button.stl, knob.stl, switch.stl and top.stl) as oriented with whatever print settings you wish. The only part that needs support is the switch.

### Assembly
Wire the matrix in a Column to Row configuration as seen below.
![handwiring of matrix](./images/version_2_framework_matrix.jpg)

Wire everything to the control board as shows in this table
| Control Board Pin | Keyboard        |
| :---------------- | :-------------- |
| P1.16             | Col0            |
| P1.14             | Col1            |
| P1.12             | Col2            |
| P1.10             | Col3            |
| P1.08             | Col4            |
| P1.06             | Col5            |
| P1.04             | Col6            |
| P1.17             | Row0            |
| P1.15             | Row1            |
| P1.13             | Row2            |
| P1.11             | Row3            |
| P1.09             | Row4            |
| P1.07             | Row5            |
| P1.05             | Row6            |
| P1.19             | Row7            |
| P0.02             | Left Encoder A  |
| P0.00             | Left Encoder B  |
| PO.03             | Right Encoder A |
| P0.01             | Right Encoder B |
| GND               | Encoder Ground  |

### Firmware

Building
```bash
cd firmware/zmk_framework_control_board/ # Move into firmware folder
scripts/build.sh --setup                 # once: fetches about 4 GB into .zmk/
scripts/build.sh                         # builds and signs
```

Flashing
```bash
mcumgr --conntype serial --connstring dev=/dev/ttyACM0,baud=115200 image upload ./build/framework_cb_matrix/zephyr/zmk.signed.bin
mcumgr --conntype serial --connstring dev=/dev/ttyACM0,baud=115200 reset
```
