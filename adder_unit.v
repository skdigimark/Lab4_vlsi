//====================================================
// ENGI 4054: Digital VLSI Design
// Author: Senoga Kaweesa & Edward Norquay
// Date: Nov 17, 2026
//====================================================
// File Name : adder_unit.v
// Description : Adds two 3-bit unsigned binary inputs
//               and produces a zero-extended 6-bit sum
//               (0 to 14) along with a carry-out bit
//               indicating carry from bit 2 into bit 3.
//====================================================

module adder_unit
(
    input  wire [2:0] A,       // First 3-bit operand
    input  wire [2:0] B,       // Second 3-bit operand
    output wire [5:0] sum,     // Zero-extended 6-bit addition result (0-14)
    output wire       cout     // Carry-out from bit 2 into bit 3
);

    wire [3:0] full_sum;

    // 4-bit unsigned addition captures bit 3 carry-out cleanly
    assign full_sum = {1'b0, A} + {1'b0, B};
    assign cout     = full_sum[3];
    assign sum      = {2'b00, full_sum};

endmodule
