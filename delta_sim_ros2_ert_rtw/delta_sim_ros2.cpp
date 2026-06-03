//
// Academic License - for use in teaching, academic research, and meeting
// course requirements at degree granting institutions only.  Not for
// government, commercial, or other organizational use.
//
// File: delta_sim_ros2.cpp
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
#include "delta_sim_ros2.h"
#include "delta_sim_ros2_types.h"
#include "rtwtypes.h"
#include "rmw/qos_profiles.h"
#include <stddef.h>
#include "delta_sim_ros2_private.h"

// Block signals (default storage)
B_delta_sim_ros2_T delta_sim_ros2_B;

// Block states (default storage)
DW_delta_sim_ros2_T delta_sim_ros2_DW;

// Real-time model
RT_MODEL_delta_sim_ros2_T delta_sim_ros2_M_ = RT_MODEL_delta_sim_ros2_T();
RT_MODEL_delta_sim_ros2_T *const delta_sim_ros2_M = &delta_sim_ros2_M_;

// Forward declaration for local functions
static void delta_sim__Subscriber_setupImpl(const
  ros_slros2_internal_block_Sub_T *obj);
static void delta_sim__Subscriber_setupImpl(const
  ros_slros2_internal_block_Sub_T *obj)
{
  rmw_qos_profile_t qos_profile;
  sJ4ih70VmKcvCeguWN0mNVF deadline;
  sJ4ih70VmKcvCeguWN0mNVF lifespan;
  sJ4ih70VmKcvCeguWN0mNVF liveliness_lease_duration;
  static const char_T b_zeroDelimTopic[18] = "/delta/target_xyz";
  qos_profile = rmw_qos_profile_default;

  // Start for MATLABSystem: '<S1>/SourceBlock'
  deadline.sec = 0.0;
  deadline.nsec = 0.0;
  lifespan.sec = 0.0;
  lifespan.nsec = 0.0;
  liveliness_lease_duration.sec = 0.0;
  liveliness_lease_duration.nsec = 0.0;
  SET_QOS_VALUES(qos_profile, RMW_QOS_POLICY_HISTORY_KEEP_LAST, (size_t)10.0,
                 RMW_QOS_POLICY_DURABILITY_VOLATILE,
                 RMW_QOS_POLICY_RELIABILITY_RELIABLE, deadline, lifespan,
                 RMW_QOS_POLICY_LIVELINESS_AUTOMATIC, liveliness_lease_duration,
                 (bool)obj->QOSAvoidROSNamespaceConventions);
  for (int32_T i = 0; i < 18; i++) {
    // Start for MATLABSystem: '<S1>/SourceBlock'
    delta_sim_ros2_B.b_zeroDelimTopic[i] = b_zeroDelimTopic[i];
  }

  Sub_delta_sim_ros2_36.createSubscriber(&delta_sim_ros2_B.b_zeroDelimTopic[0],
    qos_profile);
}

// Model step function
void delta_sim_ros2_step(void)
{
  boolean_T b_varargout_1;

  // Reset subsysRan breadcrumbs
  srClearBC(delta_sim_ros2_DW.EnabledSubsystem_SubsysRanBC);

  // MATLABSystem: '<S1>/SourceBlock'
  b_varargout_1 = Sub_delta_sim_ros2_36.getLatestMessage
    (&delta_sim_ros2_B.rtb_SourceBlock_o2_m);

  // Outputs for Enabled SubSystem: '<S1>/Enabled Subsystem' incorporates:
  //   EnablePort: '<S2>/Enable'

  // Start for MATLABSystem: '<S1>/SourceBlock'
  if (b_varargout_1) {
    // SignalConversion generated from: '<S2>/In1'
    delta_sim_ros2_B.In1 = delta_sim_ros2_B.rtb_SourceBlock_o2_m;
    srUpdateBC(delta_sim_ros2_DW.EnabledSubsystem_SubsysRanBC);
  }

  // End of Start for MATLABSystem: '<S1>/SourceBlock'
  // End of Outputs for SubSystem: '<S1>/Enabled Subsystem'

  // SignalConversion generated from: '<Root>/Bus Selector1'
  delta_sim_ros2_B.x = delta_sim_ros2_B.In1.point.x;

  // SignalConversion generated from: '<Root>/Bus Selector1'
  delta_sim_ros2_B.y = delta_sim_ros2_B.In1.point.y;

  // SignalConversion generated from: '<Root>/Bus Selector1'
  delta_sim_ros2_B.z = delta_sim_ros2_B.In1.point.z;

  // Update absolute time for base rate
  // The "clockTick0" counts the number of times the code of this task has
  //  been executed. The absolute time is the multiplication of "clockTick0"
  //  and "Timing.stepSize0". Size of "clockTick0" ensures timer will not
  //  overflow during the application lifespan selected.

  delta_sim_ros2_M->Timing.taskTime0 =
    ((time_T)(++delta_sim_ros2_M->Timing.clockTick0)) *
    delta_sim_ros2_M->Timing.stepSize0;
}

