
module happy_birthday_top #(
    parameter CLK_HZ = 10000
)(
    input wire i_clk,
    input wire i_rst,
    input wire i_tx_ena_n,

    output wire [27:0] o_hit_count,
    output wire o_hit_count_valid
);

    wire serial_data;
    wire tx_done;

    wire [13:0] hit_count;
    wire [15:0] bcd_data;

    // Transmitter
    transmitter TX (
        .i_clk(i_clk),
        .i_rst(i_rst),
        .i_tx_ena_n(i_tx_ena_n),
        .o_tx_data(serial_data),
        .o_tx_done(tx_done)
    );

    // Receiver
    receiver #(
        .CLK_HZ(CLK_HZ)
    ) RX (
        .i_clk(i_clk),
        .i_rst(i_rst),
        .i_serial_data(serial_data),
        .o_hit_count(hit_count),
        .o_hit_count_valid(o_hit_count_valid)
    );

    // Binary to BCD
    bin_to_bcd BCD (
        .binary(hit_count),
        .bcd(bcd_data)
    );

    // Four seven-segment decoders
    seven_seg_decoder SEG0 (
        .bcd(bcd_data[3:0]),
        .seg(o_hit_count[6:0])
    );

    seven_seg_decoder SEG1 (
        .bcd(bcd_data[7:4]),
        .seg(o_hit_count[13:7])
    );

    seven_seg_decoder SEG2 (
        .bcd(bcd_data[11:8]),
        .seg(o_hit_count[20:14])
    );

    seven_seg_decoder SEG3 (
        .bcd(bcd_data[15:12]),
        .seg(o_hit_count[27:21])
    );

endmodule
