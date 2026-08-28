// Half Subtractor Module

module half_subtractor(
    input A,
    input B,
    output Diff,
    output Borrow
);

    xor (Diff, A, B);
    and (Borrow, ~A, B);

endmodule


// Full Subtractor using two Half Subtractors

module full_subtractor(
    input A,
    input B,
    input Bin,
    output Diff,
    output Bout
);

    wire D1;
    wire B1;
    wire B2;

    // First Half Subtractor
    half_subtractor HS1(
        .A(A),
        .B(B),
        .Diff(D1),
        .Borrow(B1)
    );

    // Second Half Subtractor
    half_subtractor HS2(
        .A(D1),
        .B(Bin),
        .Diff(Diff),
        .Borrow(B2)
    );

    // OR gate to combine borrow outputs
    or (Bout, B1, B2);

endmodule