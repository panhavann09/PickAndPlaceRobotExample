clc
clearvars
close all

%% ===================== Delta Robot Parameters =====================
L  = 0.200; % upper legs
l  = 0.400; % lower legs
Wb = 0.157; % planar distance from {0} to near base side
Wp = 0.035; % planar distance from {P} to near platform side
Up = 0.050; % planar distance from {P} to a platform vertex
Sp = 0.100; % platform equilateral triangle side

%% ===================== Trajectory Settings =====================
% Center of trajectory (KEEP SMALL, near 0)
hx = 0.0;
ky = 0.0;

% Time
t0 = 0;
tf = 4;
dt = 0.05;

% Frequencies
w1 = 2;
w2 = 4;

% Trajectory amplitudes (SAFE default)
Axy0 = 0.08;   % base XY amplitude
Az   = 0.04;   % Z amplitude
z0   = -0.52;  % Z offset (depth)

t = t0:dt:tf;
N = length(t);

%% ===================== Pre-allocate =====================
xd  = nan(1,N); yd  = nan(1,N); zd  = nan(1,N);
px1 = nan(1,N); py1 = nan(1,N); pz1 = nan(1,N);
theta1 = nan(1,N); theta2 = nan(1,N); theta3 = nan(1,N);
reachable = false(1,N);

%% ===================== Constant geometry helpers for IPK =====================
a_g = Wb - Up;
b_g = (Sp/2.0) - ((sqrt(3.0)/2.0) * Wb);
c_g = Wp - (Wb/2.0);

%% ===================== Main Loop =====================
for s = 1:N
    ti = t(s);

    %% ----- Desired trajectory (workspace-friendly scaling) -----
    % Z first
    zd(s) = Az*sin(w2*ti) + z0;

    % Shrink XY radius when going deeper (Delta workspace shrinks with z)
    % z_ref chosen near z0; tweak if needed
    z_ref = z0;
    scale = 1.0 + 2.0*(zd(s) - z_ref);   % if z becomes more negative => scale decreases
    scale = min(max(scale, 0.35), 1.0);  % clamp to [0.35 .. 1.0]

    Axy = Axy0 * scale;

    xd(s) = Axy*sin(w1*ti) + hx;
    yd(s) = Axy*cos(w1*ti) + ky;

    d1 = xd(s);
    d2 = yd(s);
    d3 = zd(s);

    %% ---------- IPK (Inverse Position Kinematics) ----------
    E1 = (2.0 * L) * (d2 + a_g);
    F1 = (2.0 * d3) * L;
    G1 = d1^2 + d2^2 + d3^2 + a_g^2 + L^2 + (2.0*d2*a_g) - l^2;

    E2 = -L * ((sqrt(3.0) * (d1 + b_g)) + d2 + c_g);
    F2 = (2.0 * d3) * L;
    G2 = d1^2 + d2^2 + d3^2 + b_g^2 + c_g^2 + L^2 + (2.0*((d1*b_g) + (d2*c_g))) - l^2;

    E3 =  L * ((sqrt(3.0) * (d1 - b_g)) - d2 - c_g);
    F3 = (2.0 * d3) * L;
    G3 = d1^2 + d2^2 + d3^2 + b_g^2 + c_g^2 + L^2 + (2.0*((-d1*b_g) + (d2*c_g))) - l^2;

    D1 = F1^2 - G1^2 + E1^2;
    D2 = F2^2 - G2^2 + E2^2;
    D3 = F3^2 - G3^2 + E3^2;

    % If outside workspace -> skip (do NOT crash)
    if (D1 < 0) || (D2 < 0) || (D3 < 0)
        reachable(s) = false;
        continue
    end

    denom1 = (G1 - E1);
    denom2 = (G2 - E2);
    denom3 = (G3 - E3);

    if abs(denom1) < 1e-12 || abs(denom2) < 1e-12 || abs(denom3) < 1e-12
        reachable(s) = false;
        continue
    end

    t1 = (-F1 - sqrt(D1)) / denom1;
    t2 = (-F2 - sqrt(D2)) / denom2;
    t3 = (-F3 - sqrt(D3)) / denom3;

    theta1(s) = 2*atan(t1);
    theta2(s) = 2*atan(t2);
    theta3(s) = 2*atan(t3);

    th1 = theta1(s);
    th2 = theta2(s);
    th3 = theta3(s);

    %% ---------- FPK (Robust 3-sphere intersection) ----------
    % Sphere centers = endpoints of upper arms
    c1 = [0;
          -Wb - (L*cos(th1)) + Up;
          -L*sin(th1)];
    r1 = l;

    c2 = [((sqrt(3)/2) * (Wb + (L*cos(th2)))) - (Sp/2);
          0.5*(Wb + (L*cos(th2))) - Wp;
          -L*sin(th2)];
    r2 = l;

    c3 = [((-sqrt(3)/2) * (Wb + (L*cos(th3)))) + (Sp/2);
          0.5*(Wb + (L*cos(th3))) - Wp;
          -L*sin(th3)];
    r3 = l;

    [pA, pB, ok] = intersect3Spheres(c1, r1, c2, r2, c3, r3);
    if ~ok
        reachable(s) = false;
        continue
    end

    % Choose physical solution (usually more negative Z in your setup)
    if pA(3) <= pB(3)
        p = pA;
    else
        p = pB;
    end

    px1(s) = p(1);
    py1(s) = p(2);
    pz1(s) = p(3);

    reachable(s) = true;
