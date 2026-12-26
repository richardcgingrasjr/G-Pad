#include QMK_KEYBOARD_H

#define FN MO(1)
#define SETTING MO(2)
#define C_MICMT LCTL(LSFT(KC_M))
#define MKEY_01 RALT(KC_1)
#define MKEY_02 RALT(KC_2)
#define MKEY_03 RALT(KC_3)
#define MKEY_04 RALT(KC_4)
#define MKEY_05 RALT(KC_5)
#define MKEY_06 RALT(KC_6)
#define MKEY_07 RALT(KC_7)
#define MKEY_08 RALT(KC_8)
#define MKEY_09 RALT(KC_9)
#define MKEY_10 RALT(KC_0)
#define MKEY_11 RALT(KC_F13)
#define MKEY_12 RALT(KC_F14)
#define MKEY_13 RALT(KC_F15)
#define MKEY_14 RALT(KC_F16)
#define MKEY_15 RALT(KC_F17)
#define MKEY_16 RALT(KC_F18)
#define MKEY_17 RALT(KC_F19)
#define MKEY_18 RALT(KC_F20)
#define MKEY_19 RALT(KC_F21)
#define MKEY_20 RALT(KC_F22)
#define MKEY_21 RALT(KC_F23)
#define MKEY_22 RALT(KC_F23)

const uint16_t PROGMEM keymaps[][MATRIX_ROWS][MATRIX_COLS] = {

    [0] = LAYOUT_default(
		KC_MUTE,          KC_F8,   KC_H,    KC_B,    KC_P,    KC_I,
		                                    KC_N,    KC_J,    KC_M,
		MKEY_06, KC_ESC,  KC_F1,   KC_F2,   KC_F3,   KC_F4,   KC_F5,
		MKEY_05, KC_GRV,  KC_1,    KC_2,    KC_3,    KC_4,    KC_5,
		MKEY_04, KC_TAB,  KC_Q,    KC_W,    KC_E,    KC_R,    KC_T,
		MKEY_03, KC_DOT,  KC_A,    KC_S,    KC_D,    KC_F,    KC_G,
		MKEY_02, KC_LSFT, KC_Z,    KC_X,    KC_C,    KC_V,
		MKEY_01, KC_LCTL, FN,      KC_LALT,          KC_SPC),

    [1] = LAYOUT_default(
		C_MICMT,          MKEY_13, MKEY_14, MKEY_15, MKEY_16, MKEY_17,
		                                    MKEY_18, MKEY_19, MKEY_20,
		MKEY_12, _______, KC_F6,   KC_F7,   KC_F8,   KC_F9,   KC_F10,
		MKEY_11, _______, KC_6,    KC_7,    KC_8,    KC_9,    KC_0,
		MKEY_10, PB_1,    PB_29,   _______, _______, _______, _______,
		MKEY_09, PB_2,    _______, _______, _______, _______, _______,
		MKEY_08, PB_3,    _______, _______, _______, _______,
		MKEY_07, SETTING, _______, SETTING,          _______),

    [2] = LAYOUT_default(
		_______,          QK_MAKE, QK_BOOT, _______, _______, _______,
		                                    _______, _______, _______,
		PB_1,    PB_2,    PB_3,    PB_4,    PB_5,    PB_6,    PB_7,
		PB_8,    PB_9,    PB_10,   PB_11,   PB_12,   PB_13,   PB_14,
		PB_15,   PB_16,   PB_17,   PB_18,   PB_19,   PB_20,   PB_21,
		PB_22,   PB_23,   PB_24,   PB_25,   PB_26,   PB_27,   PB_28,
		PB_29,   PB_30,   PB_31,   PB_32,   _______, _______,
		_______, _______, _______, _______,          _______),
};

bool encoder_update_user(uint8_t index, bool clockwise) {
    if (index == 0) {
        if (clockwise) {
            tap_code(KC_VOLD);
        } else {
            tap_code(KC_VOLU);
        }
    }
    return false;
}

#ifdef OLED_ENABLE
// static void render_logo(void) {
//     static const char PROGMEM qmk_logo[] = {
//         0x80, 0x81, 0x82, 0x83, 0x84, 0x85, 0x86, 0x87, 0x88, 0x89, 0x8A, 0x8B, 0x8C, 0x8D, 0x8E, 0x8F, 0x90, 0x91, 0x92, 0x93, 0x94,
//         0xA0, 0xA1, 0xA2, 0xA3, 0xA4, 0xA5, 0xA6, 0xA7, 0xA8, 0xA9, 0xAA, 0xAB, 0xAC, 0xAD, 0xAE, 0xAF, 0xB0, 0xB1, 0xB2, 0xB3, 0xB4,
//         0xC0, 0xC1, 0xC2, 0xC3, 0xC4, 0xC5, 0xC6, 0xC7, 0xC8, 0xC9, 0xCA, 0xCB, 0xCC, 0xCD, 0xCE, 0xCF, 0xD0, 0xD1, 0xD2, 0xD3, 0xD4, 0x00
//     };

//     oled_write_P(qmk_logo, false);
// }

bool oled_task_user(void) {
    // Host Keyboard Layer Status
    // render_logo();
    oled_write_P(PSTR("Layer: "), false);

    switch (get_highest_layer(layer_state)) {
        case 0:
            oled_write_P(PSTR("Default\n"), false);
            break;
        case 1:
            oled_write_P(PSTR("FN\n"), false);
            break;
        case 2:
            oled_write_P(PSTR("SETTINGS\n"), false);
            break;
        default:
            // Or use the write_ln shortcut over adding '\n' to the end of your string
            oled_write_ln_P(PSTR("Undefined"), false);
    }
    return false;
}
#endif
