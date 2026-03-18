# hey-claude

Get notified when Claude Code is waiting for you.

Switch tabs, do other work. When Claude needs your input, you get a system notification.

## Install

```bash
/plugin marketplace add chinmaykunkikar/hey-claude
```

## What triggers a notification?

- Claude is asking for **permission** to run a tool
- Claude is **done** and waiting for your next message

## Works on

- **macOS** (built-in, no setup)
- **Linux** (needs `notify-send`: `sudo apt install libnotify-bin`)
- **Windows** (built-in)
- **WSL** (built-in)

## Local development

```bash
claude --plugin-dir .
```

## License

MIT