end

%% ===================== Results / Diagnostics =====================
fprintf('Reachable points: %d / %d (%.1f%%)\n', sum(reachable), N, 100*sum(reachable)/N);

% Position error (only where reachable)
ex = px1 - xd;
ey = py1 - yd;
ez = pz1 - zd;
err = sqrt(ex.^2 + ey.^2 + ez.^2);

%% ===================== Plots =====================
figure(1)
plot(t, px1, '+r', 'LineWidth', 2); grid on; hold on
plot(t, xd,  'b',  'LineWidth', 1);
title('X obtained vs X desired'); legend('X-ob','X-des');
xlabel('t (s)'); ylabel('X (m)');

figure(2)
plot(t, py1, '+r', 'LineWidth', 2); grid on; hold on
plot(t, yd,  'b',  'LineWidth', 1);
title('Y obtained vs Y desired'); legend('Y-ob','Y-des');
xlabel('t (s)'); ylabel('Y (m)');

figure(3)
plot(t, pz1, '+r', 'LineWidth', 2); grid on; hold on
plot(t, zd,  'b',  'LineWidth', 1);
title('Z obtained vs Z desired'); legend('Z-ob','Z-des');
xlabel('t (s)'); ylabel('Z (m)');

figure(4)
plot3(px1, py1, pz1, '+r', 'LineWidth', 2); grid on; hold on
plot3(xd,  yd,  zd,  'b',  'LineWidth', 1);
title('DESIRED POSITION VS REAL POSITION');
legend('Real (FPK)','Desired');
xlabel('X (m)'); ylabel('Y (m)'); zlabel('Z (m)');

figure(5)
plot(t, err, 'k', 'LineWidth', 1.5); grid on
title('End-effector position error norm');
xlabel('t (s)'); ylabel('||p - d|| (m)');

%% ===================== Local Function =====================
function [pA, pB, ok] = intersect3Spheres(c1, r1, c2, r2, c3, r3)
% Robust intersection of 3 spheres:
% Subtract equations -> A*p = b (2x3), solution is a line p = p0 + t*v
% Intersect that line with sphere 1 -> quadratic -> up to 2 points.

    ok = false;
    pA = [NaN;NaN;NaN];
    pB = [NaN;NaN;NaN];

    A = [2*(c1 - c2)'; 2*(c1 - c3)'];
    b = [r2^2 - r1^2 + (c1.'*c1) - (c2.'*c2);
         r3^2 - r1^2 + (c1.'*c1) - (c3.'*c3)];

    if rank(A) < 2
        return;
    end

    % Particular solution (least-squares)
    p0 = A\b;

    % Direction of the solution line
    v = null(A);
    if isempty(v) || size(v,2) ~= 1
        return;
    end
    v = v(:,1);

    % Line-sphere intersection with sphere 1
    w = p0 - c1;
    aa = dot(v,v);
    bb = 2*dot(v,w);
    cc = dot(w,w) - r1^2;

    D = bb^2 - 4*aa*cc;
    if D < 0
        return;
    end

    t1 = (-bb + sqrt(D)) / (2*aa);
    t2 = (-bb - sqrt(D)) / (2*aa);

    pA = p0 + t1*v;
    pB = p0 + t2*v;
    ok = true;
end
