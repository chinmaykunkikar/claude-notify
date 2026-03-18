#!/bin/bash

# Read hook event data from stdin
input=$(cat)

# Extract the notification message from the JSON payload
message=$(echo "$input" | python3 -c "
import sys, json
try:
    data = json.load(sys.stdin)
    print(data.get('message', 'Claude needs your attention'))
except Exception:
    print('Claude needs your attention')
" 2>/dev/null)

if [ -z "$message" ]; then
  message="Claude needs your attention"
fi

title="Claude Code"

case "$(uname -s)" in
  Darwin)
    osascript -e "display notification \"$message\" with title \"$title\" sound name \"Ping\""
    ;;
  Linux)
    if command -v notify-send &>/dev/null; then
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
