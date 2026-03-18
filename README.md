# claude-notify

Native OS notifications when Claude Code needs your attention. Works on macOS, Linux, and Windows, regardless of terminal or IDE.

## What it does

When Claude Code is waiting for input (permission prompts, questions, task completion), you get a system notification with sound. Switch to another window without worrying about missing prompts.

## Install

```bash
/plugin marketplace add chinmaykunkikar/claude-notify
```

Then enable it in your plugin settings.

## Platform support

| Platform | Notification system | Prerequisites |
|----------|-------------------|---------------|
| macOS | Notification Center via `osascript` | None (built-in) |
| Linux | freedesktop.org via `notify-send` | `libnotify-bin` (`sudo apt install libnotify-bin`) |
| Windows | Toast notifications via PowerShell | None (built-in) |

Linux covers GNOME, KDE Plasma, Xfce, LXDE, Cinnamon, MATE, and any desktop implementing the freedesktop.org notification spec.

## How it works

Uses Claude Code's `Notification` hook, which fires whenever Claude becomes idle and needs user input. The hook runs a shell script that detects your OS and calls the native notification tool.

## Local development

```bash
claude --plugin-dir ./claude-notify
```

## License

MIT
