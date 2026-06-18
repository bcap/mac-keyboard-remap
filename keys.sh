#!/usr/bin/env bash
# HID Keyboard/Keypad usage codes (USB HID Usage Tables, page 0x07).
#
# Each value is a 64-bit ID: high 32 bits = usage page, low 32 bits = usage.
#   0x7_00000000  ->  usage page 0x07 (Keyboard/Keypad).
# So 0x700000035 = keyboard page, usage 0x35.
#
# Side comment shows the character(s) the key produces on a US layout
# (unshifted / shifted). Use these as SRC/DST in config.sh's KEY_REMAPS.
#
# Spec: https://www.usb.org/sites/default/files/documents/hut1_12v2.pdf, page 53

KEY_NONE=0x700000000   # (no event) -> use as DST to DISABLE a key

# ---- Letters ----
KEY_A=0x700000004   # a A
KEY_B=0x700000005   # b B
KEY_C=0x700000006   # c C
KEY_D=0x700000007   # d D
KEY_E=0x700000008   # e E
KEY_F=0x700000009   # f F
KEY_G=0x70000000A   # g G
KEY_H=0x70000000B   # h H
KEY_I=0x70000000C   # i I
KEY_J=0x70000000D   # j J
KEY_K=0x70000000E   # k K
KEY_L=0x70000000F   # l L
KEY_M=0x700000010   # m M
KEY_N=0x700000011   # n N
KEY_O=0x700000012   # o O
KEY_P=0x700000013   # p P
KEY_Q=0x700000014   # q Q
KEY_R=0x700000015   # r R
KEY_S=0x700000016   # s S
KEY_T=0x700000017   # t T
KEY_U=0x700000018   # u U
KEY_V=0x700000019   # v V
KEY_W=0x70000001A   # w W
KEY_X=0x70000001B   # x X
KEY_Y=0x70000001C   # y Y
KEY_Z=0x70000001D   # z Z

# ---- Number row ----
KEY_1=0x70000001E   # 1 !
KEY_2=0x70000001F   # 2 @
KEY_3=0x700000020   # 3 #
KEY_4=0x700000021   # 4 $
KEY_5=0x700000022   # 5 %
KEY_6=0x700000023   # 6 ^
KEY_7=0x700000024   # 7 &
KEY_8=0x700000025   # 8 *
KEY_9=0x700000026   # 9 (
KEY_0=0x700000027   # 0 )

# ---- Whitespace / control ----
KEY_RETURN=0x700000028      # Return / Enter
KEY_ESCAPE=0x700000029      # Esc
KEY_DELETE=0x70000002A      # Backspace (delete left)
KEY_TAB=0x70000002B         # Tab
KEY_SPACE=0x70000002C       # Spacebar

# ---- Punctuation / symbols ----
KEY_MINUS=0x70000002D           # - _
KEY_EQUAL=0x70000002E           # = +
KEY_LEFT_BRACKET=0x70000002F    # [ {
KEY_RIGHT_BRACKET=0x700000030   # ] }
KEY_BACKSLASH=0x700000031       # \ |
KEY_NONUS_HASH=0x700000032      # # ~  (ISO non-US # key)
KEY_SEMICOLON=0x700000033       # ; :
KEY_QUOTE=0x700000034           # ' "
KEY_GRAVE=0x700000035           # ` ~  (ANSI: key left of "1")
KEY_COMMA=0x700000036           # , <
KEY_PERIOD=0x700000037          # . >
KEY_SLASH=0x700000038           # / ?
KEY_NONUS_BACKSLASH=0x700000064 # § ±  (ISO extra key; on this board, left of "1")

# ---- Locks / navigation ----
KEY_CAPS_LOCK=0x700000039   # Caps Lock
KEY_PRINT_SCREEN=0x700000046
KEY_SCROLL_LOCK=0x700000047
KEY_PAUSE=0x700000048
KEY_INSERT=0x700000049
KEY_HOME=0x70000004A
KEY_PAGE_UP=0x70000004B
KEY_DELETE_FORWARD=0x70000004C  # Forward delete (Del)
KEY_END=0x70000004D
KEY_PAGE_DOWN=0x70000004E
KEY_RIGHT=0x70000004F   # Right arrow
KEY_LEFT=0x700000050    # Left arrow
KEY_DOWN=0x700000051    # Down arrow
KEY_UP=0x700000052      # Up arrow
KEY_APPLICATION=0x700000065  # Menu / Application

# ---- Function keys ----
KEY_F1=0x70000003A
KEY_F2=0x70000003B
KEY_F3=0x70000003C
KEY_F4=0x70000003D
KEY_F5=0x70000003E
KEY_F6=0x70000003F
KEY_F7=0x700000040
KEY_F8=0x700000041
KEY_F9=0x700000042
KEY_F10=0x700000043
KEY_F11=0x700000044
KEY_F12=0x700000045

# ---- Modifiers ----
KEY_LEFT_CONTROL=0x7000000E0    # Left Control
KEY_LEFT_SHIFT=0x7000000E1      # Left Shift
KEY_LEFT_OPTION=0x7000000E2     # Left Alt / Option
KEY_LEFT_COMMAND=0x7000000E3    # Left GUI / Command
KEY_RIGHT_CONTROL=0x7000000E4   # Right Control
KEY_RIGHT_SHIFT=0x7000000E5     # Right Shift
KEY_RIGHT_OPTION=0x7000000E6    # Right Alt / Option
KEY_RIGHT_COMMAND=0x7000000E7   # Right GUI / Command
