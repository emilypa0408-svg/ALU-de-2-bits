
# TT-ALU2-ADD-SUB

## 2-bit Arithmetic Logic Unit

TT-ALU2-ADD-SUB is a combinational arithmetic logic unit (ALU) that performs two operations on 2-bit binary operands: addition and subtraction.

The design uses two's complement arithmetic and generates six status flags.

## Operations

| SUB | Operation | Description |
|---|---|---|
| 0 | A + B | Binary addition |
| 1 | A - B | Two's complement subtraction |

## Status Flags

| Flag | Name | Description |
|---|---|---|
| C | Carry | Carry-out in addition; no borrow in subtraction |
| Z | Zero | Set when the result is 00 |
| N | Negative | Most significant result bit |
| V | Overflow | Indicates signed arithmetic overflow |
| AC | Auxiliary Carry | Carry between bit 0 and bit 1 in addition; borrow in subtraction |
| P | Parity | Set when the result has an even number of ones |

## Pinout

### Inputs

| Pin | Signal | Description |
|---|---|---|
| ui[0] | A0 | Operand A, bit 0 |
| ui[1] | A1 | Operand A, bit 1 |
| ui[2] | B0 | Operand B, bit 0 |
| ui[3] | B1 | Operand B, bit 1 |
| ui[4] | SUB | Operation selection |

### Outputs

| Pin | Signal | Description |
|---|---|---|
| uo[0] | RESULT0 | Result bit 0 |
| uo[1] | RESULT1 | Result bit 1 |
| uo[2] | FLAG_C | Carry / No Borrow |
| uo[3] | FLAG_Z | Zero |
| uo[4] | FLAG_N | Negative |
| uo[5] | FLAG_V | Overflow |
| uo[6] | FLAG_AC | Auxiliary Carry / Borrow |
| uo[7] | FLAG_P | Even Parity |

The bidirectional pins are unused and remain in input mode.

## Arithmetic Representation

The operands are unsigned 2-bit values for the carry and borrow calculations.

For signed overflow detection, the operands and result are interpreted as 2-bit two's complement numbers, with a range from -2 to +1.

### Addition

The ALU calculates:

    RESULT = A + B

### Subtraction

Subtraction is implemented using two's complement:

    RESULT = A + (~B) + 1

This allows both operations to share the same arithmetic circuit.

## Output Format

The output bus is organized as follows:

    uo_out[7] = FLAG_P
    uo_out[6] = FLAG_AC
    uo_out[5] = FLAG_V
    uo_out[4] = FLAG_N
    uo_out[3] = FLAG_Z
    uo_out[2] = FLAG_C
    uo_out[1] = RESULT[1]
    uo_out[0] = RESULT[0]

## Design Characteristics

- 2-bit operands.
- Addition and subtraction only.
- Two's complement subtraction.
- Six arithmetic status flags.
- Combinational logic.
- No internal clock or reset required.
- Compatible with the Tiny Tapeout digital interface.

## Hardware Considerations

The circuit produces digital logic outputs. External LEDs or other loads must be connected through appropriate current-limiting or driver circuits.

