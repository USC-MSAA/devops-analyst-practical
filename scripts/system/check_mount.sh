#!/bin/bash

MOUNT_POINT="/app"
echo -e "Checking that the /app folder is mounted..."
if mountpoint -q "$MOUNT_POINT"; then
    echo -e "\033[1;32mSuccess: $MOUNT_POINT is mounted.\033[0m"
    echo -e "\033[1;32mPlease be sure to save your files in '$MOUNT_POINT' so they are retained if the container is updated or deleted.\033[0m"

else
    echo -e "\033[1;31mWarning: No folder is mounted at $MOUNT_POINT!\033[0m"
fi