kill $(yabai -m query --windows | jq ".[].pid") || true
