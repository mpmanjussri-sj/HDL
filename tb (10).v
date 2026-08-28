module tb_gray_to_binary_4bit;
    reg [3:0] G;
    wire [3:0] B;

    // Instantiate Design Under Test (DUT)
    gray_to_binary_4bit dut (
        .G(G),
        .B(B)
    );

    integer i;

    initial begin
        $monitor("Time=%0t | Gray Code Input (G)=%b | Binary Output (B)=%b", 
                  $time, G, B);

        // Verify all 16 possible 4-bit input combinations
        for (i = 0; i < 16; i = i + 1) begin
            G = i;
            #10;
        end

        $finish;
    end
endmodule