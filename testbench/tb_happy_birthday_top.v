
`timescale 1ns/1ps

module tb_happy_birthday_top;

    reg clk;
    reg rst;
    reg tx_ena_n;

    wire [27:0] hit_count;
    wire hit_valid;

    // Instantiate top module
    happy_birthday_top #(
        .CLK_HZ(10000)
    ) DUT (
        .i_clk(clk),
        .i_rst(rst),
        .i_tx_ena_n(tx_ena_n),
        .o_hit_count(hit_count),
        .o_hit_count_valid(hit_valid)
    );

    // 10 kHz clock (100 us period)
    always #50000 clk = ~clk;

    initial begin

        // Initial values
        clk = 0;
        rst = 1;
        tx_ena_n = 1;

        // Waveform generation
        $dumpfile("tb_happy_birthday_top.vcd");
        $dumpvars(0, tb_happy_birthday_top);

        $display("==================================");
        $display(" HAPPY BIRTHDAY TOP TEST STARTED");
        $display(" DOB: 13-08-2005");
        $display(" Pattern: 100001101");
        $display("==================================");

        // Reset
        #200000;
        rst = 0;

        // Enable transmitter
        #100000;
        tx_ena_n = 0;

        // Run for 3 seconds
        repeat (30000)
            @(posedge clk);

        #1000;

        $display("----------------------------------");
        $display("TOP MODULE TEST RESULTS");
        $display("----------------------------------");

        $display("Seven Segment Output = %b", hit_count);
        $display("Display Valid        = %b", hit_valid);

        $display("----------------------------------");
        $display("TOP MODULE SIMULATION COMPLETED");
        $display("----------------------------------");

        $finish;

    end

    // Monitor display updates
    always @(posedge clk) begin
        if (hit_valid) begin
            $display("Time = %0t | Display = %b",
                     $time, hit_count);
        end
    end

endmodule
