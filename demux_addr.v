module demux_addr(
    input In,
    input [1:0]Sel,
    output Y1,
    output Y2,
    output Y3,
    output Y4
);

    assign Y1 = ((Sel == 'b00) ? In : 'b0);
    assign Y2 = ((Sel == 'b01) ? In : 'b0);
    assign Y3 = ((Sel == 'b10) ? In : 'b0);
    assign Y4 = ((Sel == 'b11) ? In : 'b0);

endmodule