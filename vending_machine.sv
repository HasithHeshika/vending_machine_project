`timescale 1ns/1ps

module vending_machine(
    input clk,
    input reset,
    input coin_10,
    input coin_20,
    input coin_50,
    input select_1,
    input select_2,
    input select_3,
    output dispense,
    output insufficient
);

wire [6:0] coin_value;
wire [7:0] balance;
wire [7:0] price;

coin_input   CI (coin_10, coin_20, coin_50, coin_value);
balance_reg  BR (clk, reset, coin_value, balance);
item_select  IS (select_1, select_2, select_3, price);
vending_fsm  FSM(clk, reset, balance, price, dispense, insufficient);

endmodule
