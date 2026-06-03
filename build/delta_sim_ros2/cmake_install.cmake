# Install script for directory: D:/Master/Mechatronic/matlab/PickAndPlaceRobotExample/PickAndPlaceRobotExample/src/delta_sim_ros2

# Set the install prefix
if(NOT DEFINED CMAKE_INSTALL_PREFIX)
  set(CMAKE_INSTALL_PREFIX "D:/Master/Mechatronic/matlab/PickAndPlaceRobotExample/PickAndPlaceRobotExample/install")
endif()
string(REGEX REPLACE "/$" "" CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")

# Set the install configuration name.
if(NOT DEFINED CMAKE_INSTALL_CONFIG_NAME)
  if(BUILD_TYPE)
    string(REGEX REPLACE "^[^A-Za-z0-9_]+" ""
           CMAKE_INSTALL_CONFIG_NAME "${BUILD_TYPE}")
  else()
    set(CMAKE_INSTALL_CONFIG_NAME "RelWithDebInfo")
  endif()
  message(STATUS "Install configuration: \"${CMAKE_INSTALL_CONFIG_NAME}\"")
endif()

# Set the component getting installed.
if(NOT CMAKE_INSTALL_COMPONENT)
  if(COMPONENT)
    message(STATUS "Install component: \"${COMPONENT}\"")
    set(CMAKE_INSTALL_COMPONENT "${COMPONENT}")
  else()
    set(CMAKE_INSTALL_COMPONENT)
  endif()
endif()

# Is this installation the result of a crosscompile?
if(NOT DEFINED CMAKE_CROSSCOMPILING)
  set(CMAKE_CROSSCOMPILING "FALSE")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/delta_sim_ros2" TYPE EXECUTABLE FILES "D:/Master/Mechatronic/matlab/PickAndPlaceRobotExample/PickAndPlaceRobotExample/build/delta_sim_ros2/delta_sim_ros2.exe")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/ament_index/resource_index/package_run_dependencies" TYPE FILE FILES "D:/Master/Mechatronic/matlab/PickAndPlaceRobotExample/PickAndPlaceRobotExample/build/delta_sim_ros2/ament_cmake_index/share/ament_index/resource_index/package_run_dependencies/delta_sim_ros2")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/ament_index/resource_index/parent_prefix_path" TYPE FILE FILES "D:/Master/Mechatronic/matlab/PickAndPlaceRobotExample/PickAndPlaceRobotExample/build/delta_sim_ros2/ament_cmake_index/share/ament_index/resource_index/parent_prefix_path/delta_sim_ros2")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/delta_sim_ros2/environment" TYPE FILE FILES "C:/Program Files/MATLAB/R2025b/sys/ros2/win64/ros2/share/ament_cmake_core/cmake/environment_hooks/environment/ament_prefix_path.bat")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/delta_sim_ros2/environment" TYPE FILE FILES "D:/Master/Mechatronic/matlab/PickAndPlaceRobotExample/PickAndPlaceRobotExample/build/delta_sim_ros2/ament_cmake_environment_hooks/ament_prefix_path.dsv")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/delta_sim_ros2/environment" TYPE FILE FILES "C:/Program Files/MATLAB/R2025b/sys/ros2/win64/ros2/share/ament_cmake_core/cmake/environment_hooks/environment/path.bat")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/delta_sim_ros2/environment" TYPE FILE FILES "D:/Master/Mechatronic/matlab/PickAndPlaceRobotExample/PickAndPlaceRobotExample/build/delta_sim_ros2/ament_cmake_environment_hooks/path.dsv")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/delta_sim_ros2" TYPE FILE FILES "D:/Master/Mechatronic/matlab/PickAndPlaceRobotExample/PickAndPlaceRobotExample/build/delta_sim_ros2/ament_cmake_environment_hooks/local_setup.bat")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/delta_sim_ros2" TYPE FILE FILES "D:/Master/Mechatronic/matlab/PickAndPlaceRobotExample/PickAndPlaceRobotExample/build/delta_sim_ros2/ament_cmake_environment_hooks/local_setup.dsv")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/delta_sim_ros2" TYPE FILE FILES "D:/Master/Mechatronic/matlab/PickAndPlaceRobotExample/PickAndPlaceRobotExample/build/delta_sim_ros2/ament_cmake_environment_hooks/package.dsv")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/ament_index/resource_index/packages" TYPE FILE FILES "D:/Master/Mechatronic/matlab/PickAndPlaceRobotExample/PickAndPlaceRobotExample/build/delta_sim_ros2/ament_cmake_index/share/ament_index/resource_index/packages/delta_sim_ros2")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/delta_sim_ros2/cmake" TYPE FILE FILES "D:/Master/Mechatronic/matlab/PickAndPlaceRobotExample/PickAndPlaceRobotExample/build/delta_sim_ros2/ament_cmake_export_include_directories/ament_cmake_export_include_directories-extras.cmake")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/delta_sim_ros2/cmake" TYPE FILE FILES
    "D:/Master/Mechatronic/matlab/PickAndPlaceRobotExample/PickAndPlaceRobotExample/build/delta_sim_ros2/ament_cmake_core/delta_sim_ros2Config.cmake"
    "D:/Master/Mechatronic/matlab/PickAndPlaceRobotExample/PickAndPlaceRobotExample/build/delta_sim_ros2/ament_cmake_core/delta_sim_ros2Config-version.cmake"
    )
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/delta_sim_ros2" TYPE FILE FILES "D:/Master/Mechatronic/matlab/PickAndPlaceRobotExample/PickAndPlaceRobotExample/src/delta_sim_ros2/package.xml")
endif()

if(CMAKE_INSTALL_COMPONENT)
  set(CMAKE_INSTALL_MANIFEST "install_manifest_${CMAKE_INSTALL_COMPONENT}.txt")
else()
  set(CMAKE_INSTALL_MANIFEST "install_manifest.txt")
endif()

string(REPLACE ";" "\n" CMAKE_INSTALL_MANIFEST_CONTENT
       "${CMAKE_INSTALL_MANIFEST_FILES}")
file(WRITE "D:/Master/Mechatronic/matlab/PickAndPlaceRobotExample/PickAndPlaceRobotExample/build/delta_sim_ros2/${CMAKE_INSTALL_MANIFEST}"
     "${CMAKE_INSTALL_MANIFEST_CONTENT}")
