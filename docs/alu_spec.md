# ALU Specification

## 1. Overview
This ALU is a 32-bit combinational arithmetic and logic unit.

## 2. Inputs
- A [31:0] : Operand A
- B [31:0] : Operand B
- opcode [3:0] : Operation selector

## 3. Outputs
- result [31:0]
- carry
- zero
- overflow
- negative

## 4. Supported Operations

Opcode | Operation
-------|----------
0 | ADD
1 | SUB
2 | AND
3 | OR
4 | XOR
5 | Shift Left Logical (SLL)
6 | Shift Right Logical (SRL)
7 | Shift Right Arithmetic (SRA)
8 | Set Less Than (signed)
9 | Set Less Than (unsigned)

## 5. Flags

carry: Carry out for ADD/SUB  
zero: 1 if result == 0  
negative: MSB of result  
overflow: Signed overflow for ADD/SUB  

## 6. Type
Purely combinational (no clock).
