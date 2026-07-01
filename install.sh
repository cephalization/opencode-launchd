#!/bin/sh

set -eu

LABEL="com.tony.opencode-web"
PORT="4096"
PLIST_PATH="$HOME/Library/LaunchAgents/$LABEL.plist"
STDOUT_PATH="$HOME/Library/Logs/opencode-web.out.log"
STDERR_PATH="$HOME/Library/Logs/opencode-web.err.log"

if command -v opencode >/dev/null 2>&1; then
  OPENCODE_BIN=$(command -v opencode)
elif [ -x "$HOME/.opencode/bin/opencode" ]; then
  OPENCODE_BIN="$HOME/.opencode/bin/opencode"
else
  printf 'Could not find `opencode` in PATH or at %s\n' "$HOME/.opencode/bin/opencode" >&2
  exit 1
fi

mkdir -p "$HOME/Library/LaunchAgents" "$HOME/Library/Logs"

cat > "$PLIST_PATH" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key>
  <string>$LABEL</string>

  <key>ProgramArguments</key>
  <array>
    <string>$OPENCODE_BIN</string>
    <string>web</string>
    <string>--mdns</string>
    <string>--port</string>
    <string>$PORT</string>
  </array>

  <key>RunAtLoad</key>
  <true/>

  <key>KeepAlive</key>
  <true/>

  <key>StandardOutPath</key>
  <string>$STDOUT_PATH</string>

  <key>StandardErrorPath</key>
  <string>$STDERR_PATH</string>
</dict>
</plist>
EOF

plutil -lint "$PLIST_PATH"

if launchctl print "gui/$(id -u)/$LABEL" >/dev/null 2>&1; then
  launchctl bootout "gui/$(id -u)" "$PLIST_PATH"
fi

launchctl bootstrap "gui/$(id -u)" "$PLIST_PATH"
launchctl kickstart -k "gui/$(id -u)/$LABEL"

printf 'Installed %s using %s\n' "$LABEL" "$OPENCODE_BIN"
printf 'Port: %s\n' "$PORT"
printf 'Logs: %s and %s\n' "$STDOUT_PATH" "$STDERR_PATH"
