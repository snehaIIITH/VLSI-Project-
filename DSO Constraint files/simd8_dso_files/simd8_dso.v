// ============================================================================
// simd8_dso.v  -  Top module for the oscilloscope (DSO) test of the SIMD adder
// Board : Real Digital Boolean (Spartan-7 xc7s50csga324-1)
// Uses YOUR files unchanged: cla4.v, simd8.v, simd8_registered.v
//
// Test : A = FF, B = 00, Cin = square wave (worst case: carry through all bits)
//   SW0 DOWN (mode 0, 8-bit) : Cin 0->1 gives SUM FF->00, COUT_LOW 0->1, COUT 0->1
//   SW0 UP   (mode 1, 2x4b)  : Cin 0->1 gives SUM FF->F0, COUT_LOW 0->1, COUT stays 0
//                              (the carry is blocked between the two halves)
//
// PMOD A outputs (all 8 PMOD A signal pins are driven):
//   "P" pins (pmoda[0], [2], [4], [6]) = Cin
//   "N" pins (pmoda[1], [3], [5], [7]) = signal chosen by SW15, SW14:
//        SW15 SW14 :  down down = SUM[7]   down up = COUT_LOW
//                     up   down = COUT     up   up = SUM[3]
// LEDs: LD0-LD7 = SUM, LD8 = COUT_LOW, LD9 = COUT, LD14 = mode, LD15 = always on
// ============================================================================
module simd8_dso #(
    parameter integer CIN_BIT = 15     // Cin = counter[15] -> 100 MHz / 2^16 = 1.53 kHz
)(
    input        clk,                  // 100 MHz board clock
    input        sw0,                  // SIMD mode: down = 8-bit, up = dual 4-bit
    input        sw14,                 // output select (low bit)
    input        sw15,                 // output select (high bit)
    output [7:0] pmoda,                // to the scope
    output [7:0] sum,                  // LD0-LD7
    output       cout_low,             // LD8
    output       cout,                 // LD9
    output       led_mode,             // LD14
    output       led_alive             // LD15
);
    reg [CIN_BIT:0] counter = 0;
    always @(posedge clk)
        counter <= counter + 1'b1;

    wire cin_test = counter[CIN_BIT];

    simd8_registered dut (
        .clk     (clk),
        .a       (8'hFF),
        .b       (8'h00),
        .cin     (cin_test),
        .mode    (sw0),
        .sum     (sum),
        .cout_low(cout_low),
        .cout    (cout)
    );

    reg out_sel;
    always @(*) begin
        case ({sw15, sw14})
            2'b00: out_sel = sum[7];
            2'b01: out_sel = cout_low;
            2'b10: out_sel = cout;
            2'b11: out_sel = sum[3];
        endcase
    end

    assign pmoda     = {out_sel, cin_test, out_sel, cin_test,
                        out_sel, cin_test, out_sel, cin_test};
    assign led_mode  = sw0;
    assign led_alive = 1'b1;
endmodule
