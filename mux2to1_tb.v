module mux2to1_tb;

reg i0;
reg i1;
reg s;
wire y;

mux2to1 uut (
    .i0(i0),
    .i1(i1),
    .s(s),
    .y(y)
);

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, mux2to1_tb);

    i0 = 0; i1 = 1; s = 0;
    #10;

    i0 = 0; i1 = 1; s = 1;
    #10;

    i0 = 1; i1 = 0; s = 0;
    #10;

    i0 = 1; i1 = 0; s = 1;
    #10;

    $finish;
end

endmodule
