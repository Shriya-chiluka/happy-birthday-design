
module receiver #(
    parameter CLK_HZ = 10000
)(
    input wire i_clk,
    input wire i_rst,
    input wire i_serial_data,

    output reg [13:0] o_hit_count,
    output reg o_hit_count_valid
);

    localparam [8:0] BIRTHDAY_PATTERN = 9'b100001101;

    reg [8:0] shift_reg;
    reg [13:0] hit_counter;
    reg [13:0] clk_counter;

    wire [8:0] next_shift;
    wire birthday_detected;

    assign next_shift = {shift_reg[7:0], i_serial_data};

    assign birthday_detected =
                    (next_shift == BIRTHDAY_PATTERN);

    always @(posedge i_clk) begin

        if (i_rst) begin
            shift_reg <= 9'd0;
            hit_counter <= 14'd0;
            clk_counter <= 14'd0;
            o_hit_count <= 14'd0;
            o_hit_count_valid <= 1'b0;
        end

        else begin
            shift_reg <= next_shift;
            o_hit_count_valid <= 1'b0;

            if (clk_counter == CLK_HZ - 1) begin

                clk_counter <= 14'd0;

                o_hit_count <= hit_counter +
                               (birthday_detected ? 14'd1 : 14'd0);

                hit_counter <= 14'd0;
                o_hit_count_valid <= 1'b1;

            end

            else begin
                clk_counter <= clk_counter + 1'b1;

                if (birthday_detected)
                    hit_counter <= hit_counter + 1'b1;
            end
        end
    end

endmodule
