module vending_tb;

    reg clk;
    reg reset;
    reg coin_10, coin_20, coin_50;
    reg select_1, select_2, select_3;

    wire dispense;
    wire insufficient;

    // DUT instantiation here
    vending_machine DUT (
        .clk(clk),
        .reset(reset),
        .coin_10(coin_10),
        .coin_20(coin_20),
        .coin_50(coin_50),
        .select_1(select_1),
        .select_2(select_2),
        .select_3(select_3),
        .dispense(dispense),
        .insufficient(insufficient)
    );

    // 🔑 CLOCK (THIS WAS MISSING)
    initial clk = 0;
    always #5 clk = ~clk;

    // 🔑 DUMP FILE
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, vending_tb);
    end

    // 🔑 STIMULUS (YOUR CODE – CORRECT)
    initial begin
        reset = 1;
        coin_10 = 0;
        coin_20 = 0;
        coin_50 = 0;
        select_1 = 0;
        select_2 = 0;
        select_3 = 0;

        #20 reset = 0;

        #20 coin_50 = 1;
        #10 coin_50 = 0;

        #20 coin_20 = 1;
        #10 coin_20 = 0;

        #20 select_1 = 1;
        #10 select_1 = 0;

        #100 $finish;
    end

endmodule
