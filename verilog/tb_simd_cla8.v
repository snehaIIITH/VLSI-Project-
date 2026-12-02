
`timescale 1ns/1ps

module tb_simd_cla8;

    reg [7:0] A;
    reg [7:0] B;
    reg Cin0;
    reg SIMD;

    wire [7:0] S;
    wire Cout0;
    wire Cin1;
    wire Cout8;


    // Instantiate SIMD CLA

    simd_cla8 DUT(
        .A(A),
        .B(B),
        .Cin0(Cin0),
        .SIMD(SIMD),
        .S(S),
        .Cout0(Cout0),
        .Cin1(Cin1),
        .Cout8(Cout8)
    );


    // Generate VCD file

    initial
    begin
        $dumpfile("simd_cla8.vcd");
        $dumpvars(0, tb_simd_cla8);
    end


    // Input Stimulus

    initial
    begin

        // Vector 0

        A = 53;
        B = 27;
        Cin0 = 0;
        SIMD = 0;

        #10;


        // Vector 1

        A = 255;
        B = 1;
        Cin0 = 0;
        SIMD = 0;

        #10;


        // Vector 2

        A = 255;
        B = 1;
        Cin0 = 0;
        SIMD = 1;

        #10;


        // Vector 3

        A = 127;
        B = 127;
        Cin0 = 1;
        SIMD = 0;

        #10;


        // Vector 4

        A = 170;
        B = 85;
        Cin0 = 1;
        SIMD = 0;

        #10;


        // Vector 5

        A = 15;
        B = 15;
        Cin0 = 1;
        SIMD = 1;

        #10;


        // Vector 6

        A = 0;
        B = 0;
        Cin0 = 0;
        SIMD = 0;

        #10;

        $finish;

    end


    // Display Outputs

    initial
    begin
        $monitor("Time=%0t | A=%d | B=%d | Cin0=%b | SIMD=%b | Cout0=%b | Cin1=%b | S=%d | Cout8=%b",
                  $time, A, B, Cin0, SIMD, Cout0, Cin1, S, Cout8);
    end

endmodule
