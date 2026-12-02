
module cla4_top(
    input clk,
    input [3:0] A,
    input [3:0] B,
    input C0,
    output [3:0] SUM,
    output COUT
);

    wire [3:0] A_reg;
    wire [3:0] B_reg;

    wire [3:0] SUM_comb;
    wire COUT_comb;


    // INPUT REGISTERS

    d_ff A0_ff(
        .clk(clk), .d(A[0]), .q(A_reg[0]), .qn()
    );

    d_ff A1_ff(
        .clk(clk), .d(A[1]), .q(A_reg[1]), .qn()
    );

    d_ff A2_ff(
        .clk(clk), .d(A[2]), .q(A_reg[2]), .qn()
    );

    d_ff A3_ff(
        .clk(clk), .d(A[3]), .q(A_reg[3]), .qn()
    );

    d_ff B0_ff(
        .clk(clk), .d(B[0]), .q(B_reg[0]), .qn()
    );

    d_ff B1_ff(
        .clk(clk), .d(B[1]), .q(B_reg[1]), .qn()
    );

    d_ff B2_ff(
        .clk(clk), .d(B[2]), .q(B_reg[2]), .qn()
    );

    d_ff B3_ff(
        .clk(clk), .d(B[3]), .q(B_reg[3]), .qn()
    );


    // COMBINATIONAL CLA

    cla4 CLA(
        .A(A_reg),
        .B(B_reg),
        .C0(C0),
        .S(SUM_comb),
        .C4(COUT_comb)
    );


    // OUTPUT REGISTERS

    d_ff S0_ff(
        .clk(clk), .d(SUM_comb[0]), .q(SUM[0]), .qn()
    );

    d_ff S1_ff(
        .clk(clk), .d(SUM_comb[1]), .q(SUM[1]), .qn()
    );

    d_ff S2_ff(
        .clk(clk), .d(SUM_comb[2]), .q(SUM[2]), .qn()
    );

    d_ff S3_ff(
        .clk(clk), .d(SUM_comb[3]), .q(SUM[3]), .qn()
    );

    d_ff COUT_ff(
        .clk(clk), .d(COUT_comb), .q(COUT), .qn()
    );

endmodule
