cmake_minimum_required(VERSION 3.8)
project(scorpion_hexapod)

find_package(ament_cmake REQUIRED)

# Install Gazebo launch, URDF, sensor configs, and custom worlds
install(DIRECTORY launch urdf_xacro sensors worlds
  DESTINATION share/${PROJECT_NAME}
)

# Install STL meshes so package://scorpion_hexapod/meshes/... resolves cleanly
if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/robot_description/meshes")
  install(DIRECTORY robot_description/meshes
    DESTINATION share/${PROJECT_NAME}
  )
endif()

# Install controller configuration from repo-level Config/ folder
if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/../Config/hexapod_controllers.yaml")
  install(FILES "${CMAKE_CURRENT_SOURCE_DIR}/../Config/hexapod_controllers.yaml"
    DESTINATION share/${PROJECT_NAME}/config
  )
endif()

# Install Tripod Gait teleop script from repo-level Scripts/ folder as ROS 2 executable
if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/../Scripts/walk_hexapod.py")
  install(PROGRAMS "${CMAKE_CURRENT_SOURCE_DIR}/../Scripts/walk_hexapod.py"
    DESTINATION lib/${PROJECT_NAME}
  )
endif()

ament_package()
