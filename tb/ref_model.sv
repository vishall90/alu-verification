`timescale 1ns/1ps

module alu_ref_model (
    input  logic [31:0] A,
    input  logic [31:0] B,
    input  logic [3:0]  opcode,
    output logic [31:0] exp_result,
    output logic        exp_carry,
    output logic        exp_zero,
    output logic        exp_overflow,
    output logic        exp_negative
);

    logic [32:0] temp;

    always_comb begin
        exp_carry     = 0;
        exp_overflow  = 0;
        exp_result    = 0;

        case (opcode)
            4'd0: begin
                temp = A + B;
                exp_result = temp[31:0];
                exp_carry  = temp[32];
                exp_overflow = (~(A[31] ^ B[31])) & (A[31] ^ exp_result[31]);
            end

            4'd1: begin
                temp = A - B;
                exp_result = temp[31:0];
                exp_carry  = temp[32];
                exp_overflow = ((A[31] ^ B[31])) & (A[31] ^ exp_result[31]);
            end

            4'd2: exp_result = A & B;
            4'd3: exp_result = A | B;
            4'd4: exp_result = A ^ B;
            4'd5: exp_result = A << B[4:0];
            4'd6: exp_result = A >> B[4:0];
            4'd7: exp_result = $signed(A) >>> B[4:0];
            4'd8: exp_result = ($signed(A) < $signed(B)) ? 1 : 0;
            4'd9: exp_result = (A < B) ? 1 : 0;

            default: exp_result = 0;
        endcase

        exp_zero     = (exp_result == 0);
        exp_negative = exp_result[31];
    end

endmodule

