// alu.v
module alu #(
    parameter WIDTH = 16
)(
    input  wire [WIDTH-1:0] A,
    input  wire [WIDTH-1:0] B,
    input  wire [3:0]       ALUctrl, // Select input for the 16-to-1 MUX

    output reg  [WIDTH-1:0] res,
    output wire             Zero
);

    // Named control codes make the operation selection more readable.

    // Arithmetic operations
    localparam ADD  = 4'b0000;
    localparam SUB  = 4'b1000;

    // Bitwise operations
    localparam AND  = 4'b0111;
    localparam OR   = 4'b0110;
    localparam XOR  = 4'b0100;
    localparam NOT  = 4'b1100;
    localparam NAND = 4'b1011;
    localparam NOR  = 4'b1001;
    localparam XNOR = 4'b1010;

    // Shift operations
    localparam LSL  = 4'b0001; // Logical shift left
    localparam LSR  = 4'b0101; // Logical shift right
    localparam ASR  = 4'b1101; // Arithmetic shift right

    // Rotation operations
    localparam ROL  = 4'b1110; // Rotate left
    localparam ROR  = 4'b1111; // Rotate right

    // Comparison operations
    localparam SLTU = 4'b0011; // Set less than unsigned
    localparam SLT  = 4'b0010; // Set less than signed

    // The shift amount requires ceil(log2(WIDTH)) bits.
    // For WIDTH = 16, this selects B[3:0].
    wire [$clog2(WIDTH)-1:0] shiftamt = B[$clog2(WIDTH)-1:0];

    always @(*) begin
        case (ALUctrl)
            // Arithmetic operations
            ADD:  res = A + B;
            SUB:  res = A - B;

            // Bitwise operations
            AND:  res = A & B;
            OR:   res = A | B;
            XOR:  res = A ^ B;
            NOT:  res = ~A;
            NAND: res = ~(A & B);
            NOR:  res = ~(A | B);
            XNOR: res = ~(A ^ B);

            // Shift operations
            LSL:  res = A << shiftamt;
            LSR:  res = A >> shiftamt;
            ASR:  res = $signed(A) >>> shiftamt;

            // Rotation operations
            ROL:  res = (A << shiftamt) | (A >> (WIDTH - shiftamt));
            ROR:  res = (A >> shiftamt) | (A << (WIDTH - shiftamt));

            // Comparison operations
            SLTU: res = (A < B);
            SLT:  res = ($signed(A) < $signed(B));

            default: res = {WIDTH{1'b0}}; // Repeat zero WIDTH times
        endcase
    end

    assign Zero = (res == 0);

endmodule
