function [u_send, u_recv] = udpcan_open()
    u_send = udpport("IPV4");
    u_recv = udpport("IPV4", "LocalPort", 5006);
    u_recv.Timeout = 0.05;
    fprintf('UDP CAN interface ready.\n');
end