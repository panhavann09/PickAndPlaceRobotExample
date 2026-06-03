function enable_motor(u_send, motor_id)
    data = uint8([0xFF,0xFF,0xFF,0xFF,0xFF,0xFF,0xFF,0xFC]);
    udpcan_transmit(u_send, motor_id, data);
    pause(0.05);
end

function disable_motor(u_send, motor_id)
    data = uint8([0xFF,0xFF,0xFF,0xFF,0xFF,0xFF,0xFF,0xFD]);
    udpcan_transmit(u_send, motor_id, data);
    pause(0.05);
end

function uint_val = float_to_uint(x, x_min, x_max, bits)
    uint_val = uint32((x - x_min) * ((2^bits - 1) / (x_max - x_min)));
    uint_val = min(uint_val, uint32(2^bits - 1));
end

function data = pack_mit_command(p_des, v_des, kp, kd, t_ff)
    p   = float_to_uint(p_des, -12.5, 12.5, 16);
    v   = float_to_uint(v_des, -45.0, 45.0, 12);
    kp_ = float_to_uint(kp,    0.0,  500.0, 12);
    kd_ = float_to_uint(kd,    0.0,    5.0, 12);
    t   = float_to_uint(t_ff, -18.0,  18.0, 12);

    data = uint8(zeros(1,8));
    data(1) = uint8(bitshift(p,  -8));
    data(2) = uint8(bitand(p,   0xFF));
    data(3) = uint8(bitor(bitshift(v, -4), bitshift(kp_, -8)));
    data(4) = uint8(bitand(kp_, 0xFF));
    data(5) = uint8(bitor(bitshift(bitand(v, 0xF), 4), bitshift(kd_, -8)));
    data(6) = uint8(bitand(kd_, 0xFF));
    data(7) = uint8(bitor(bitshift(bitand(kd_, 0xF), 4), bitshift(t, -8)));
    data(8) = uint8(bitand(t,   0xFF));
end