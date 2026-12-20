
`timescale 1ns/1ps

module tb_receiver;

    reg clk;
    reg rst;
    reg serial_data;

    wire [13:0] hit_count;
    wire hit_valid;

    integer i;

    reg [8:0] birthday;

    // Instantiate receiver
    receiver #(
        .CLK_HZ(20)
    ) DUT (
        .i_clk(clk),
        .i_rst(rst),
        .i_serial_data(serial_data),
        .o_hit_count(hit_count),
        .o_hit_count_valid(hit_valid)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        // Initial values
        clk = 0;
        rst = 1;
        serial_data = 0;

        birthday = 9'b100001101;

        $dumpfile("tb_receiver.vcd");
        $dumpvars(0, tb_receiver);

        // Apply reset
        #20;
        rst = 0;

        $display("Receiver simulation started");

        // Send birthday pattern LSB first
        for (i = 0; i < 9; i = i + 1) begin

            @(negedge clk);
            serial_data = birthday[i];

        end

        // Send zeros after birthday pattern
        @(negedge clk);
        serial_data = 0;

        // Wait for display update
        wait(hit_valid == 1'b1);

        #1;

        $display("--------------------------------");
        $display("       RECEIVER TEST RESULT");
        $display("--------------------------------");

        $display("Birthday Pattern = %b", birthday);
        $display("Detected Count   = %d", hit_count);
        $display("Valid Signal     = %b", hit_valid);

        if (hit_count == 1) begin
            $display("RESULT: TEST PASSED");
        end
        else begin
            $display("RESULT: TEST FAILED");
        end

        $display("--------------------------------");

        #20;
        $finish;

    end

endmodule
