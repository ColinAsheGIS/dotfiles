# Move the youtube space to second monitor
yabai -m space media --display 2;

# # Focus vim space
yabai -m rule --add --one-shot app="^Brave" space=vim;
open -a "Brave Browser.app" -n;
yabai -m rule --add --one-shot app="^Alacritty" space=vim;
open -a /Users/colin/alacritty/target/release/osx/Alacritty.app/Contents/MacOS/alacritty -n --args --working-directory ~/code/ -e tmux;

sleep 1; # mlg concurrency
vim_windows=$(yabai -m query --windows --space vim | jq ".[].id");
set -- $vim_windows;
yabai -m window $1 --swap $2;

# Set up daemons space
yabai -m rule --add --one-shot app="^Alacritty" space=daemons;
open -a /Users/colin/alacritty/target/release/osx/Alacritty.app/Contents/MacOS/alacritty -n --args -e spotify_player;

sleep 1;

yabai -m rule --add --one-shot app="^Alacritty" space=daemons;
open -a /Users/colin/alacritty/target/release/osx/Alacritty.app/Contents/MacOS/alacritty -n --args -e btm;

sleep 1;

# yabai -m rule --add --one-shot app="^Alacritty" space=daemons;
# open -a /Users/colin/alacritty/target/release/osx/Alacritty.app/Contents/MacOS/alacritty -n --args -e oxker;

# Set up youtube page
yabai -m rule --add --one-shot app="^Brave" space=media;
open -a "Brave Browser.app" -n;
