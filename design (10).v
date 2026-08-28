// 4-Bit Magnitude Comparator using Dataflow Modeling (Boolean Operators Only)
module comparator4bit (
    input [3:0] A,
    input [3:0] B,
    output A_gt_B,  // A > B
    output A_eq_B,  // A = B
    output A_lt_B   // A < B
);

    wire x3, x2, x1, x0;

    // Bit-wise equality conditions using XNOR (~)
    assign x3 = ~(A[3] ^ B[3]);
    assign x2 = ~(A[2] ^ B[2]);
    assign x1 = ~(A[1] ^ B[1]);
    assign x0 = ~(A[0] ^ B[0]);

    // A = B output equation
    assign A_eq_B = x3 & x2 & x1 & x0;

    // A > B output equation
    assign A_gt_B = (A[3] & ~B[3]) |
                    (x3 & A[2] & ~B[2]) |
                    (x3 & x2 & A[1] & ~B[1]) |
                    (x3 & x2 & x1 & A[0] & ~B[0]);

    // A < B output equation
    assign A_lt_B = (~A[3] & B[3]) |
                    (x3 & ~A[2] & B[2]) |
                    (x3 & x2 & ~A[1] & B[1]) |
                    (x3 & x2 & x1 & ~A[0] & B[0]);

endmodule