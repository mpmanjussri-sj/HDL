module tb_or_gate_using_mux;
    reg A;
    reg B;
    wire Y;

    // Instantiate Design Under Test (DUT)
    or_gate_using_mux dut (
        .A(A),
        .B(B),
        .Y(Y)
    );

    initial begin
        $monitor("Time=%0t | Input A=%b | Input B=%b | Output Y (A OR B)=%b", 
                  $time, A, B, Y);

        // Verify all 4 input combinations
        A = 0; B = 0; #10;
        A = 0; B = 1; #10;
        A = 1; B = 0; #10;
        A = 1; B = 1; #10;

        $finish;
    end
endmodule