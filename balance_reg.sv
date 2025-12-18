`timescale 1ns/1ps

module balance_reg(
    input clk,
    input reset,
    input [6:0] coin_value,
    output reg [7:0] balance
);
always @(posedge clk or posedge reset) begin
    if (reset)
        balance <= 0;
    else
        balance <= balance + coin_value;
end
endmodule
