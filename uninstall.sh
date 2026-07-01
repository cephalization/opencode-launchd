#!/bin/sh

set -eu

LABEL="com.tony.opencode-web"
PLIST_PATH="$HOME/Library/LaunchAgents/$LABEL.plist"

if launchctl print "gui/$(id -u)/$LABEL" >/dev/null 2>&1; then
  launchctl bootout "gui/$(id -u)" "$PLIST_PATH"
fi

rm -f "$PLIST_PATH"

printf 'Removed %s\n' "$LABEL"
