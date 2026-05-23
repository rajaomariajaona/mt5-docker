#!/bin/bash

# Source common variables and functions
source /scripts/02-common.sh

# Run installation scripts
/scripts/03-install-mono.sh
/scripts/04-install-mt5.sh

# Start mt5_remote server in the background
cd /config && python -m mt5_remote .venv\Scripts\python.exe --mt5path "$mt5file" &

# Keep the script running
tail -f /dev/null
