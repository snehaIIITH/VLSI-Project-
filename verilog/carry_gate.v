
module carry_gate(
    input SIMD,
    input Cout0,
    output Cin1
);

    assign Cin1 = (~SIMD) & Cout0;

endmodule
