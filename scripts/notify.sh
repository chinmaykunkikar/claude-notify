#!/bin/bash

# Use argument if provided, otherwise parse from stdin JSON
if [ -n "$1" ]; then
  message="$1"
else
  input=$(cat)
  message=$(echo "$input" | python3 -c "
import sys, json
try:
    data = json.load(sys.stdin)
    print(data.get('message', 'Claude needs your attention'))
except Exception:
    print('Claude needs your attention')
" 2>/dev/null)
fi

if [ -z "$message" ]; then
  message="Claude needs your attention"
fi

title="Claude Code"

case "$(uname -s)" in
  Darwin)
    osascript -e "display notification \"$message\" with title \"$title\" sound name \"Ping\""
    ;;
  Linux)
    if grep -qi microsoft /proc/version 2>/dev/null; then
      # WSL: use Windows toast notifications via powershell.exe
      powershell.exe -Command "
        Add-Type -AssemblyName System.Windows.Forms
        \$n = New-Object System.Windows.Forms.NotifyIcon
        \$n.Icon = [System.Drawing.SystemIcons]::Information
        \$n.BalloonTipTitle = '$title'
        \$n.BalloonTipText = '$message'
        \$n.Visible = \$true
        \$n.ShowBalloonTip(5000)
        Start-Sleep -Milliseconds 5100
        \$n.Dispose()
      " 2>/dev/null
    elif command -v notify-send &>/dev/null; then
      notify-send --urgency=normal "$title" "$message"
    fi
    ;;
  MINGW*|MSYS*|CYGWIN*)
    powershell.exe -Command "
      \$null = [Windows.UI.Notifications.ToastNotificationManager, Windows.UI.Notifications, ContentType = WindowsRuntime]
      \$template = @\"
<toast duration=\"short\">
  <visual>
    <binding template=\"ToastText02\">
      <text id=\"1\">$title</text>
      <text id=\"2\">$message</text>
    </binding>
  </visual>
  <audio src=\"ms-winsoundevent:Notification.Default\"/>
</toast>
\"@
      \$xml = New-Object Windows.Data.Xml.Dom.XmlDocument
      \$xml.LoadXml(\$template)
      [Windows.UI.Notifications.ToastNotificationManager]::CreateToastNotifier('Claude Code').Show(
        [Windows.UI.Notifications.ToastNotification]::new(\$xml)
      )
    " 2>/dev/null
    ;;
esac

# Bell fallback: causes dock bounce / tab flash in most terminals
printf '\a' 2>/dev/null
