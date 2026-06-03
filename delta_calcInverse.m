% File: delta_calcInverse.m
function [status, theta1, theta2, theta3] = delta_calcInverse(x0, y0, z0, tan30, tan60, sin30, cos120, dtr)
%DELTA_CALCINVERSE Exact Inverse Kinematics (mm -> degrees)

sin120 = sqrt(3) / 2.0;

[status, theta1] = delta_calcAngleYZ(x0, y0, z0, tan30, tan60, sin30, dtr);
if status ~= 0
    theta2 = NaN; theta3 = NaN;
    return;
end

[status, theta2] = delta_calcAngleYZ( ...
    x0 * cos120 + y0 * sin120, ...
    y0 * cos120 - x0 * sin120, ...
    z0, tan30, tan60, sin30, dtr);

if status ~= 0
    theta3 = NaN;
    return;
end

[status, theta3] = delta_calcAngleYZ( ...
    x0 * cos120 - y0 * sin120, ...
    y0 * cos120 + x0 * sin120, ...
    z0, tan30, tan60, sin30, dtr);
end