// 8-to-3 Encoder using Dataflow Modeling
module encoder8to3 (
    input [7:0] Y,     // 8-bit input (One-hot encoded)
    output [2:0] A     // 3-bit binary output
);

    // Boolean Equations using OR (|) operators based on Truth Table:
    // A[2] is HIGH when Y[4], Y[5], Y[6], or Y[7] is HIGH
    // A[1] is HIGH when Y[2], Y[3], Y[6], or Y[7] is HIGH
    // A[0] is HIGH when Y[1], Y[3], Y[5], or Y[7] is HIGH

    assign A[2] = Y[4] | Y[5] | Y[6] | Y[7];
    assign A[1] = Y[2] | Y[3] | Y[6] | Y[7];
    assign A[0] = Y[1] | Y[3] | Y[5] | Y[7];

endmodule