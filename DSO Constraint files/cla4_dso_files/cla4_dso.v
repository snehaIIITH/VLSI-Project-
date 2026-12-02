// ============================================================================
// cla4_dso.v  -  Top module for the oscilloscope (DSO) test of the 4-bit CLA
// Board : Real Digital Boolean (Spartan-7 xc7s50csga324-1)
// Uses YOUR files unchanged: cla4.v and cla4_registered.v
//
// Test : A = 1111, B = 0000, Cin = square wave (worst case: the carry passes
//        through all 4 bits). When Cin goes 0 -> 1: SUM 1111 -> 0000, COUT 0 -> 1
//
// PMOD A outputs (all 8 PMOD A signal pins are driven, so any hole works):
//   "P" pins (pmoda[0], [2], [4], [6]) = Cin
//   "N" pins (pmoda[1], [3], [5], [7]) = SUM[3] when SW15 is DOWN
//                                        COUT   when SW15 is UP
// LEDs: LD0-LD3 = SUM, LD4 = COUT, LD15 = always on (shows the design is loaded)
// ============================================================================
module cla4_dso #(
    parameter integer CIN_BIT = 15     // Cin = counter[15] -> 100 MHz / 2^16 = 1.53 kHz
)(
    input        clk,                  // 100 MHz board clock
    input        sw15,                 // selects what the N pins show
    output [7:0] pmoda,                // to the scope
    output [3:0] sum,                  // LD0-LD3
    output       cout,                 // LD4
    output       led_alive             // LD15
);
    reg [CIN_BIT:0] counter = 0;
    always @(posedge clk)
        counter <= counter + 1'b1;

    wire cin_test = counter[CIN_BIT];

    cla4_registered dut (
        .clk (clk),
        .a   (4'b1111),
        .b   (4'b0000),
        .cin (cin_test),
        .sum (sum),
        .cout(cout)
    );

    wire out_sel = sw15 ? cout : sum[3];

    assign pmoda     = {out_sel, cin_test, out_sel, cin_test,
                        out_sel, cin_test, out_sel, cin_test};
    assign led_alive = 1'b1;
endmodule
