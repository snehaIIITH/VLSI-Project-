
module d_ff(
    input clk,
    input d,
    output reg q,
    output qn
);

    // Complementary output
    assign qn = ~q;

    // Positive edge triggered
    always @(posedge clk)
    begin
        q <= d;
    end

endmodule
