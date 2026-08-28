module tb_encoder8to3;
    reg [7:0] Y;
    wire [2:0] A;

    // Instantiate Design Under Test (DUT)
    encoder8to3 dut (
        .Y(Y),
        .A(A)
    );

    integer i;

    initial begin
        $monitor("Time=%0t | Input Y=%b (Y[%0d] HIGH) | Binary Output A=%b", 
                  $time, Y, i, A);

        // Verify all 8 valid input combinations (One-hot high)
        for (i = 0; i < 8; i = i + 1) begin
            Y = (1 << i);  // Sets only one bit high at a time (1, 2, 4, 8, 16, 32, 64, 128)
            #10;
        end

        $finish;
    end
endmodule