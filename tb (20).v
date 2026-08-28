`timescale 1ns/1ps

module full_adder_tb;

    reg A;
    reg B;
    reg Cin;

    wire Sum;
    wire Cout;

    // Instantiate Full Adder
    full_adder DUT(
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin

        // For waveform
        $dumpfile("full_adder.vcd");
        $dumpvars(0, full_adder_tb);

        // Display results
        $monitor("A=%b B=%b Cin=%b | Sum=%b Cout=%b",
                 A, B, Cin, Sum, Cout);

        // Test all 8 combinations

        A = 0; B = 0; Cin = 0;
        #10;

        A = 0; B = 0; Cin = 1;
        #10;

        A = 0; B = 1; Cin = 0;
        #10;

        A = 0; B = 1; Cin = 1;
        #10;

        A = 1; B = 0; Cin = 0;
        #10;

        A = 1; B = 0; Cin = 1;
        #10;

        A = 1; B = 1; Cin = 0;
        #10;

        A = 1; B = 1; Cin = 1;
        #10;

        $finish;
    end

endmodule