// Sub-module: 2:1 Multiplexer
module mux2to1 (
    input I0,
    input I1,
    input S,
    output Y
);
    assign Y = S ? I1 : I0;
endmodule

// Main Module: OR Gate using Structural Modeling (only 1 MUX instance)
module or_gate_using_mux (
    input A,
    input B,
    output Y
);

    // Instantiate exactly one 2:1 MUX
    // Select Line (S) = A
    // Input 0 (I0) = B
    // Input 1 (I1) = 1'b1 (Logic Constant 1)
    mux2to1 mux_inst (
        .I0(B),
        .I1(1'b1),
        .S(A),
        .Y(Y)
    );

endmodule