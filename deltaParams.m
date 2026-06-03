function p = deltaParams()
%DELTAParams Geometry + constants for delta robot kinematics.

% Robot Geometry (mm)
p.e  = 35;   % end effector triangle side
p.f  = 157;  % base triangle side
p.re = 400;  % lower arm length
p.rf = 200;  % upper arm length

% Unit conversion
p.mm_to_m = 1e-3;  % 1 mm = 1e-3 m (change to 1 if your Simulink uses mm)

end
