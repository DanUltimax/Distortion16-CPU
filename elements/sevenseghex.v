module sevenseghex #(
    parameter WIDTH = 4
)(
    input  wire [WIDTH-1:0] hex,
    input  wire             neg,
    output reg  [6:0]       seg,
    output reg  [6:0]       sign
);

    // Active-low display: 0 = on, 1 = off.
    always @(*) begin
        if (neg)
            sign = 7'b0111111; // Negative sign
        else
            sign = 7'b1111111; // Blank
    end

    always @(*) begin
        case (hex)
            //        gfedcba
            4'h0: seg = 7'b1000000;
            4'h1: seg = 7'b1111001;
            4'h2: seg = 7'b0100100;
            4'h3: seg = 7'b0110000;
            4'h4: seg = 7'b0011001;
            4'h5: seg = 7'b0010010;
            4'h6: seg = 7'b0000010;
            4'h7: seg = 7'b1111000;
            4'h8: seg = 7'b0000000;
            4'h9: seg = 7'b0011000;
            4'hA: seg = 7'b0001000;
            4'hB: seg = 7'b0000011;
            4'hC: seg = 7'b1000110;
            4'hD: seg = 7'b0100001;
            4'hE: seg = 7'b0000110;
            4'hF: seg = 7'b0001110;
            default: seg = 7'b1111111;
        endcase
    end

endmodule
