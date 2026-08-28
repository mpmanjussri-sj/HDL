// Sub-module: 4:1 Multiplexer
module mux4to1 (
    input [3:0] I,
    input [1:0] S,
    output Y
);
    assign Y = (S == 2'b00) ? I[0] :
               (S == 2'b01) ? I[1] :
               (S == 2'b10) ? I[2] : I[3];
endmodule

// Main Module: XOR Gate using Structural Modeling (only 1 MUX instance)
module xor_gate_using_mux (
    input A,
    input B,
    output Y
);

    // Instantiate exactly one 4:1 MUX instance
    // Select inputs = {A, B}
    // Data inputs = 4'b0110 (I0=0, I1=1, I2=1, I3=0)
    mux4to1 mux_inst (
        .I(4'b0110),
        .S({A, B}),
        .Y(Y)
    );

endmodule