`timescale 1ns/1ps

module vending_fsm(
    input clk,
    input reset,
    input [7:0] balance,
    input [7:0] price,
    output reg dispense,
    output reg insufficient
);

reg [1:0] state;
parameter IDLE=2'b00, CHECK=2'b01, DISPENSE=2'b10;

always @(posedge clk or posedge reset) begin
    if (reset)
        state <= IDLE;
    else begin
        case (state)
            IDLE:     if (price != 0) state <= CHECK;
            CHECK:    if (balance >= price) state <= DISPENSE;
                      else state <= IDLE;
            DISPENSE: state <= IDLE;
        endcase
    end
end

always @(*) begin
    dispense = 0;
    insufficient = 0;
    if (state == DISPENSE)
        dispense = 1;
    else if (state == CHECK && balance < price)
        insufficient = 1;
end

endmodule