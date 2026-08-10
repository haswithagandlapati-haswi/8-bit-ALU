// 8-bit ALU
// Performs arithmetic and logical operations

module alu_8bit (
    input  [7:0] A,
    input  [7:0] B,
    input  [2:0] ALU_Sel,
    output reg [7:0] ALU_Out,
    output reg       Carry
);

always @(*) begin
    // Default values
    ALU_Out = 8'b00000000;
    Carry   = 1'b0;

    case (ALU_Sel)

        3'b000: begin
            // Addition
            {Carry, ALU_Out} = A + B;
        end

        3'b001: begin
            // Subtraction
            ALU_Out = A - B;
        end

        3'b010: begin
            // AND
            ALU_Out = A & B;
        end

        3'b011: begin
            // OR
            ALU_Out = A | B;
        end

        3'b100: begin
            // XOR
            ALU_Out = A ^ B;
        end

        3'b101: begin
            // NOT A
            ALU_Out = ~A;
        end

        3'b110: begin
            // Left Shift A
            ALU_Out = A << 1;
        end

        3'b111: begin
            // Right Shift A
            ALU_Out = A >> 1;
        end

        default: begin
            ALU_Out = 8'b00000000;
            Carry   = 1'b0;
        end

    endcase
end

endmodule