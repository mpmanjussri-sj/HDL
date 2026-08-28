`timescale 1ns/1ps

module ripple_carry_adder_4bit_tb;

    reg [3:0] A;
    reg [3:0] B;
    reg Cin;

    wire [3:0] Sum;
    wire Cout;

    // Instantiate 4-bit Ripple Carry Adder
    ripple_carry_adder_4bit DUT(
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin

        // Waveform generation
        $dumpfile("ripple_carry_adder.vcd");
        $dumpvars(0, ripple_carry_adder_4bit_tb);

        $monitor("A=%b B=%b Cin=%b | Sum=%b Cout=%b",
                 A, B, Cin, Sum, Cout);

        // --------------------------------
        // Test 1: Without carry propagation
        // 0001 + 0010 = 0011
        // --------------------------------
        A = 4'b0001;
        B = 4'b0010;
        Cin = 1'b0;
        #10;

        // --------------------------------
        // Test 2: Carry propagation
        // 0111 + 0001 = 1000
        // Carry propagates through stages
        // --------------------------------
        A = 4'b0111;
        B = 4'b0001;
        Cin = 1'b0;
        #10;

        // --------------------------------
        // Test 3: Carry propagation
        // 0011 + 0101 = 1000
        // --------------------------------
        A = 4'b0011;
        B = 4'b0101;
        Cin = 1'b0;
        #10;

        // --------------------------------
        // Test 4: Final carry
        // 1111 + 0001 = 0000 with Cout=1
        // --------------------------------
        A = 4'b1111;
        B = 4'b0001;
        Cin = 1'b0;
        #10;

        // --------------------------------
        // Test 5: Input carry
        // 0000 + 0000 + 1 = 0001
        // --------------------------------
        A = 4'b0000;
        B = 4'b0000;
        Cin = 1'b1;
        #10;

        $finish;
    end

endmodule