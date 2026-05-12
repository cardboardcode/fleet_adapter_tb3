#!/usr/bin/env bash

PACKAGE_NAME="fleet_adapter_tb3"
CONFIG_FILE="/${PACKAGE_NAME}_ws/src/$PACKAGE_NAME/config.yaml"
NAV_GRAPH_FILE="/${PACKAGE_NAME}_ws/src/$PACKAGE_NAME/nav_graph.yaml"
TRAJECTORY_SERVER_URL="ws://localhost:8000/_internal"

docker run -it --rm \
	--name fleet_adapter_tb3_c \
	--network host \
	-e RCUTILS_COLORIZED_OUTPUT=1 \
	-e RMW_IMPLEMENTATION=rmw_cyclonedds_cpp \
	-v ./$PACKAGE_NAME/config/config.yaml:$CONFIG_FILE \
    -v ./$PACKAGE_NAME/config/nav_graph.yaml:$NAV_GRAPH_FILE \
fleet_adapter_tb3:jazzy bash \
-c  "source /ros_entrypoint.sh && \
ros2 launch $PACKAGE_NAME run.launch.xml \
config_file:=$CONFIG_FILE \
nav_graph_file:=$NAV_GRAPH_FILE \
server_uri:=$TRAJECTORY_SERVER_URL"

unset CONFIG_FILE NAV_GRAPH_FILE