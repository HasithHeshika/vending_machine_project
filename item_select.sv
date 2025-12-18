`timescale 1ns/1ps

module item_select(
    input select_1,
    input select_2,
    input select_3,
    output reg [7:0] price
);
always @(*) begin
    if (select_1)      price = 30;
    else if (select_2) price = 50;
    else if (select_3) price = 70;
    else               price = 0;
end
endmodule
