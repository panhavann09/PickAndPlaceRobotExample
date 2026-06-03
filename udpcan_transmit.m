function udpcan_transmit(u_send, can_id, data)
    % Pack: 4 bytes ID (big-endian) + 8 bytes data
    id_bytes = typecast(uint32(swapbytes(uint32(can_id))), 'uint8');
    payload  = [id_bytes, uint8(data)];
    write(u_send, payload, "uint8", "127.0.0.1", 5005);
end