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