//
// Academic License - for use in teaching, academic research, and meeting
// course requirements at degree granting institutions only.  Not for
// government, commercial, or other organizational use.
//
// File: canControl.h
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
#ifndef canControl_h_
#define canControl_h_
#include "rtwtypes.h"
#include "rtw_continuous.h"
#include "rtw_solver.h"
#include "slros2_initialize.h"
#include "canControl_types.h"

extern "C"
{

#include "rtGetNaN.h"

}

extern "C"
{

#include "rt_nonfinite.h"

}

#include <stddef.h>

// Block signals (default storage)
struct B_canControl_T {
  real_T x_base[3];                    // '<Root>/MATLAB Function13'
  real_T d_vib[3];                     // '<Root>/MATLAB Function12'
  real_T d_road[3];                    // '<Root>/MATLAB Function11'
  char_T b_zeroDelimTopic[21];
  char_T b_zeroDelimTopic_m[21];
  char_T b_zeroDelimTopic_c[21];
  real_T Clock6;                       // '<Root>/Clock6'
  real_T p_true_idx_0;
  real_T p_true_idx_1;
  real_T p_true_idx_2;
  real_T p_cmd_idx_1;
  real_T p_cmd_idx_2;
  real_T d_vib_tmp;
  real_T x;
  real_T c_u;
  SL_Bus_std_msgs_Float64 BusAssignment3;// '<Root>/Bus Assignment3'
  SL_Bus_std_msgs_Float64 BusAssignment5;// '<Root>/Bus Assignment5'
  SL_Bus_std_msgs_Float64 BusAssignment6;// '<Root>/Bus Assignment6'
  uint32_T u32[2];
  captured_var_canControl_T b_y1;
};

// Block states (default storage) for system '<Root>'
struct DW_canControl_T {
  ros_slros2_internal_block_Pub_T obj; // '<S12>/SinkBlock'
  ros_slros2_internal_block_Pub_T obj_d;// '<S11>/SinkBlock'
  ros_slros2_internal_block_Pub_T obj_l;// '<S10>/SinkBlock'
  uint32_T method;                     // '<Root>/MATLAB Function8'
  uint32_T state[2];                   // '<Root>/MATLAB Function8'
  uint32_T method_m;                   // '<Root>/MATLAB Function8'
  uint32_T state_c;                    // '<Root>/MATLAB Function8'
  uint32_T state_g[2];                 // '<Root>/MATLAB Function8'
  uint32_T state_f[625];               // '<Root>/MATLAB Function8'
};

// Real-time Model Data Structure
struct tag_RTM_canControl_T {
  const char_T *errorStatus;
  RTWSolverInfo solverInfo;

  //
  //  Timing:
  //  The following substructure contains information regarding
  //  the timing information for the model.

  struct {
    uint32_T clockTick0;
    time_T stepSize0;
    uint32_T clockTick1;
    SimTimeStep simTimeStep;
    time_T *t;
    time_T tArray[2];
  } Timing;

  time_T** getTPtrPtr();
  const char_T* getErrorStatus() const;
  void setErrorStatus(const char_T* const aErrorStatus);
  time_T* getTPtr() const;
  void setTPtr(time_T* aTPtr);
  const char_T** getErrorStatusPtr();
  boolean_T isMajorTimeStep() const;
  boolean_T isMinorTimeStep() const;
};

// Class declaration for model canControl
class canControl
{
  // public data and function members
 public:
  // Real-Time Model get method
  RT_MODEL_canControl_T * getRTM();

  // model initialize function
  void initialize();

  // model step function
  void step();

  // model terminate function
  void terminate();

  // Constructor
  canControl();

  // Destructor
  ~canControl();

  // private data and function members
 private:
  // Block signals
  B_canControl_T canControl_B;

  // Block states
  DW_canControl_T canControl_DW;

  // private member function(s) for subsystem '<Root>'
  real_T canControl_eml_rand_shr3cong(uint32_T state[2]);
  void canContro_genrand_uint32_vector(uint32_T mt[625], uint32_T u[2]);
  real_T canControl_genrandu_j(uint32_T mt[625]);
  void canControl_genrandu(uint32_T s, uint32_T *state, real_T *r);
  real_T canControl_randn(void);
  void canControl_delta_calcAngleYZ(captured_var_canControl_T *b_y1, real_T x0,
    real_T b_y0, real_T z0, real_T e, real_T f, real_T re, real_T rf, real_T
    *theta, boolean_T *ok);
  void canControl_Publisher_setupImpl(const ros_slros2_internal_block_Pub_T *obj);
  void canContro_Publisher_setupImpl_j(const ros_slros2_internal_block_Pub_T
    *obj);
  void canContr_Publisher_setupImpl_jq(const ros_slros2_internal_block_Pub_T
    *obj);

  // Real-Time Model
  RT_MODEL_canControl_T canControl_M;
};

extern volatile boolean_T stopRequested;
extern volatile boolean_T runModel;

//-
//  These blocks were eliminated from the model due to optimizations:
//
//  Block '<Root>/Scope' : Unused code path elimination
//  Block '<Root>/Scope1' : Unused code path elimination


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
//  '<Root>' : 'canControl'
//  '<S1>'   : 'canControl/Blank Message4'
//  '<S2>'   : 'canControl/Blank Message5'
//  '<S3>'   : 'canControl/Blank Message6'
//  '<S4>'   : 'canControl/Inverse Kinematics4'
//  '<S5>'   : 'canControl/MATLAB Function11'
//  '<S6>'   : 'canControl/MATLAB Function12'
//  '<S7>'   : 'canControl/MATLAB Function13'
//  '<S8>'   : 'canControl/MATLAB Function14'
//  '<S9>'   : 'canControl/MATLAB Function8'
//  '<S10>'  : 'canControl/Publish3'
//  '<S11>'  : 'canControl/Publish5'
//  '<S12>'  : 'canControl/Publish6'

#endif                                 // canControl_h_

//
// File trailer for generated code.
//
// [EOF]
//
