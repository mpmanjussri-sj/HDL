module tb_comparator4bit;
    reg [3:0] A;
    reg [3:0] B;
    wire A_gt_B;
    wire A_eq_B;
    wire A_lt_B;

    // Instantiate Design Under Test (DUT)
    comparator4bit dut (
        .A(A),
        .B(B),
        .A_gt_B(A_gt_B),
        .A_eq_B(A_eq_B),
        .A_lt_B(A_lt_B)
    );

    initial begin
        $monitor("Time=%0t | A=%d (%b) | B=%d (%b) | A>B=%b | A=B=%b | A<B=%b", 
                  $time, A, A, B, B, A_gt_B, A_eq_B, A_lt_B);

        // Test Case 1: A = B (Equal condition)
        A = 4'b1010; B = 4'b1010; // A = 10, B = 10
        #10;

        // Test Case 2: A > B (Greater than condition)
        A = 4'b1100; B = 4'b0101; // A = 12, B = 5
        #10;

        // Test Case 3: A < B (Less than condition)
        A = 4'b0011; B = 4'b1001; // A = 3, B = 9
        #10;

        // Test Case 4: A > B (Checking LSB difference)
        A = 4'b1001; B = 4'b1000; // A = 9, B = 8
        #10;

        // Test Case 5: A = B = 0
        A = 4'b0000; B = 4'b0000; // A = 0, B = 0
        #10;

        $finish;
    end
endmodule