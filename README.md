# hey-claude

Native OS notifications when Claude Code needs your attention. Works on macOS, Linux, and Windows, regardless of terminal or IDE.

## What it does

When Claude Code is waiting for input, you get a system notification with sound. Switch to another window without worrying about missing prompts.

- **Permission prompts** → "Waiting for permission"
- **Questions, task completion** → "Ready for input"
- **Bell fallback** → dock bounce / tab flash in most terminals

## Install

```bash
/plugin marketplace add chinmaykunkikar/hey-claude
```

Then enable it in your plugin settings.

## Platform support

| Platform | Notification system | Prerequisites |
|----------|-------------------|---------------|
| macOS | Notification Center via `osascript` | None (built-in) |
| Linux | freedesktop.org via `notify-send` | `libnotify-bin` (`sudo apt install libnotify-bin`) |
| Windows | Toast notifications via PowerShell | None (built-in) |
| WSL | Windows toast via `powershell.exe` | None (built-in) |

Linux covers GNOME, KDE Plasma, Xfce, LXDE, Cinnamon, MATE, and any desktop implementing the freedesktop.org notification spec.

## How it works

Uses Claude Code's `Notification` hook with specific matchers for different events. The hook runs a shell script that detects your OS and calls the native notification tool. A terminal bell (`\a`) is also sent as a fallback for dock bounce / tab flash.

## Local development

```bash
claude --plugin-dir .
```

## License

MIT
