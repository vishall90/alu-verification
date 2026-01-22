`timescale 1ns/1ps

module alu (
    input  logic [31:0] A,
    input  logic [31:0] B,
    input  logic [3:0]  opcode,
    output logic [31:0] result,
    output logic        carry,
    output logic        zero,
    output logic        overflow,
    output logic        negative
);

    logic [32:0] temp;

    always_comb begin
        carry     = 0;
        overflow  = 0;
        result    = 0;

        case (opcode)
            4'd0: begin // ADD
                temp   = A + B;
                result = temp[31:0];
                carry  = temp[32];
                overflow = (~(A[31] ^ B[31])) & (A[31] ^ result[31]);
            end

            4'd1: begin // SUB
                temp   = A - B;
                result = temp[31:0];
                carry  = temp[32];
                overflow = ((A[31] ^ B[31])) & (A[31] ^ result[31]);
            end

            4'd2: result = A & B;          // AND
            4'd3: result = A | B;          // OR
            4'd4: result = A ^ B;          // XOR
            4'd5: result = A << B[4:0];    // SLL
            4'd6: result = A >> B[4:0];    // SRL
            4'd7: result = $signed(A) >>> B[4:0]; // SRA
            4'd8: result = ($signed(A) < $signed(B)) ? 1 : 0; // SLT signed
            4'd9: result = (A < B) ? 1 : 0; // SLT unsigned

            default: result = 0;
        endcase

        zero     = (result == 0);
        negative = result[31];
    end

endmodule
