
module carry_generator(
    input [3:0] P,
    input [3:0] G,
    input C0,
    output [4:0] C
);

    // Initial carry
    assign C[0] = C0;

    // Carry lookahead equations

    assign C[1] = G[0] |
                  (P[0] & C0);

    assign C[2] = G[1] |
                  (P[1] & G[0]) |
                  (P[1] & P[0] & C0);

    assign C[3] = G[2] |
                  (P[2] & G[1]) |
                  (P[2] & P[1] & G[0]) |
                  (P[2] & P[1] & P[0] & C0);

    assign C[4] = G[3] |
                  (P[3] & G[2]) |
                  (P[3] & P[2] & G[1]) |
                  (P[3] & P[2] & P[1] & G[0]) |
                  (P[3] & P[2] & P[1] & P[0] & C0);

endmodule
