% File: delta_calcForward.m
function [status, x0, y0, z0] = delta_calcForward(theta1, theta2, theta3, e, f, re, rf, tan30, tan60, sin30, dtr)
%DELTA_CALCFORWARD Exact Forward Kinematics (degrees -> mm)

theta1 = theta1 * dtr;
theta2 = theta2 * dtr;
theta3 = theta3 * dtr;

t = (f - e) * tan30 / 2;

y1 = -(t + rf * cos(theta1));
z1 = -rf * sin(theta1);

y2 = (t + rf * cos(theta2)) * sin30;
x2 = y2 * tan60;
z2 = -rf * sin(theta2);

y3 = (t + rf * cos(theta3)) * sin30;
x3 = -y3 * tan60;
z3 = -rf * sin(theta3);

dnm = (y2 - y1) * x3 - (y3 - y1) * x2;

w1 = y1^2 + z1^2;
w2 = x2^2 + y2^2 + z2^2;
w3 = x3^2 + y3^2 + z3^2;

a1 = (z2 - z1) * (y3 - y1) - (z3 - z1) * (y2 - y1);
b1 = -((w2 - w1) * (y3 - y1) - (w3 - w1) * (y2 - y1)) / 2.0;

a2 = -(z2 - z1) * x3 + (z3 - z1) * x2;
b2 = ((w2 - w1) * x3 - (w3 - w1) * x2) / 2.0;

a = a1^2 + a2^2 + dnm^2;
b = 2 * (a1 * b1 + a2 * (b2 - y1 * dnm) - z1 * dnm^2);
c = (b2 - y1 * dnm)^2 + b1^2 + dnm^2 * (z1^2 - re^2);

disc = b^2 - 4.0 * a * c;
if disc < 0
    status = -1;
    x0 = NaN; y0 = NaN; z0 = NaN;
    return;
end

z0 = -0.5 * (b + sqrt(disc)) / a;
x0 = (a1 * z0 + b1) / dnm;
y0 = (a2 * z0 + b2) / dnm;

status = 0;
end