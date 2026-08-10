// Testbench for 8-bit ALU

`timescale 1ns/1ps

module alu_8bit_tb;

reg  [7:0] A;
reg  [7:0] B;
reg  [2:0] ALU_Sel;

wire [7:0] ALU_Out;
wire       Carry;

// Instantiate ALU
alu_8bit uut (
    .A(A),
    .B(B),
    .ALU_Sel(ALU_Sel),
    .ALU_Out(ALU_Out),
    .Carry(Carry)
);

initial begin

    $monitor("Time=%0t | A=%d | B=%d | Sel=%b | Output=%d | Carry=%b",
              $time, A, B, ALU_Sel, ALU_Out, Carry);

    // Addition
    A = 8'd20;
    B = 8'd10;
    ALU_Sel = 3'b000;
    #10;

    // Subtraction
    A = 8'd20;
    B = 8'd10;
    ALU_Sel = 3'b001;
    #10;

    // AND
    A = 8'b11001100;
    B = 8'b10101010;
    ALU_Sel = 3'b010;
    #10;

    // OR
    A = 8'b11001100;
    B = 8'b10101010;
    ALU_Sel = 3'b011;
    #10;

    // XOR
    A = 8'b11001100;
    B = 8'b10101010;
    ALU_Sel = 3'b100;
    #10;

    // NOT A
    A = 8'b11001100;
    B = 8'b00000000;
    ALU_Sel = 3'b101;
    #10;

    // Left Shift
    A = 8'b00001111;
    B = 8'b00000000;
    ALU_Sel = 3'b110;
    #10;

    // Right Shift
    A = 8'b11110000;
    B = 8'b00000000;
    ALU_Sel = 3'b111;
    #10;

    $finish;

end

endmodule