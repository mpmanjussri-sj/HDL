module mux2to1 (
    input I0,
    input I1,
    input S,
    output Y
);

wire S_not;
wire W1, W2;

not (S_not, S);
and (W1, I0, S_not);
and (W2, I1, S);
or  (Y, W1, W2);

endmodule