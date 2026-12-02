
module cla4(
    input [3:0] A,
    input [3:0] B,
    input C0,
    output [3:0] S,
    output C4
);

    wire [3:0] P;
    wire [3:0] G;
    wire [4:0] C;

    // Propagate and Generate
    pg_generator PG(
        A, B, P, G
    );

    // Carry Generation
    carry_generator CG(
        P, G, C0, C
    );

    // Sum Generation
    sum_generator SG(
        P, C[3:0], S
    );

    // Final Carry
    assign C4 = C[4];

endmodule
