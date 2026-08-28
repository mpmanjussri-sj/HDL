// Sub-module: 2-to-4 Decoder
module decoder2to4 (
    input [1:0] in,
    input enable,
    output reg [3:0] out
);
    always @(*) begin
        if (enable) begin
            case (in)
                2'b00: out = 4'b0001;
                2'b01: out = 4'b0010;
                2'b10: out = 4'b0100;
                2'b11: out = 4'b1000;
                default: out = 4'b0000;
            endcase
        end else begin
            out = 4'b0000;
        end
    end
endmodule

// Main Module: 3-to-8 Decoder (Structural Modeling)
module decoder3to8 (
    input [2:0] in,
    input enable,
    output [7:0] out
);
    wire en_dec0;
    wire en_dec1;

    // MSB (in[2]) controls enable for sub-decoders
    assign en_dec0 = enable & (~in[2]); // Active when in[2] = 0
    assign en_dec1 = enable & in[2];    // Active when in[2] = 1

    // Instantiate Lower 2-to-4 Decoder
    decoder2to4 dec0 (
        .in(in[1:0]),
        .enable(en_dec0),
        .out(out[3:0])
    );

    // Instantiate Upper 2-to-4 Decoder
    decoder2to4 dec1 (
        .in(in[1:0]),
        .enable(en_dec1),
        .out(out[7:4])
    );

endmodule