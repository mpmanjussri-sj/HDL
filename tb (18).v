`timescale 1ns/1ps

module mux8to1_tb;

    reg [7:0] I;
    reg [2:0] S;

    wire Y;

    // Instantiate 8:1 MUX
    mux8to1 DUT(
        .I(I),
        .S(S),
        .Y(Y)
    );

    initial begin

        // Waveform generation
        $dumpfile("mux8to1.vcd");
        $dumpvars(0, mux8to1_tb);

        $monitor("I=%b S=%b | Y=%b", I, S, Y);

        // Input data
        I = 8'b10101010;

        // All 8 select combinations

        S = 3'b000;
        #10;

        S = 3'b001;
        #10;

        S = 3'b010;
        #10;

        S = 3'b011;
        #10;

        S = 3'b100;
        #10;

        S = 3'b101;
        #10;

        S = 3'b110;
        #10;

        S = 3'b111;
        #10;

        $finish;
    end

endmodule