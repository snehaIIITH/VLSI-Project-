
module simd_cla8(
    input [7:0] A,
    input [7:0] B,
    input Cin0,
    input SIMD,

    output [7:0] S,
    output Cout0,
    output Cin1,
    output Cout8
);

    // Lower 4-bit CLA

    cla4 CLA0(
        .A(A[3:0]),
        .B(B[3:0]),
        .C0(Cin0),
        .S(S[3:0]),
        .C4(Cout0)
    );


    // Carry Gate

    carry_gate CG(
        .SIMD(SIMD),
        .Cout0(Cout0),
        .Cin1(Cin1)
    );


    // Upper 4-bit CLA

    cla4 CLA1(
        .A(A[7:4]),
        .B(B[7:4]),
        .C0(Cin1),
        .S(S[7:4]),
        .C4(Cout8)
    );

endmodule
