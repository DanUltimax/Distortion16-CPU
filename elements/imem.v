module imem (
	// address coming in, connects to pc
	input wire [15:0] addr,
	// instruction going  out, not acting as a register
	// but acting as combinational logic
	output reg [15:0] instr
);
	always @(*) begin
		case (addr)
		/* 
		
		we have these 3 KAT (known-answer test instructions) 
		that just do these asm operations to verify
		the specific operations work then set everything
		else to NOP (16'h0000)
		
		KATs not necessary, we can just set all addresses
		to NOP (16'h0000)
		
		*/
		
			16'h0000: instr = 16'h0001; // addi x1, x0, 5
			16'h0001: instr = 16'h0002; // addi x2, x0, 3
			16'h0002: instr = 16'h0003; // add  x3, x1, x2
			16'h0003: instr = 16'h0004; // sub  x4, x3, x2
			default:  instr = 16'h0000; // NOP: add x0, x0, x0
		endcase
	end

endmodule