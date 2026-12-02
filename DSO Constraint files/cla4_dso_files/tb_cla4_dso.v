// Vivado simulation of cla4_dso. CIN_BIT is set to 3 here so Cin toggles
// every 80 ns instead of every 327 us; otherwise nothing changes in 1 us.
`timescale 1ns/1ps
module tb_cla4_dso;
    reg clk = 0;  always #5 clk = ~clk;     // 100 MHz
    reg sw15 = 0;
    wire [7:0] pmoda;  wire [3:0] sum;  wire cout, led_alive;

    cla4_dso #(.CIN_BIT(3)) uut (.clk(clk), .sw15(sw15), .pmoda(pmoda),
                                 .sum(sum), .cout(cout), .led_alive(led_alive));

    wire cin_probe = pmoda[0];   // what a "P" pin shows
    wire out_probe = pmoda[1];   // what an "N" pin shows

    initial begin
        $monitor("time=%0t  Cin=%b  SUM=%b  COUT=%b  | sw15=%b N-pin=%b",
                 $time, cin_probe, sum, cout, sw15, out_probe);
        #400  sw15 = 1;                       // N pins now show COUT
        #400  $finish;
    end
endmodule
