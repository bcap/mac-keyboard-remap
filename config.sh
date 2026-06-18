#!/usr/bin/env bash

# Known HID key codes as KEY_<name> (see keys.sh for the full list).
source "$(dirname "${BASH_SOURCE[0]}")/keys.sh"

# ---- Target devices matching ----
# Restrict the remap to the BUILT-IN MacBook keyboard only, but feel free to edit
#
# Discover keyboards and their VendorID/ProductID with:
#     hidutil list --matching '{"PrimaryUsagePage":1,"PrimaryUsage":6}'

# Macbook internal keyboard has both VendorId and ProductID 0
KEYBOARDS='{"VendorID":0,"ProductID":0,"PrimaryUsagePage":1,"PrimaryUsage":6}'

# ---- Remap table ----
# Key codes (KEY_<name>) come from keys.sh. Check that file for key contansts
# One "SRC DST" pair per array entry:
#   * Remap one key  -> a single "SRC DST" line.
#   * Swap two keys  -> add 2 entries, one for each direction.
#   * Disable a key  -> set DST to "$KEY_NONE".
# SRC is the physical key being pressed; DST is the key it should act as.
KEY_REMAPS=(
  # § key becomes ` key
  "$KEY_NONUS_BACKSLASH  $KEY_GRAVE"
  # original ` key is disabled
  "$KEY_GRAVE            $KEY_NONE"   
)

# ---- LaunchAgent identity ----
# Those are needed to persist remaps across reboots by using a Launch Agent
# First run uninstall.sh before editing this, or else you may end up with 
# 2 (or more) login agents doing remapping
LABEL="com.github.bcap.mac-keyboard-remap"
PLIST="$HOME/Library/LaunchAgents/$LABEL.plist"
