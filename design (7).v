// 4-Bit Gray-to-Binary Converter using Dataflow Modeling
module gray_to_binary_4bit (
    input [3:0] G,      // 4-bit Gray code input
    output [3:0] B      // 4-bit Binary output
);

    // Continuous assignments using XOR (^) operators
    assign B[3] = G[3];
    assign B[2] = G[3] ^ G[2];
    assign B[1] = G[3] ^ G[2] ^ G[1];
    assign B[0] = G[3] ^ G[2] ^ G[1] ^ G[0];

endmodule