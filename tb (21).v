module binary_to_gray_tb;

reg [1:0] B;
wire [1:0] G;

binary_to_gray uut (
    .B(B),
    .G(G)
);

initial begin
    $dumpfile("binary_to_gray.vcd");
    $dumpvars(0, binary_to_gray_tb);

    B = 2'b00;
    #10 B = 2'b01;
    #10 B = 2'b10;
    #10 B = 2'b11;
    #10;

    $finish;
end

endmodule