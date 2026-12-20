
module bin_to_bcd (
    input wire [13:0] binary,
    output reg [15:0] bcd
);

    integer i;
    reg [29:0] shift_reg;

    always @(*) begin

        shift_reg = 30'd0;
        shift_reg[13:0] = binary;

        for (i = 0; i < 14; i = i + 1) begin

            if (shift_reg[17:14] >= 5)
                shift_reg[17:14] =
                    shift_reg[17:14] + 3;

            if (shift_reg[21:18] >= 5)
                shift_reg[21:18] =
                    shift_reg[21:18] + 3;

            if (shift_reg[25:22] >= 5)
                shift_reg[25:22] =
                    shift_reg[25:22] + 3;

            if (shift_reg[29:26] >= 5)
                shift_reg[29:26] =
                    shift_reg[29:26] + 3;

            shift_reg = shift_reg << 1;
        end

        bcd = shift_reg[29:14];

    end

endmodule
