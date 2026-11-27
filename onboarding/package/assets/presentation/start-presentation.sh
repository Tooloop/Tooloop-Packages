#!/bin/bash

# List of Chromium Command Line Switches
# https://peter.sh/experiments/chromium-command-line-switches/

COMMAND="chromium-browser \
--ozone-platform-hint \
--window-size=800,600 \
--app=file:///media/assets/data/index.html"

if [ $EUID == 0 ]; then
    /bin/bash /assets/presentation/stop-presentation.sh
    sleep 0.1
    su tooloop -c "$COMMAND" &
else
    /bin/bash /assets/presentation/stop-presentation.sh
    sleep 0.1
    $COMMAND &
fi

exit 0