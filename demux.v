module demux(
    input [7:0]In,
    input [1:0]Sel,
    output [7:0]Y1,
    output [7:0]Y2,
    output [7:0]Y3,
    output [7:0]Y4
);

    assign Y1 = ((Sel == 'b00) ? In : 'b00000000);
    assign Y2 = ((Sel == 'b01) ? In : 'b00000000);
    assign Y3 = ((Sel == 'b10) ? In : 'b00000000);
    assign Y4 = ((Sel == 'b11) ? In : 'b00000000);

endmodule