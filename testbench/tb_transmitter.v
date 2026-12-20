
`timescale 1ns/1ps

module tb_transmitter;

    reg clk = 0;
    reg rst = 1;
    reg tx_ena_n = 1;

    wire tx_data;
    wire tx_done;

    transmitter DUT (
        .i_clk(clk),
        .i_rst(rst),
        .i_tx_ena_n(tx_ena_n),
        .o_tx_data(tx_data),
        .o_tx_done(tx_done)
    );

    always #5 clk = ~clk;

    initial begin

        $dumpfile("tb_transmitter.vcd");
        $dumpvars(0, tb_transmitter);

        #20;
        rst = 0;

        #10;
        tx_ena_n = 0;

        wait(tx_done);
        #20;

        tx_ena_n = 1;

        $display("TRANSMITTER TEST COMPLETED");

        #50;
        $finish;

    end

endmodule
