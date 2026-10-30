# G-Pad
PC Gaming pad using QMK/ZMK firmware

## Draft Design
Originally designed around the [postage board](https://github.com/LifeIsOnTheWire/Postage-Board) using the QMK firmware. Works well but since the board is no longer produced makes the current design outdated.

The qmk firmware is located in [version_1_qmk](./version_1_qmk/README.md)

The hardware files are located in [version_1_hardware](./version_1_hardware/README.md)

![image of the final device assembled](/images/version_1_assembled.jpg)
![handwiring for the board](/images/version_1_handwired.jpg)
![Controller soldered to the switches](/images/version_1_controller.jpg)

## Next iteration of the design
The next version will first be designed around the new framework control board using QMK. The hardware design will require improvements to allow the use of a new board as well as a battery for wireless use. Ideally the design for holding the controller will be made modular as ideally want to be able to more easily support multiple controller boards so other firmware such as QMK could be used.