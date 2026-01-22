`timescale 1ns/1ps

module alu_tb;

    logic [31:0] A;
    logic [31:0] B;
    logic [3:0]  opcode;

    // DUT outputs
    logic [31:0] result;
    logic        carry;
    logic        zero;
    logic        overflow;
    logic        negative;

    // Reference outputs
    logic [31:0] exp_result;
    logic        exp_carry;
    logic        exp_zero;
    logic        exp_overflow;
    logic        exp_negative;

    int pass_count = 0;
    int fail_count = 0;

    // =========================
    // MANUAL COVERAGE COUNTERS
    // =========================
    int opcode_cov[0:9];
    int zero_cov = 0;
    int negative_cov = 0;
    int overflow_cov = 0;

    // =========================
    // DUT
    // =========================
    alu dut (
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(result),
        .carry(carry),
        .zero(zero),
        .overflow(overflow),
        .negative(negative)
    );

    // =========================
    // Reference Model
    // =========================
    alu_ref_model refm (
        .A(A),
        .B(B),
        .opcode(opcode),
        .exp_result(exp_result),
        .exp_carry(exp_carry),
        .exp_zero(exp_zero),
        .exp_overflow(exp_overflow),
        .exp_negative(exp_negative)
    );

    // =========================
    // SCOREBOARD + COVERAGE
    // =========================
    task check;
        begin
            // Coverage collection
            if (opcode <= 9)
                opcode_cov[opcode]++;

            if (zero)
                zero_cov++;

            if (negative)
                negative_cov++;

            if (overflow)
                overflow_cov++;

            // Scoreboard check
            if (result !== exp_result ||
                carry  !== exp_carry  ||
                zero   !== exp_zero   ||
                overflow !== exp_overflow ||
                negative !== exp_negative) begin

                $display("❌ FAIL: A=%0d B=%0d opcode=%0d", A, B, opcode);
                $display("   DUT: result=%0d carry=%0b zero=%0b overflow=%0b negative=%0b",
                          result, carry, zero, overflow, negative);
                $display("   EXP: result=%0d carry=%0b zero=%0b overflow=%0b negative=%0b",
                          exp_result, exp_carry, exp_zero, exp_overflow, exp_negative);
                fail_count++;
            end
            else begin
                pass_count++;
            end
        end
    endtask

    // =========================
    // TEST SEQUENCE
    // =========================
    integer i;
    initial begin
        $dumpfile("alu_wave.vcd");
        $dumpvars(0, alu_tb);

        // Initialize coverage counters
        for (i = 0; i <= 9; i = i + 1)
            opcode_cov[i] = 0;

        // Directed tests
        A = 10; B = 5; opcode = 0; #10; check();
        A = 20; B = 7; opcode = 1; #10; check();
        A = 8'hAA; B = 8'h0F; opcode = 2; #10; check();
        opcode = 3; #10; check();
        opcode = 4; #10; check();
        A = 4; B = 1; opcode = 5; #10; check();
        A = 8; B = 1; opcode = 6; #10; check();
        A = -5; B = 3; opcode = 8; #10; check();
        A = 5; B = 10; opcode = 9; #10; check();

        // Random tests
        repeat (1000) begin
            A = $random;
            B = $random;
            opcode = $urandom_range(0, 9);
            #10;
            check();
        end

        // =========================
        // FINAL REPORT
        // =========================
        $display("==============================");
        $display("SCOREBOARD REPORT");
        $display("TOTAL PASSES = %0d", pass_count);
        $display("TOTAL FAILS  = %0d", fail_count);
        $display("==============================");

        $display("FUNCTIONAL COVERAGE REPORT");
        for (i = 0; i <= 9; i = i + 1)
            $display("Opcode %0d hit count = %0d", i, opcode_cov[i]);

        $display("Zero flag hit count      = %0d", zero_cov);
        $display("Negative flag hit count  = %0d", negative_cov);
        $display("Overflow flag hit count  = %0d", overflow_cov);
        $display("==============================");

        $finish;
    end

endmodule
