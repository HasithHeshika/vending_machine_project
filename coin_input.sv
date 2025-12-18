`timescale 1ns/1ps

module coin_input(
    input coin_10,
    input coin_20,
    input coin_50,
    output reg [6:0] coin_value
);
always @(*) begin
    if (coin_10)      coin_value = 7'd10;
    else if (coin_20) coin_value = 7'd20;
    else if (coin_50) coin_value = 7'd50;
    else              coin_value = 7'd0;
end
endmodule
