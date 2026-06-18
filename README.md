# Mac Keyboard Remap

Persistent, per-device key remapping on macOS, scoped to whichever keyboard(s) you choose. Survives reboots through a per-user LaunchAgent.

I originally wrote this to deal with the annoying fact that the `§` key in the ISO keyboard is in place of `~`.

The default config changes `§` for `~` and disables the original `~` key, but you can edit `config.sh` to target any keyboard and any set of remaps of your liking.

This tool uses only `hidutil` under the hood, which is native on MacOS. So there is no need to install extra tooling for running this.

## Files

- `config.sh` — **edit this.** Target devices (`KEYBOARDS`) and the remap table
  (`KEY_REMAPS`) are defined here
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

Check keycodes in `keys.sh`

### Keycodes Spec

Key codes use the form `0x7_00000000 | usage` (page `0x07` = Keyboard/Keypad).

The constants are part of the USB specification, which can check at https://www.usb.org/sites/default/files/documents/hut1_12v2.pdf, page 53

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
