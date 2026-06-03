//
// Academic License - for use in teaching, academic research, and meeting
// course requirements at degree granting institutions only.  Not for
// government, commercial, or other organizational use.
//
// File: delta_sim_ros2.h
//
// Code generated for Simulink model 'delta_sim_ros2'.
//
// Model version                  : 1.58
// Simulink Coder version         : 25.2 (R2025b) 28-Jul-2025
// C/C++ source code generated on : Mon Jun  1 13:43:26 2026
//
// Target selection: ert.tlc
// Embedded hardware selection: AMD->x86-64 (Windows64)
// Code generation objectives: Unspecified
// Validation result: Not run
//
#ifndef delta_sim_ros2_h_
#define delta_sim_ros2_h_
#include "rtwtypes.h"
#include "rtw_extmode.h"
#include "sysran_types.h"
#include "slros2_initialize.h"
#include "delta_sim_ros2_types.h"
#include <stddef.h>

// Macros for accessing real-time model data structure
#ifndef rtmGetFinalTime
#define rtmGetFinalTime(rtm)           ((rtm)->Timing.tFinal)
#endif

#ifndef rtmGetRTWExtModeInfo
#define rtmGetRTWExtModeInfo(rtm)      ((rtm)->extModeInfo)
#endif

#ifndef rtmGetErrorStatus
#define rtmGetErrorStatus(rtm)         ((rtm)->errorStatus)
#endif

#ifndef rtmSetErrorStatus
#define rtmSetErrorStatus(rtm, val)    ((rtm)->errorStatus = (val))
#endif

#ifndef rtmGetStopRequested
#define rtmGetStopRequested(rtm)       ((rtm)->Timing.stopRequestedFlag)
#endif

#ifndef rtmSetStopRequested
#define rtmSetStopRequested(rtm, val)  ((rtm)->Timing.stopRequestedFlag = (val))
#endif

#ifndef rtmGetStopRequestedPtr
#define rtmGetStopRequestedPtr(rtm)    (&((rtm)->Timing.stopRequestedFlag))
#endif

#ifndef rtmGetT
#define rtmGetT(rtm)                   ((rtm)->Timing.taskTime0)
#endif

#ifndef rtmGetTFinal
#define rtmGetTFinal(rtm)              ((rtm)->Timing.tFinal)
#endif

#ifndef rtmGetTPtr
#define rtmGetTPtr(rtm)                (&(rtm)->Timing.taskTime0)
#endif

// Block signals (default storage)
struct B_delta_sim_ros2_T {
  SL_Bus_geometry_msgs_PointStamped In1;// '<S2>/In1'
  SL_Bus_geometry_msgs_PointStamped rtb_SourceBlock_o2_m;
  char_T b_zeroDelimTopic[18];
  real_T x;    // '<Root>/SigConversion_InsertedFor_Bus Selector1_at_outport_0'
  real_T y;    // '<Root>/SigConversion_InsertedFor_Bus Selector1_at_outport_1'
  real_T z;    // '<Root>/SigConversion_InsertedFor_Bus Selector1_at_outport_2'
};

// Block states (default storage) for system '<Root>'
struct DW_delta_sim_ros2_T {
  ros_slros2_internal_block_Sub_T obj; // '<S1>/SourceBlock'
  int8_T EnabledSubsystem_SubsysRanBC; // '<S1>/Enabled Subsystem'
};

// Real-time Model Data Structure
struct tag_RTM_delta_sim_ros2_T {
  const char_T *errorStatus;
  RTWExtModeInfo *extModeInfo;

  //
  //  Sizes:
  //  The following substructure contains sizes information
  //  for many of the model attributes such as inputs, outputs,
  //  dwork, sample times, etc.

  struct {
    uint32_T checksums[4];
  } Sizes;

  //
  //  SpecialInfo:
  //  The following substructure contains special information
  //  related to other components that are dependent on RTW.

  struct {
    const void *mappingInfo;
  } SpecialInfo;

  //
  //  Timing:
  //  The following substructure contains information regarding
  //  the timing information for the model.

  struct {
    time_T taskTime0;
    uint32_T clockTick0;
    time_T stepSize0;
    time_T tFinal;
    boolean_T stopRequestedFlag;
  } Timing;
};

// Block signals (default storage)
#ifdef __cplusplus

extern "C"
{

#endif

  extern struct B_delta_sim_ros2_T delta_sim_ros2_B;

#ifdef __cplusplus

}

#endif

// Block states (default storage)
extern struct DW_delta_sim_ros2_T delta_sim_ros2_DW;

#ifdef __cplusplus

extern "C"
{

#endif

  // Model entry point functions
  extern void delta_sim_ros2_initialize(void);
  extern void delta_sim_ros2_step(void);
  extern void delta_sim_ros2_terminate(void);

#ifdef __cplusplus

}

#endif

// Real-time Model object
#ifdef __cplusplus

extern "C"
{

#endif

  extern RT_MODEL_delta_sim_ros2_T *const delta_sim_ros2_M;

#ifdef __cplusplus

}

#endif

extern volatile boolean_T stopRequested;
extern volatile boolean_T runModel;

//-
//  The generated code includes comments that allow you to trace directly
//  back to the appropriate location in the model.  The basic format
//  is <system>/block_name, where system is the system number (uniquely
//  assigned by Simulink) and block_name is the name of the block.
//
//  Use the MATLAB hilite_system command to trace the generated code back
//  to the model.  For example,
//
//  hilite_system('<S3>')    - opens system 3
//  hilite_system('<S3>/Kp') - opens and selects block Kp which resides in S3
//
//  Here is the system hierarchy for this model
//
//  '<Root>' : 'delta_sim_ros2'
//  '<S1>'   : 'delta_sim_ros2/Subscribe1'
//  '<S2>'   : 'delta_sim_ros2/Subscribe1/Enabled Subsystem'

#endif                                 // delta_sim_ros2_h_

//
// File trailer for generated code.
//
// [EOF]
//
