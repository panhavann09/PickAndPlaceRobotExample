#ifndef CANCONTROL__VISIBILITY_CONTROL_H_
#define CANCONTROL__VISIBILITY_CONTROL_H_
#if defined _WIN32 || defined __CYGWIN__
  #ifdef __GNUC__
    #define CANCONTROL_EXPORT __attribute__ ((dllexport))
    #define CANCONTROL_IMPORT __attribute__ ((dllimport))
  #else
    #define CANCONTROL_EXPORT __declspec(dllexport)
    #define CANCONTROL_IMPORT __declspec(dllimport)
  #endif
  #ifdef CANCONTROL_BUILDING_LIBRARY
    #define CANCONTROL_PUBLIC CANCONTROL_EXPORT
  #else
    #define CANCONTROL_PUBLIC CANCONTROL_IMPORT
  #endif
  #define CANCONTROL_PUBLIC_TYPE CANCONTROL_PUBLIC
  #define CANCONTROL_LOCAL
#else
  #define CANCONTROL_EXPORT __attribute__ ((visibility("default")))
  #define CANCONTROL_IMPORT
  #if __GNUC__ >= 4
    #define CANCONTROL_PUBLIC __attribute__ ((visibility("default")))
    #define CANCONTROL_LOCAL  __attribute__ ((visibility("hidden")))
  #else
    #define CANCONTROL_PUBLIC
    #define CANCONTROL_LOCAL
  #endif
  #define CANCONTROL_PUBLIC_TYPE
#endif
#endif  // CANCONTROL__VISIBILITY_CONTROL_H_
// Generated 12-Mar-2026 11:20:57
 