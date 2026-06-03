clc
clearvars
close all

%% ===================== Robot values =====================
Sb = 0.500;   % base equilateral triangle side
Sp = 0.100;   % platform equilateral triangle side
L  = 0.200;   % upper legs length
l  = 0.400;   % lower legs length (not used for drawing here, but keep)

Wb = 0.1570;  % planar distance from {0} to near base side
Ub = 0.30;    % planar distance from {0} to a base vertex (YOU set this)

Wp = 0.035;   % planar distance from {P} to near platform side
Up = 0.05;    % planar distance from {P} to a platform vertex

P  = [0.03; -0.02; -0.55]; % End-effector center position

t1 = 0.264188; % Angle upper arm 1  (rad)
t2 = 0.220808; % Angle upper arm 2  (rad)
t3 = 0.220808; % Angle upper arm 3  (rad)

%% ===================== Base joint points (revolute axes) =====================
% Use column vectors consistently
B1 = [0;        -Wb;      0];
B2 = [ (sqrt(3)/2)*Wb;  0.5*Wb;   0];
B3 = [-(sqrt(3)/2)*Wb;  0.5*Wb;   0];

%% ===================== Base triangle vertices (for drawing) =====================
% NOTE: Your Sb, Wb, Ub must be consistent geometry.
% I keep your original choices, but in a real delta robot, these are related.

b1 = [ Sb/2; -Wb; 0];
b2 = [ 0;     Ub; 0];
b3 = [-Sb/2; -Wb; 0];

%% ===================== Knee points of the delta robot =====================
A1 = [0;
      -Wb - L*cos(t1);
      -L*sin(t1)];

A2 = [ (sqrt(3)/2) * (Wb + L*cos(t2));
        0.5        * (Wb + L*cos(t2));
       -L*sin(t2)];

A3 = [-(sqrt(3)/2) * (Wb + L*cos(t3));
        0.5        * (Wb + L*cos(t3));
       -L*sin(t3)];

%% ===================== Platform attachment points in platform frame =====================
P1 = [0;     -Up; 0];
P2 = [ Sp/2;  Wp; 0];
P3 = [-Sp/2;  Wp; 0];

%% Platform attachment points in base frame
Pf1 = P + P1;
Pf2 = P + P2;
Pf3 = P + P3;

%% ===================== Plot setup =====================
figure('Color','w');
hold on
grid on
axis equal
view(45, 25)

title('Delta Robot Position');
xlabel('X'); ylabel('Y'); zlabel('Z');

%% Helper for line plotting (more stable than linspace defaults)
nPts = 40;
line3 = @(p,q,style) plot3(linspace(p(1),q(1),nPts), ...
                           linspace(p(2),q(2),nPts), ...
                           linspace(p(3),q(3),nPts), style, 'LineWidth', 2);

%% ===================== Draw base triangle =====================
line3(b1,b2,'k-');
line3(b2,b3,'k-');
line3(b3,b1,'k-');

%% ===================== Draw upper arms =====================
line3(B1,A1,'r-');
line3(B2,A2,'g-');
line3(B3,A3,'b-');

%% ===================== Draw lower arms =====================
line3(A1,Pf1,'k-');
line3(A2,Pf2,'k-');
line3(A3,Pf3,'k-');

%% ===================== Draw end-effector triangle =====================
line3(Pf1,Pf2,'k-');
line3(Pf2,Pf3,'k-');
line3(Pf3,Pf1,'k-');

%% ===================== Draw key points =====================
plot3(P(1),P(2),P(3),'r*','MarkerSize',10);

plot3(B1(1),B1(2),B1(3),'ko','MarkerSize',6,'MarkerFaceColor','k');
plot3(B2(1),B2(2),B2(3),'ko','MarkerSize',6,'MarkerFaceColor','k');
plot3(B3(1),B3(2),B3(3),'ko','MarkerSize',6,'MarkerFaceColor','k');

plot3(A1(1),A1(2),A1(3),'mo','MarkerSize',6,'MarkerFaceColor','m');
plot3(A2(1),A2(2),A2(3),'mo','MarkerSize',6,'MarkerFaceColor','m');
plot3(A3(1),A3(2),A3(3),'mo','MarkerSize',6,'MarkerFaceColor','m');

plot3(Pf1(1),Pf1(2),Pf1(3),'co','MarkerSize',6,'MarkerFaceColor','c');
plot3(Pf2(1),Pf2(2),Pf2(3),'co','MarkerSize',6,'MarkerFaceColor','c');
plot3(Pf3(1),Pf3(2),Pf3(3),'co','MarkerSize',6,'MarkerFaceColor','c');

%% Optional: show coordinate axes
quiver3(0,0,0, 0.1,0,0, 'k', 'LineWidth', 1.5);
quiver3(0,0,0, 0,0.1,0, 'k', 'LineWidth', 1.5);
quiver3(0,0,0, 0,0,0.1, 'k', 'LineWidth', 1.5);
text(0.1,0,0,'X'); text(0,0.1,0,'Y'); text(0,0,0.1,'Z');

