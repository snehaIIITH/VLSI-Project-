
module pg_generator(
    input [3:0] A,
    input [3:0] B,
    output [3:0] P,
    output [3:0] G
);

    // Propagate generation
    assign P = A ^ B;

    // Generate generation
    assign G = A & B;

endmodule
