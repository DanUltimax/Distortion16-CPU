module sevenseghex #(

parameter WIDTH = 4 //seven seg display that counts from 0x0 to 0xF (4 bit word) 

)(
	input wire [WIDTH-1:0]	hex,
	input wire					neg,
	output reg [6:0]			seg,
	output reg [6:0]			sign

);


//LOW ACTIVE --
//0 = ON
//1 = OFF

always @(*) begin
	if (neg)
		sign = 7'b0111111; //negative sign
	else
		sign = 7'b1111111; // blank
end
	
always @(*) begin		
	case (hex)
		//g ---- a
		4'h0:		seg = 7'b1000000; //4 bit number literal, value 0x0 (b0000)
		4'h1:    seg = 7'b1111001;
      4'h2:    seg = 7'b0100100;
      4'h3:    seg = 7'b0110000;
      4'h4:    seg = 7'b0011001;
      4'h5:    seg = 7'b0010010;
      4'h6:    seg = 7'b0000010;
      4'h7:    seg = 7'b1111000;
      4'h8:    seg = 7'b0000000;
      4'h9:    seg = 7'b0011000;
      4'hE:    seg = 7'b0000110; // E
      default: seg = 7'b1111111; // blank / off
    endcase
end
endmodule
