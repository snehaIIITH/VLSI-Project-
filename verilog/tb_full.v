
`timescale 1ns/1ps

module tb_cla4;

    reg clk;
    reg [3:0] A;
    reg [3:0] B;
    reg C0;

    wire [3:0] SUM;
    wire COUT;

    // Instantiate complete CLA circuit

    cla4_top DUT(
        .clk(clk),
        .A(A),
        .B(B),
        .C0(C0),
        .SUM(SUM),
        .COUT(COUT)
    );

    // Clock generation: 10 ns period

    always #5 clk = ~clk;


    // GENERATE GTKWave DUMP FILE

    initial
    begin
        $dumpfile("full.vcd");
        $dumpvars(0, tb_cla4);
    end


    // INPUT STIMULUS

    initial
    begin

        clk = 0;
        A = 4'b0011;
        B = 4'b0101;
        C0 = 0;

        // First input: 3 + 5 = 8

        #12;

        // Second input: 7 + 6 = 13

        A = 4'b0111;
        B = 4'b0110;

        #10;

        // Third input: 15 + 1 = 16

        A = 4'b1111;
        B = 4'b0001;

        #20;

        $finish;

    end


    // DISPLAY OUTPUTS IN TERMINAL

    initial
    begin
        $monitor("Time=%0t | A=%b | B=%b | SUM=%b | COUT=%b",
                  $time, A, B, SUM, COUT);
    end

endmodule
