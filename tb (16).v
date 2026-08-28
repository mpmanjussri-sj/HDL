module tb_decoder3to8;
    reg [2:0] in;
    reg enable;
    wire [7:0] out;

    // Instantiate DUT
    decoder3to8 dut (
        .in(in),
        .enable(enable),
        .out(out)
    );

    integer i;

    initial begin
        $monitor("Time=%0t | Enable=%b | Input=%b (Decimal: %0d) | Output=%b", 
                  $time, enable, in, in, out);

        // Test all 8 combinations with Enable = 1
        enable = 1;
        for (i = 0; i < 8; i = i + 1) begin
            in = i;
            #10;
        end

        // Test with Enable = 0
        enable = 0;
        in = 3'b101;
        #10;

        $finish;
    end
endmodule