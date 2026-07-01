# opencode-launchd

Installs a per-user macOS `launchd` agent that starts `opencode web --mdns --port 4096` at login.

## What it does

- Detects the `opencode` binary from `PATH`
- Falls back to `~/.opencode/bin/opencode`
- Writes `~/Library/LaunchAgents/com.tony.opencode-web.plist`
- Loads it with `launchctl`
- Restarts the agent if it already exists
- Pins the web server to port `4096`

## Install

```sh
./install.sh
```

## Uninstall

```sh
./uninstall.sh
```

## Verify

```sh
launchctl print gui/$(id -u)/com.tony.opencode-web
```

## Logs

```text
~/Library/Logs/opencode-web.out.log
~/Library/Logs/opencode-web.err.log
```

## Notes

- The script uses the label `com.tony.opencode-web`.
- If you want a different label for another machine or user, edit `LABEL` in both scripts.
- `launchd` does not inherit your interactive shell environment, so if `opencode` ever needs extra environment variables, add them to the generated plist in `install.sh`.
