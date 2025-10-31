module memory_system(
    input [7:0] data,
    input store,
    input [1:0] addr,
    output [7:0] memory
);

    // This should instantiate 4 instances of
    // byte_memory, and then demultiplex
    // data and store into the one selected by
    // addr

demux demuxer(
    .In(data),
    .Sel(addr)
);

demux_addr demuxerAddr(
    .In(store),
    .Sel(addr)
);

byte_memory addr1(
    .data(demuxer.Y1),
    .store(demuxerAddr.Y1)
);
byte_memory addr2(
    .data(demuxer.Y2),
    .store(demuxerAddr.Y2)
);
byte_memory addr3(
    .data(demuxer.Y3),
    .store(demuxerAddr.Y3)
);
byte_memory addr4(
    .data(demuxer.Y4),
    .store(demuxerAddr.Y4)
);

    // It should then multiplex the output of the
    // memory specified by addr into the memory
    // output for display on the LEDs

mux muxer(
    .Sel(addr),
    .A(addr1.memory),
    .B(addr2.memory),
    .C(addr3.memory),
    .D(addr4.memory),
    .Y(memory)
);

    // you will need 2 demultiplexers:
    // 1. Demultiplex data -> selected byte
    // 2. Demultiplex store -> selected byte

    // and one multiplexer:
    // 1. Multiplex selected byte -> memory
    


endmodule