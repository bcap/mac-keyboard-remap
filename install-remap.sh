#!/usr/bin/env bash
# Install the keyboard remap and persist it across reboots.
#
# Applies the KEY_REMAPS table from config.sh to every keyboard matched by
# KEYBOARDS (live), then installs a per-user LaunchAgent that re-applies it at
# every login. Edit KEY_REMAPS and KEYBOARDS in config.sh, not here.
#
# Inspect / debug afterwards:
#   hidutil property --matching "$KEYBOARDS" --get UserKeyMapping   # current mapping
#   launchctl print "gui/$(id -u)/$LABEL"                           # agent status
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
source ./config.sh

# build_mapping: emit the hidutil UserKeyMapping JSON from KEY_REMAPS.
build_mapping() {
  local entries=() src dst pair
  for pair in "${KEY_REMAPS[@]}"; do
    read -r src dst <<<"$pair"
    entries+=("{\"HIDKeyboardModifierMappingSrc\":$src,\"HIDKeyboardModifierMappingDst\":$dst}")
  done
  local IFS=,
  printf '{"UserKeyMapping":[%s]}' "${entries[*]}"
}

# list_matched: one line per device KEYBOARDS currently matches (Services section).
# Columns are: VendorID ProductID LocationID UsagePage Usage RegistryID Transport
# Class <Product...> UserClass Built-In. Product can contain spaces, so it is
# fields 9..NF-2.
list_matched() {
  hidutil list --matching "$KEYBOARDS" 2>/dev/null | awk '
    /^Services:/ { insec=1; next }
    /^Devices:/  { insec=0 }
    insec && NF==0 { insec=0 }
    insec && $1=="VendorID" { next }   # skip column header
    insec {
      prod=""
      for (i=9; i<=NF-2; i++) prod = prod (i>9 ? " " : "") $i
      printf "  - %s (VendorID=%s ProductID=%s)\n", prod, $1, $2
    }
  '
}

MAPPING="$(build_mapping)"

echo "Keyboards matched (these will be remapped):"
matched="$(list_matched)"
if [[ -z "$matched" ]]; then
  echo "  (none currently connected — live apply will be a no-op)"
else
  echo "$matched"
fi

echo
echo "Applying remap to matched keyboards (live)..."
# Scoped --set is idempotent: re-running just overwrites each device's mapping.
hidutil property --matching "$KEYBOARDS" --set "$MAPPING" >/dev/null

echo
echo "Writing LaunchAgent: $PLIST"
mkdir -p "$HOME/Library/LaunchAgents"
# The plist embeds KEYBOARDS+MAPPING statically so it runs standalone at login
# (no dependency on these scripts being present).
cat > "$PLIST" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>$LABEL</string>
    <key>ProgramArguments</key>
    <array>
        <string>/usr/bin/hidutil</string>
        <string>property</string>
        <string>--matching</string>
        <string>$KEYBOARDS</string>
        <string>--set</string>
        <string>$MAPPING</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
</dict>
</plist>
EOF

echo "Loading LaunchAgent..."
launchctl bootout "gui/$(id -u)/$LABEL" 2>/dev/null || true
launchctl bootstrap "gui/$(id -u)" "$PLIST"

echo "Done"
