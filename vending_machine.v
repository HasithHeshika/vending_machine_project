// Simple Vending Machine Design
// Product Price: Rs. 15
// Coins: Rs. 2, Rs. 5, Rs. 10

module vending_machine (
    input  logic clk,
    input  logic reset,
    input  logic coin_2,       // Rs. 2 coin inserted
    input  logic coin_5,       // Rs. 5 coin inserted
    input  logic coin_10,      // Rs. 10 coin inserted
    output logic dispense,     // Product dispensed
    output logic [5:0] balance, // Current balance
    output logic [5:0] change  // Change returned
);

    // FSM States
    typedef enum logic [2:0] {
        IDLE         = 3'b000,
        ADD_COIN     = 3'b001,
        CHECK_AMOUNT = 3'b010,
        DISPENSE     = 3'b011,
        RETURN_CHANGE = 3'b100
    } state_t;

    state_t current_state, next_state;
    logic [5:0] amount;        // Total money accumulated
    logic [5:0] next_amount;
    
    parameter PRODUCT_PRICE = 15;

    // Sequential Logic: State and Amount Register
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            amount <= 6'd0;
        end else begin
            current_state <= next_state;
            amount <= next_amount;
        end
    end

    // Combinational Logic: Next State and Outputs
    always_comb begin
        // Default values
        next_state = current_state;
        next_amount = amount;
        dispense = 1'b0;
        balance = amount;
        change = 6'd0;

        case (current_state)
            IDLE: begin
                next_amount = 6'd0;
                balance = 6'd0;
                if (coin_2 || coin_5 || coin_10) begin
                    next_state = ADD_COIN;
                end
            end

            ADD_COIN: begin
                if (coin_2) begin
                    next_amount = amount + 6'd2;
                end else if (coin_5) begin
                    next_amount = amount + 6'd5;
                end else if (coin_10) begin
                    next_amount = amount + 6'd10;
                end
                next_state = CHECK_AMOUNT;
            end

            CHECK_AMOUNT: begin
                if (amount >= PRODUCT_PRICE) begin
                    next_state = DISPENSE;
                end else begin
                    next_state = IDLE;
                end
            end

            DISPENSE: begin
                dispense = 1'b1;
                if (amount > PRODUCT_PRICE) begin
                    next_state = RETURN_CHANGE;
                end else begin
                    next_state = IDLE;
                end
            end

            RETURN_CHANGE: begin
                change = amount - PRODUCT_PRICE;
                next_amount = 6'd0;
                next_state = IDLE;
            end

            default: begin
                next_state = IDLE;
                next_amount = 6'd0;
            end
        endcase
    end

endmodule