module pc (
	input wire clk,
   input wire reset,
   input  wire [15:0] next_pc,
   output reg [15:0] pc
);
   always @(posedge clk) begin
       if (reset)
           pc <= 16'h0000;
       else
           pc <= next_pc;
   end
endmodule