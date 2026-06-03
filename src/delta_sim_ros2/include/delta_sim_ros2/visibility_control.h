#ifndef DELTA_SIM_ROS2__VISIBILITY_CONTROL_H_
#define DELTA_SIM_ROS2__VISIBILITY_CONTROL_H_
#if defined _WIN32 || defined __CYGWIN__
  #ifdef __GNUC__
    #define DELTA_SIM_ROS2_EXPORT __attribute__ ((dllexport))
    #define DELTA_SIM_ROS2_IMPORT __attribute__ ((dllimport))
  #else
    #define DELTA_SIM_ROS2_EXPORT __declspec(dllexport)
    #define DELTA_SIM_ROS2_IMPORT __declspec(dllimport)
  #endif
  #ifdef DELTA_SIM_ROS2_BUILDING_LIBRARY
    #define DELTA_SIM_ROS2_PUBLIC DELTA_SIM_ROS2_EXPORT
  #else
    #define DELTA_SIM_ROS2_PUBLIC DELTA_SIM_ROS2_IMPORT
  #endif
  #define DELTA_SIM_ROS2_PUBLIC_TYPE DELTA_SIM_ROS2_PUBLIC
  #define DELTA_SIM_ROS2_LOCAL
#else
  #define DELTA_SIM_ROS2_EXPORT __attribute__ ((visibility("default")))
  #define DELTA_SIM_ROS2_IMPORT
  #if __GNUC__ >= 4
    #define DELTA_SIM_ROS2_PUBLIC __attribute__ ((visibility("default")))
    #define DELTA_SIM_ROS2_LOCAL  __attribute__ ((visibility("hidden")))
  #else
    #define DELTA_SIM_ROS2_PUBLIC
    #define DELTA_SIM_ROS2_LOCAL
  #endif
  #define DELTA_SIM_ROS2_PUBLIC_TYPE
#endif
#endif  // DELTA_SIM_ROS2__VISIBILITY_CONTROL_H_
// Generated 01-Jun-2026 13:43:32
 