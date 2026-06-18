# Mac keyboard remap

Persistent, per-device key remapping on macOS via `hidutil`, scoped to whichever
keyboard(s) you choose. Survives reboots through a per-user LaunchAgent.

Default config makes the **built-in** Apple ISO keyboard behave like ANSI under
the US-International layout: the `§` key (left of `1`) types `` ` ``/`~`, and the
original grave key is disabled. Edit `config.sh` to target any keyboard and any
set of remaps.

## Files

- `config.sh` — **edit this.** Target devices (`KEYBOARDS`), the remap table
  (`KEY_REMAPS`), and the LaunchAgent identity (`LABEL`/`PLIST`).
- `keys.sh` — HID key codes as `KEY_<name>` (sourced by `config.sh`).
- `install-remap.sh` — apply live + install/load the LaunchAgent (`RunAtLoad`).
- `uninstall-remap.sh` — unload agent, remove plist, reset the matched keyboards.

## Usage

```sh
./install-remap.sh     # apply + persist across reboots
./uninstall-remap.sh   # revert
```

`install-remap.sh` logs which keyboards it matched before applying. Re-run it
after editing `config.sh`.

## Choosing which keyboard(s) — `KEYBOARDS`

`KEYBOARDS` is a `hidutil` matching dict. The default matches the built-in
keyboard (it enumerates as VendorID 0 / ProductID 0 over FIFO):

```sh
KEYBOARDS='{"VendorID":0,"ProductID":0,"PrimaryUsagePage":1,"PrimaryUsage":6}'
```

Discover connected keyboards and their IDs:

```sh
hidutil list --matching '{"PrimaryUsagePage":1,"PrimaryUsage":6}'
```

Then narrow `KEYBOARDS` by `VendorID`/`ProductID` to target a specific device.
`PrimaryUsagePage:1, PrimaryUsage:6` restricts the match to the keyboard service.

## Editing the remap — `KEY_REMAPS`

In `config.sh`, edit `KEY_REMAPS` — one `"SRC DST"` pair per entry (codes from
`keys.sh`):

- **Remap** a key: `"$KEY_CAPS_LOCK $KEY_ESCAPE"`.
- **Swap** two keys: add both directions.
- **Disable** a key: set DST to `$KEY_NONE`.

Key codes use the form `0x7_00000000 | usage` (page `0x07` = Keyboard/Keypad).
Find a key's usage via the USB HID Usage Tables (page 0x07) or
Karabiner-Elements EventViewer (`brew install karabiner-elements`).

## Debugging

```sh
# Active mapping on the matched keyboard(s)
hidutil property --matching "$KEYBOARDS" --get UserKeyMapping

# LaunchAgent status (LABEL from config.sh)
launchctl print "gui/$(id -u)/com.github.bcap.mac-keyboard-remap"
```

## Notes

- The remap is scoped with `hidutil --matching`, so non-matched keyboards are
  untouched.
- The LaunchAgent re-applies at **login** only. A keyboard plugged in after
  login won't get the mapping until the next login — fine for the built-in
  keyboard, relevant for hot-pluggable USB boards.
- `uninstall-remap.sh` resets `UserKeyMapping` only on the matched keyboards.
