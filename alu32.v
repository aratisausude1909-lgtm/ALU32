module alu32(
    input  [31:0] A,
    input  [31:0] B,
    input  [2:0] sel,

    output reg [31:0] Result,
    output reg Carry,
    output reg Zero,
    output reg Overflow
);

reg [32:0] temp;

always @(*) begin

    // Default values
    Result = 32'd0;
    Carry = 1'b0;
    Overflow = 1'b0;
    Zero = 1'b0;
    temp = 33'd0;

    case(sel)

        // Addition
        3'b000:
        begin
            temp = A + B;
            Result = temp[31:0];
            Carry = temp[32];
            Overflow = (A[31]==B[31]) && (Result[31]!=A[31]);
        end

        // Subtraction
        3'b001:
        begin
            temp = A - B;
            Result = temp[31:0];
            Carry = temp[32];
            Overflow = (A[31]!=B[31]) && (Result[31]!=A[31]);
        end

        // AND
        3'b010:
            Result = A & B;

        // OR
        3'b011:
            Result = A | B;

        // XOR
        3'b100:
            Result = A ^ B;

        // Left Shift
        3'b101:
            Result = A << B[4:0];

        // Right Shift
        3'b110:
            Result = A >> B[4:0];

        // Set Less Than
        3'b111:
            Result = (A < B) ? 32'd1 : 32'd0;

        default:
            Result = 32'd0;

    endcase

    // Zero Flag
    if(Result == 32'd0)
        Zero = 1'b1;
    else
        Zero = 1'b0;

end

endmodule