//
// Academic License - for use in teaching, academic research, and meeting
// course requirements at degree granting institutions only.  Not for
// government, commercial, or other organizational use.
//
// File: canControl_types.h
//
// Code generated for Simulink model 'canControl'.
//
// Model version                  : 1.98
// Simulink Coder version         : 25.2 (R2025b) 28-Jul-2025
// C/C++ source code generated on : Thu Mar 12 11:20:49 2026
//
// Target selection: ert.tlc
// Embedded hardware selection: Intel->x86-64 (Windows64)
// Code generation objectives: Unspecified
// Validation result: Not run
//
#ifndef canControl_types_h_
#define canControl_types_h_
#include "rtwtypes.h"
#ifndef DEFINED_TYPEDEF_FOR_SL_Bus_std_msgs_Float64_
#define DEFINED_TYPEDEF_FOR_SL_Bus_std_msgs_Float64_

// MsgType=std_msgs/Float64
struct SL_Bus_std_msgs_Float64
{
  real_T data;
};

#endif

// Custom Type definition for MATLAB Function: '<Root>/Inverse Kinematics4'
#ifndef struct_captured_var_canControl_T
#define struct_captured_var_canControl_T

struct captured_var_canControl_T
{
  real_T contents;
};

#endif                                 // struct_captured_var_canControl_T

#ifndef struct_sJ4ih70VmKcvCeguWN0mNVF
#define struct_sJ4ih70VmKcvCeguWN0mNVF

struct sJ4ih70VmKcvCeguWN0mNVF
{
  real_T sec;
  real_T nsec;
};

#endif                                 // struct_sJ4ih70VmKcvCeguWN0mNVF

#ifndef struct_ros_slros2_internal_block_Pub_T
#define struct_ros_slros2_internal_block_Pub_T

struct ros_slros2_internal_block_Pub_T
{
  boolean_T matlabCodegenIsDeleted;
  int32_T isInitialized;
  boolean_T isSetupComplete;
  boolean_T QOSAvoidROSNamespaceConventions;
};

#endif                                // struct_ros_slros2_internal_block_Pub_T

// Forward declaration for rtModel
typedef struct tag_RTM_canControl_T RT_MODEL_canControl_T;

#endif                                 // canControl_types_h_

//
// File trailer for generated code.
//
// [EOF]
//
