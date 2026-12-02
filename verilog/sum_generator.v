
module sum_generator(
    input [3:0] P,
    input [3:0] C,
    output [3:0] S
);

    assign S[0] = P[0] ^ C[0];
    assign S[1] = P[1] ^ C[1];
    assign S[2] = P[2] ^ C[2];
    assign S[3] = P[3] ^ C[3];

endmodule
