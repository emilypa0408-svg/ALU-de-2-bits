
/*
 * TT-ALU2-ADD-SUB
 * 2-bit Arithmetic Logic Unit
 *
 * Operations:
 *   SUB = 0: Addition (A + B)
 *   SUB = 1: Subtraction (A - B)
 *
 * Flags:
 *   C  = Carry / No Borrow
 *   Z  = Zero
 *   N  = Negative (Sign)
 *   V  = Signed Overflow
 *   AC = Auxiliary Carry / Borrow
 *   P  = Even Parity
 *
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_erikpa47_alu2_add_sub (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,

    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,

    input  wire ena,
    input  wire clk,
    input  wire rst_n
);

    // ---------------------------------------------------------
    // INPUT MAPPING
    // ---------------------------------------------------------

    wire [1:0] A = ui_in[1:0];
    wire [1:0] B = ui_in[3:2];

    // SUB = 0: Addition
    // SUB = 1: Subtraction
    wire SUB = ui_in[4];

    // ---------------------------------------------------------
    // ARITHMETIC UNIT
    // ---------------------------------------------------------

    // For addition:
    // A + B
    //
    // For subtraction:
    // A + (~B) + 1
    //
    // This implements two's complement subtraction.

    wire [1:0] B_MOD = B ^ {2{SUB}};

    wire [2:0] EXT_RESULT =
        {1'b0, A} +
        {1'b0, B_MOD} +
        {2'b00, SUB};

    wire [1:0] RESULT = EXT_RESULT[1:0];

    // ---------------------------------------------------------
    // STATUS FLAGS
    // ---------------------------------------------------------

    // C: Carry flag.
    // Addition: carry out.
    // Subtraction: 1 means no borrow.

    wire FLAG_C = EXT_RESULT[2];

    // Z: Zero flag.
    // Set when the result is zero.

    wire FLAG_Z = (RESULT == 2'b00);

    // N: Negative flag.
    // Most significant result bit.

    wire FLAG_N = RESULT[1];

    // V: Signed overflow flag.
    //
    // Addition:
    // V = ~(A1 ^ B1) & (A1 ^ RESULT1)
    //
    // Subtraction:
    // V =  (A1 ^ B1) & (A1 ^ RESULT1)

    wire FLAG_V = SUB
        ? ((A[1] ^ B[1]) & (A[1] ^ RESULT[1]))
        : ((~(A[1] ^ B[1])) & (A[1] ^ RESULT[1]));

    // AC: Auxiliary carry / borrow.
    //
    // Addition: carry from bit 0 to bit 1.
    // Subtraction: borrow from bit 0 to bit 1.

    wire FLAG_AC = SUB
        ? (A[0] < B[0])
        : (A[0] & B[0]);

    // P: Even parity.
    // Set when the result contains an even number of ones.

    wire FLAG_P = ~^RESULT;

    // ---------------------------------------------------------
    // OUTPUT MAPPING
    // ---------------------------------------------------------

    // uo[0] = RESULT[0]
    // uo[1] = RESULT[1]
    // uo[2] = FLAG_C
    // uo[3] = FLAG_Z
    // uo[4] = FLAG_N
    // uo[5] = FLAG_V
    // uo[6] = FLAG_AC
    // uo[7] = FLAG_P

    wire [7:0] ALU_OUTPUT = {
        FLAG_P,
        FLAG_AC,
        FLAG_V,
        FLAG_N,
        FLAG_Z,
        FLAG_C,
        RESULT
    };

    assign uo_out = ena ? ALU_OUTPUT : 8'b00000000;

    // ---------------------------------------------------------
    // BIDIRECTIONAL PINS
    // Not used in this design.
    // ---------------------------------------------------------

    assign uio_out = 8'b00000000;
    assign uio_oe  = 8'b00000000;

    // ---------------------------------------------------------
    // UNUSED SIGNALS
    // ---------------------------------------------------------

    wire _unused = &{
        1'b0,
        clk,
        rst_n,
        uio_in,
        ui_in[7:5]
    };

endmodule

`default_nettype wire
