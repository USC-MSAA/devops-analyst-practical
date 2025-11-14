#!/bin/bash


# Get environment variables from Docker Compose and display them
echo ""
echo "----------------------- Build Information ---------------------------"
echo -e "\033[1mBuild Number:\033[0m     $BUILD_NUMBER"
echo -e "\033[1mCourse Number:\033[0m    $COURSE_PREFIX-$COURSE_NUMBER"
echo -e "\033[1mTASK:\033[0m             $TASK_NAME $TASK_NUMBER"
echo "---------------------------------------------------------------------"
echo ""

# Run Scripts
/scripts/system/check_mount.sh

# Start Jupyter and/or code to keep the container alive.
echo ""
echo "Starting Jupyter - ensure you have port 7777 mapped to a port on your local computer."
echo ""
echo -e "Open a browser on your computer to \033[1;32mhttp://localhost:7777\033[0m once Jupyter starts to continue."
echo ""
echo ""
echo "====================================================================="
echo ""
# Start Jupyter Notebook in background, logging level 40 for errors only, no token or password for simplicity.
jupyter notebook \
  --ServerApp.token='' \
  --ServerApp.password='' \
  --ip=0.0.0.0 \
  --port=7777 \
  --no-browser \
  --NotebookApp.open_browser=false \
  --allow-root \
  --ServerApp.log_level=40 \

