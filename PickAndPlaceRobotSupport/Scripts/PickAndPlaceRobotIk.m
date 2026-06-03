function [actuatorPos, newGuessVals, statusFlag] = PickAndPlaceRobotIk(eePos, guessVals)
% Uses a persistent KinematicsSolver object to compute the inverse
% kinematics of the delta robot.  Specifically, given the position of the
% end effector, computes the corresponding actuator positions.  Can
% optionally include an initial guess for the actuator positions.

% Copyright 2020-2021 The MathWorks, Inc.

persistent ks guessIds guessInds actuatorPosInds

if isempty(ks)
    % Note that this code is only run first time this function is called or
    % if this function is cleared from memory.
    
    % Create KinematicsSolver object for inverse kinematics.  
    mdl = 'PickAndPlaceRobot';
    ks = simscape.multibody.KinematicsSolver(mdl);
    
    % Add frame variables (end effector position, orientation, and linear
    % velocity with respect to camera)
    base = mdl + "/Delta Robot/Camera Frame";
    fol = mdl + "/Delta Robot/End Effector Frame";
    addFrameVariables(ks, 'endEffector','Translation',base, fol);
    addFrameVariables(ks, 'endEffector','Rotation',base, fol);
    
    % Define some useful ID arrays
    jointPosIds = ks.jointPositionVariables.ID;
    jointPosPaths = ks.jointPositionVariables.BlockPath;
    actuatorPosIds = jointPosIds(jointPosPaths.contains("Actuator"));
    eePosIds = ks.frameVariables.ID(ks.frameVariables.ID.contains("Translation"));
    
    % Add target variables (end effector position)
    targetIds = eePosIds;
    ks.addTargetVariables(targetIds);
    
    % Add initial guess variables (actuator positions)
    guessIds = actuatorPosIds;
    ks.addInitialGuessVariables(guessIds);
    
    % Add output variables (actuator positions)
    outputIds = actuatorPosIds;
    ks.addOutputVariables(outputIds);
    
    % Indices to get things out of output vector
    guessInds = ks.outputVariables.ID.contains(ks.initialGuessVariables.ID);
    actuatorPosInds = ks.outputVariables.ID.contains(actuatorPosIds);
end

if nargin == 1
    guessVals = zeros(numel(guessIds), 1);
end
targetVals = eePos;
[outputVals, statusFlag] = solve(ks, targetVals, guessVals);
newGuessVals = outputVals(guessInds);
actuatorPos = outputVals(actuatorPosInds);