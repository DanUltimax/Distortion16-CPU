module register #(
    parameter WIDTH = 16,
    parameter REGS = 8
)(
    input wire clk,
    input wire reset,
    input wire WE, // write enable

	 // bits based on reg size, 16 - 4, 8 - 3
    input wire [2:0] sr1, // select first register
    input wire [2:0] sr2, // select second register
    input wire [2:0] srd, // select destination register

    input wire [WIDTH-1:0] WD, // write data

    output wire [WIDTH-1:0] A,
    output wire [WIDTH-1:0] B
);

   // Register storage
   reg [WIDTH-1:0] registers [0:REGS-1];

   // Read logic
   assign A = registers[sr1];
   assign B = registers[sr2];

   // Write and reset logic
   integer i;

	always @(posedge clk) begin
		 if (reset) begin
			  for (i = 0; i < REGS; i = i + 1)
					registers[i] <= 0;
		 end
		 else if (WE && (srd != 3'd0)) begin
			  registers[srd] <= WD;
		 end
	end

endmodule