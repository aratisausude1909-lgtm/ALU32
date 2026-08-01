`timescale 1ns/1ps

module alu32_tb;

// Inputs
reg [31:0] A;
reg [31:0] B;
reg [2:0] sel;

// Outputs
wire [31:0] Result;
wire Carry;
wire Zero;
wire Overflow;

// Instantiate the ALU
alu32 uut (
    .A(A),
    .B(B),
    .sel(sel),
    .Result(Result),
    .Carry(Carry),
    .Zero(Zero),
    .Overflow(Overflow)
);

// Generate VCD file for GTKWave
initial begin
    $dumpfile("alu32.vcd");
    $dumpvars(0, alu32_tb);
end

// Apply test vectors
initial begin

    // Display values in terminal
    $monitor("Time=%0t | A=%d B=%d sel=%b | Result=%d Carry=%b Zero=%b Overflow=%b",
              $time, A, B, sel, Result, Carry, Zero, Overflow);

    // Test 1: ADD
    A = 32'd15;
    B = 32'd10;
    sel = 3'b000;
    #10;

    // Test 2: SUB
    A = 32'd20;
    B = 32'd5;
    sel = 3'b001;
    #10;

    // Test 3: AND
    A = 32'd12;
    B = 32'd10;
    sel = 3'b010;
    #10;

    // Test 4: OR
    A = 32'd12;
    B = 32'd10;
    sel = 3'b011;
    #10;

    // Test 5: XOR
    A = 32'd12;
    B = 32'd10;
    sel = 3'b100;
    #10;

    // Test 6: LEFT SHIFT
    A = 32'd8;
    B = 32'd2;
    sel = 3'b101;
    #10;

    // Test 7: RIGHT SHIFT
    A = 32'd16;
    B = 32'd2;
    sel = 3'b110;
    #10;

    // Test 8: SLT
    A = 32'd5;
    B = 32'd10;
    sel = 3'b111;
    #10;

    // Test 9: ZERO FLAG
    A = 32'd10;
    B = 32'd10;
    sel = 3'b001;
    #10;

    // Test 10: OVERFLOW
    A = 32'h7FFFFFFF;
    B = 32'd1;
    sel = 3'b000;
    #10;

    $finish;

end

endmodule