// Model initialize function
void delta_sim_ros2_initialize(void)
{
  // Registration code
  rtmSetTFinal(delta_sim_ros2_M, -1);
  delta_sim_ros2_M->Timing.stepSize0 = 0.2;

  // External mode info
  delta_sim_ros2_M->Sizes.checksums[0] = (2011121688U);
  delta_sim_ros2_M->Sizes.checksums[1] = (3063331213U);
  delta_sim_ros2_M->Sizes.checksums[2] = (4053735973U);
  delta_sim_ros2_M->Sizes.checksums[3] = (693803088U);

  {
    static const sysRanDType rtAlwaysEnabled = SUBSYS_RAN_BC_ENABLE;
    static RTWExtModeInfo rt_ExtModeInfo;
    static const sysRanDType *systemRan[3];
    delta_sim_ros2_M->extModeInfo = (&rt_ExtModeInfo);
    rteiSetSubSystemActiveVectorAddresses(&rt_ExtModeInfo, systemRan);
    systemRan[0] = &rtAlwaysEnabled;
    systemRan[1] = (sysRanDType *)
      &delta_sim_ros2_DW.EnabledSubsystem_SubsysRanBC;
    systemRan[2] = &rtAlwaysEnabled;
    rteiSetModelMappingInfoPtr(delta_sim_ros2_M->extModeInfo,
      &delta_sim_ros2_M->SpecialInfo.mappingInfo);
    rteiSetChecksumsPtr(delta_sim_ros2_M->extModeInfo,
                        delta_sim_ros2_M->Sizes.checksums);
    rteiSetTPtr(delta_sim_ros2_M->extModeInfo, rtmGetTPtr(delta_sim_ros2_M));
  }

  // Start for MATLABSystem: '<S1>/SourceBlock'
  delta_sim_ros2_DW.obj.QOSAvoidROSNamespaceConventions = false;
  delta_sim_ros2_DW.obj.matlabCodegenIsDeleted = false;
  delta_sim_ros2_DW.obj.isSetupComplete = false;
  delta_sim_ros2_DW.obj.isInitialized = 1;
  delta_sim__Subscriber_setupImpl(&delta_sim_ros2_DW.obj);
  delta_sim_ros2_DW.obj.isSetupComplete = true;
}

// Model terminate function
void delta_sim_ros2_terminate(void)
{
  // Terminate for MATLABSystem: '<S1>/SourceBlock'
  if (!delta_sim_ros2_DW.obj.matlabCodegenIsDeleted) {
    delta_sim_ros2_DW.obj.matlabCodegenIsDeleted = true;
    if ((delta_sim_ros2_DW.obj.isInitialized == 1) &&
        delta_sim_ros2_DW.obj.isSetupComplete) {
      Sub_delta_sim_ros2_36.resetSubscriberPtr();//();
    }
  }

  // End of Terminate for MATLABSystem: '<S1>/SourceBlock'
}

//
// File trailer for generated code.
//
// [EOF]
//
