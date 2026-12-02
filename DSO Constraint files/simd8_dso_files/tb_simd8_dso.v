// Vivado simulation of simd8_dso. CIN_BIT = 3 so Cin toggles every 80 ns.
`timescale 1ns/1ps
module tb_simd8_dso;
    reg clk = 0;  always #5 clk = ~clk;
    reg sw0 = 0, sw14 = 0, sw15 = 0;
    wire [7:0] pmoda, sum;  wire cout_low, cout, led_mode, led_alive;

    simd8_dso #(.CIN_BIT(3)) uut (.clk(clk), .sw0(sw0), .sw14(sw14), .sw15(sw15),
        .pmoda(pmoda), .sum(sum), .cout_low(cout_low), .cout(cout),
        .led_mode(led_mode), .led_alive(led_alive));

    initial begin
        $monitor("time=%0t mode=%b Cin=%b SUM=%h COUT_LOW=%b COUT=%b | N-pin=%b",
                 $time, sw0, pmoda[0], sum, cout_low, cout, pmoda[1]);
        #400 sw0 = 1;          // dual 4-bit mode: carry blocked
        #400 $finish;
    end
endmodule
