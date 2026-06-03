#ifndef CUSTOM_MESSAGES__VISIBILITY_CONTROL_H_
#define CUSTOM_MESSAGES__VISIBILITY_CONTROL_H_
#if defined _WIN32 || defined __CYGWIN__
  #ifdef __GNUC__
    #define CUSTOM_MESSAGES_EXPORT __attribute__ ((dllexport))
    #define CUSTOM_MESSAGES_IMPORT __attribute__ ((dllimport))
  #else
    #define CUSTOM_MESSAGES_EXPORT __declspec(dllexport)
    #define CUSTOM_MESSAGES_IMPORT __declspec(dllimport)
  #endif
  #ifdef CUSTOM_MESSAGES_BUILDING_LIBRARY
    #define CUSTOM_MESSAGES_PUBLIC CUSTOM_MESSAGES_EXPORT
  #else
    #define CUSTOM_MESSAGES_PUBLIC CUSTOM_MESSAGES_IMPORT
  #endif
  #define CUSTOM_MESSAGES_PUBLIC_TYPE CUSTOM_MESSAGES_PUBLIC
  #define CUSTOM_MESSAGES_LOCAL
#else
  #define CUSTOM_MESSAGES_EXPORT __attribute__ ((visibility("default")))
  #define CUSTOM_MESSAGES_IMPORT
  #if __GNUC__ >= 4
    #define CUSTOM_MESSAGES_PUBLIC __attribute__ ((visibility("default")))
    #define CUSTOM_MESSAGES_LOCAL  __attribute__ ((visibility("hidden")))
  #else
    #define CUSTOM_MESSAGES_PUBLIC
    #define CUSTOM_MESSAGES_LOCAL
  #endif
  #define CUSTOM_MESSAGES_PUBLIC_TYPE
#endif
#endif  // CUSTOM_MESSAGES__VISIBILITY_CONTROL_H_
// Generated 03-Jun-2026 11:02:35
 