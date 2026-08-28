`timescale 1ns/1ps

module full_subtractor_tb;

    reg A;
    reg B;
    reg Bin;

    wire Diff;
    wire Bout;

    // Instantiate Full Subtractor
    full_subtractor DUT(
        .A(A),
        .B(B),
        .Bin(Bin),
        .Diff(Diff),
        .Bout(Bout)
    );

    initial begin

        // Waveform generation
        $dumpfile("full_subtractor.vcd");
        $dumpvars(0, full_subtractor_tb);

        // Display output
        $monitor("A=%b B=%b Bin=%b | Diff=%b Bout=%b",
                 A, B, Bin, Diff, Bout);

        // 000
        A = 0; B = 0; Bin = 0;
        #10;

        // 001
        A = 0; B = 0; Bin = 1;
        #10;

        // 010
        A = 0; B = 1; Bin = 0;
        #10;

        // 011
        A = 0; B = 1; Bin = 1;
        #10;

        // 100
        A = 1; B = 0; Bin = 0;
        #10;

        // 101
        A = 1; B = 0; Bin = 1;
        #10;

        // 110
        A = 1; B = 1; Bin = 0;
        #10;

        // 111
        A = 1; B = 1; Bin = 1;
        #10;

        $finish;
    end

endmodule