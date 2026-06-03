function [eePos, eeVel, statusFlag] = PickAndPlaceRobotFk(actuatorPos, actuatorVel)
% Uses a persistent KinematicsSolver object to compute the forward
% kinematics (position and velocity) of the delta robot.  Specifically,
% given the three actuator positions and velocities, computes the
% corresponding end effector position and linear velocity.

% Copyright 2020-2021 The MathWorks, Inc.

persistent ks eePosInds eeVelInds

if isempty(ks)
    % Note that this code is only run first time this function is called or
    % if this function is cleared from memory.
    
    % Create KinematicsSolver object for forward kinematics. 
    mdl = 'PickAndPlaceRobot';
    ks = simscape.multibody.KinematicsSolver(mdl);
    
    % Add frame variables (end effector position position, orientation, and
    % linear velocity with respect to camera)
    base = mdl + "/Delta Robot/Camera Frame";
    fol = mdl + "/Delta Robot/End Effector Frame";
    addFrameVariables(ks, 'endEffector','Translation', base, fol);
    addFrameVariables(ks, 'endEffector','Rotation', base, fol);
    addFrameVariables(ks, 'endEffector','LinearVelocity', base, fol);
    
    % Define some useful ID arrays
    jointPosIds = ks.jointPositionVariables.ID;
    jointVelIds = ks.jointVelocityVariables.ID;
    jointPosPaths = ks.jointPositionVariables.BlockPath;
    jointVelPaths = ks.jointVelocityVariables.BlockPath;
    actuatorPosIds = jointPosIds(jointPosPaths.contains("Actuator"));
    actuatorVelIds = jointVelIds(jointVelPaths.contains("Actuator"));
    eePosIds = ks.frameVariables.ID(ks.frameVariables.ID.contains("Translation"));
    eeVelIds = ks.frameVariables.ID(ks.frameVariables.ID.contains("LinearVelocity"));
    
    % Add target variables (actuator positions and velocities)
    targetIds = [actuatorPosIds; actuatorVelIds];
    ks.addTargetVariables(targetIds);
    
    % Add output variables (end effector position and velocity)
    outputIds = [eePosIds; eeVelIds];
    ks.addOutputVariables(outputIds);
    
    % Indices to get things out of output vector
    eePosInds = ks.outputVariables.ID.contains(eePosIds);
    eeVelInds = ks.outputVariables.ID.contains(eeVelIds);
end

targetVals = [actuatorPos; actuatorVel];
[outputVals, statusFlag] = solve(ks, targetVals);
eePos = outputVals(eePosInds);
eeVel = outputVals(eeVelInds);
