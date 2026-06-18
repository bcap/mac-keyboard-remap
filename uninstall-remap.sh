#!/usr/bin/env bash
# Revert the remap installed by install-remap.sh.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
source ./config.sh

echo "Unloading LaunchAgent..."
launchctl bootout "gui/$(id -u)/$LABEL" 2>/dev/null || true

echo "Removing $PLIST"
rm -f "$PLIST"

# Clear mappings on the matched (built-in) keyboard only, leaving external
# keyboards untouched. Harmless if nothing was set.
echo "Resetting key mappings on the built-in keyboard (live)..."
hidutil property --matching "$KEYBOARDS" --set '{"UserKeyMapping":[]}' >/dev/null

echo "Done"
