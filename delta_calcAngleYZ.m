% File: delta_calcAngleYZ.m
function [status, theta] = delta_calcAngleYZ(x0, y0, z0, tan30, tan60, sin30, dtr)
%DELTA_CALCANGLEYZ Helper for IK in YZ plane (self-contained with hard-coded geometry)

% Hard-coded geometry (mm) - consistent with your robot
e  = 35;    % end effector side
f  = 157;   % base side
re = 400;   % lower arm
rf = 200;   % upper arm

% Exact offsets using passed tan30
y1 = -tan30 * f / 2;
y0 = y0 - tan30 * e / 2;

% Circle intersection geometry
a = (x0^2 + y0^2 + z0^2 + rf^2 - re^2 - y1^2) / (2 * z0);
b = (y1 - y0) / z0;

% Discriminant
d = -(a + b * y1)^2 + rf * (b^2 * rf + rf);

if d < 0
    status = -1;
    theta  = NaN;
    return;
end

% Choose outer intersection point
yj = (y1 - a * b - sqrt(d)) / (b^2 + 1);
zj = a + b * yj;

theta = 180.0 * atan(-zj / (y1 - yj)) / pi + (yj > y1) * 180.0;
status = 0;
end