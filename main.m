% =====================================================================
%  Robstride 00 Motor Control via CANable 2.0 (SLCAN firmware)
%  Python UDP Bridge + MATLAB
%
%  BEFORE RUNNING:
%    1. Make sure can_bridge.py is running in VS Code terminal
%    2. CANable 2.0 plugged in with SLCAN firmware (COM3)
%    3. Motor powered on
%    4. MotorStudio must be CLOSED
% =====================================================================

clc;
clear;

% -----------------------------------------------
%  USER SETTINGS
% -----------------------------------------------
Kp          = 20.0;    % Position gain (same as hold test)
Kd          = 0.5;     % Damping gain  (same as hold test)
DURATION    = 5.0;     % Sine wave duration (seconds)
LOOP_HZ     = 50;      % Control loop frequency (Hz)
AMPLITUDE   = 1.0;     % Sine wave amplitude (radians)
FREQ_HZ     = 1.0;     % Sine wave frequency (Hz)

% -----------------------------------------------
%  CAN IDs — confirmed from MotorStudio sniff
% -----------------------------------------------
CAN_ID_ENABLE   = uint32(0x1807E80C);
CAN_ID_CTRL     = uint32(0x0BFFF80C);
CAN_ID_DISABLE  = uint32(0x1A07E80C);
CAN_ID_FEEDBACK = uint32(0x2007E80C);

% -----------------------------------------------
%  STEP 1 — Open UDP connection to Python bridge
% -----------------------------------------------
fprintf('Opening UDP connection to CAN bridge...\n');
[u_send, u_recv] = udpcan_open();
pause(0.2);
fprintf('UDP ready.\n');

% -----------------------------------------------
%  STEP 2 — Enable motor
% -----------------------------------------------
fprintf('Enabling motor...\n');
udpcan_transmit(u_send, CAN_ID_ENABLE, uint8(zeros(1,8)));
pause(0.5);
fprintf('Motor enabled.\n');

% -----------------------------------------------
%  STEP 3 — Sine wave control loop
% -----------------------------------------------
fprintf('Starting sine wave: %.1f rad amplitude, %.1f Hz, %.1f seconds...\n', ...
        AMPLITUDE, FREQ_HZ, DURATION);

DT      = 1 / LOOP_HZ;
t_start = tic;

while toc(t_start) < DURATION
    t = toc(t_start);

    % Desired trajectory
    p_target = AMPLITUDE * sin(2 * pi * FREQ_HZ * t);

    % Send MIT command
    data = pack_mit_command(p_target, 0.0, Kp, Kd, 0.0);
    udpcan_transmit(u_send, CAN_ID_CTRL, data);

    % Read feedback
    [~, fb] = udpcan_receive(u_recv);
    if ~isempty(fb)
        [p_meas, v_meas, tau_meas] = unpack_feedback(fb);
        fprintf('t=%5.2f | p_des=%6.3f | p_meas=%6.3f | v=%6.3f | tau=%5.3f\n', ...
                 t, p_target, p_meas, v_meas, tau_meas);
    end

    pause(DT);
end

% -----------------------------------------------
%  STEP 4 — Safe shutdown
% -----------------------------------------------
fprintf('Disabling motor...\n');
udpcan_transmit(u_send, CAN_ID_DISABLE, uint8(zeros(1,8)));
pause(0.2);
clear u_send u_recv;
fprintf('Done. Motor disabled.\n');


% =====================================================================
%  FUNCTIONS — do not edit below
% =====================================================================

function [u_send, u_recv] = udpcan_open()
    u_send = udpport("IPV4");
    u_recv = udpport("IPV4", "LocalPort", 5006);
    u_recv.Timeout = 0.05;
end

function udpcan_transmit(u_send, can_id, data)
    id_bytes = typecast(uint32(swapbytes(uint32(can_id))), 'uint8');
    payload  = [id_bytes, uint8(data)];
    write(u_send, payload, "uint8", "127.0.0.1", 5005);
end

function [can_id, data] = udpcan_receive(u_recv)
    can_id = [];
    data   = [];
    try
        if u_recv.NumBytesAvailable >= 12
            raw    = read(u_recv, 12, "uint8");
            can_id = swapbytes(typecast(raw(1:4), 'uint32'));
            data   = raw(5:12);
        end
    catch
    end
end

function uint_val = float_to_uint(x, x_min, x_max, bits)
    x        = max(x_min, min(x_max, x));
    uint_val = uint32((x - x_min) * ((2^bits - 1) / (x_max - x_min)));
    uint_val = min(uint_val, uint32(2^bits - 1));
end

function data = pack_mit_command(p_des, v_des, kp, kd, t_ff)
    p   = float_to_uint(p_des, -12.5, 12.5,  16);
    v   = float_to_uint(v_des, -45.0, 45.0,  12);
    kp_ = float_to_uint(kp,     0.0, 500.0,  12);
    kd_ = float_to_uint(kd,     0.0,   5.0,  12);
    t   = float_to_uint(t_ff,  -18.0, 18.0,  12);

    xFF = uint32(0xFF);
    xF  = uint32(0xF);

    data    = uint8(zeros(1, 8));
    data(1) = uint8(bitshift(p,  -8));
    data(2) = uint8(bitand(p,    xFF));
    data(3) = uint8(bitor(bitshift(v, -4),               bitshift(kp_, -8)));
    data(4) = uint8(bitand(kp_,  xFF));
    data(5) = uint8(bitor(bitshift(bitand(v,   xF), 4),  bitshift(kd_, -8)));
    data(6) = uint8(bitand(kd_,  xFF));
    data(7) = uint8(bitor(bitshift(bitand(kd_,  xF), 4), bitshift(t,   -8)));
    data(8) = uint8(bitand(t,    xFF));
end

function [p, v, tau] = unpack_feedback(data)
    d1 = uint32(data(1));
    d2 = uint32(data(2));
    d3 = uint32(data(3));
    d4 = uint32(data(4));
    d5 = uint32(data(5));

    p_raw   = bitor(bitshift(d1, 8), d2);
    v_raw   = bitor(bitshift(d3, 4), bitshift(d4, -4));
    tau_raw = bitor(bitshift(bitand(d4, uint32(0xF)), 8), d5);

    p   = (double(p_raw)   / 65535) * 25  - 12.5;
    v   = (double(v_raw)   / 4095)  * 90  - 45.0;
    tau = (double(tau_raw) / 4095)  * 36  - 18.0;
end