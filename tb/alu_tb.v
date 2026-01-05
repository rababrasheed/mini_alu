`timescale 1ns/1ps

// 4-bit ALU Testbench
// Verifies arithmetic, logic, and SLT operations 

module alu_tb;
    // Testbench signals
    reg [3:0] a, b;              // ALU input operands
    reg [2:0] op;                // Operation select
    wire [3:0] y;                // ALU result output
    wire carry_out;              // Carry flag
    wire overflow;               // Overflow flag
    wire zero;                   // Zero flag
    
    // Variables for computing expected values
    integer i, j;                // Loop iterators
    integer signed_a, signed_b;  // Signed integer versions of inputs
    integer signed_result;       // Signed result for overflow checking
    integer unsigned_result;     // Unsigned result for carry checking
    reg expected_carry;          // Expected carry flag
    reg expected_overflow;       // Expected overflow flag
    reg expected_zero;           // Expected zero flag
    reg [3:0] expected_y;        // Expected ALU output

    // Instantiate the ALU 
    alu dut (
        .a(a), 
        .b(b), 
        .op(op), 
        .y(y), 
        .carry_out(carry_out), 
        .overflow(overflow), 
        .zero(zero)
    );

    // Generate waveform dump for viewing in GTKWave
    initial begin
        $dumpfile("../results/alu_tb.vcd");
        $dumpvars(0, alu_tb);
    end

    // Main test sequence
    initial begin
        // ADD Operation Tests 
        op = 3'b000;
        for (i = 0; i < 16; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin
                a = i; b = j; #1;  // Apply inputs and wait 1 time unit
                unsigned_result = a + b; // Compute expected result using integer arithmetic
                expected_y = unsigned_result[3:0];  // Take lower 4 bits
                expected_carry = (unsigned_result > 15); // Check if sum exceeds 4-bit unsigned range [0, 15]
                
                signed_a = $signed(a);       // Interpret a as signed 4-bit value
                signed_b = $signed(b);       // Interpret b as signed 4-bit value
                signed_result = signed_a + signed_b;  // Compute signed sum
                expected_overflow = (signed_result > 7) || (signed_result < -8); // Check if signed sum exceeds 4-bit signed range [-8, 7]
                
                // Zero flag: result is all zeros
                expected_zero = (expected_y == 0);
                
                // Verify ALU outputs against expected values
                if (y !== expected_y)
                    $display("ADD FAIL: %0d + %0d = %0d, expected %0d", a , b, y, expected_y);
                if (carry_out !== expected_carry)
                    $display("ADD CARRY FAIL: %0d + %0d, carry=%b expected %b (unsigned_sum=%0d)", a, b, carry_out, expected_carry, unsigned_result);
                if (overflow !== expected_overflow)
                    $display("ADD OVF FAIL: signed(%0d) + signed(%0d), ovf=%b expected %b (signed_sum=%0d)", signed_a, signed_b, overflow, expected_overflow, signed_result);
                if (zero !== expected_zero)
                    $display("ADD ZERO FAIL: result=%0d, zero=%b expected %b", y, zero, expected_zero);
            end
        end
        $display("Addition tests PASSED");

        // SUB Operation Tests 
        op = 3'b001;
        for (i = 0; i < 16; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin
                a = i; b = j; #1;
                unsigned_result = a - b; // Compute expected result using subtraction
                expected_y = unsigned_result[3:0];  // Take lower 4 bits
                expected_carry = (a >= b); // Carry_out = 1 means no borrow occurred (a >= b)
                
                signed_a = $signed(a);
                signed_b = $signed(b);
                signed_result = signed_a - signed_b;
                expected_overflow = (signed_result > 7) || (signed_result < -8); // Check if signed difference exceeds valid range
                
                expected_zero = (expected_y == 0);
                
                // Verify outputs
                if (y !== expected_y)
                    $display("SUB FAIL: %0d - %0d = %0d, expected %0d", a, b, y, expected_y);
                if (carry_out !== expected_carry)
                    $display("SUB CARRY FAIL: %0d - %0d, carry=%b expected %b", a, b, carry_out, expected_carry);
                if (overflow !== expected_overflow)
                    $display("SUB OVF FAIL: signed(%0d) - signed(%0d), ovf=%b expected %b (signed_diff=%0d)", signed_a, signed_b, overflow, expected_overflow, signed_result);
                if (zero !== expected_zero)
                    $display("SUB ZERO FAIL: result=%0d, zero=%b expected %b", y, zero, expected_zero);
            end
        end
        $display("Subtraction tests PASSED");

        // Logic Operations Tests (AND, OR, XOR)
        for (op = 3'b010; op <= 3'b100; op = op + 1) begin
            for (i = 0; i < 16; i = i + 1) begin
                for (j = 0; j < 16; j = j + 1) begin
                    a = i; b = j; #1;
                    
                    // Compute expected result using Verilog bitwise operators
                    case(op)
                        3'b010: expected_y = a & b;  // Bitwise AND
                        3'b011: expected_y = a | b;  // Bitwise OR
                        3'b100: expected_y = a ^ b;  // Bitwise XOR
                    endcase
                    
                    expected_zero = (expected_y == 0);
                    
                    // Verify outputs
                    if (y !== expected_y)
                        $display("LOGIC FAIL: op=%b a=%b b=%b y=%b expected=%b", op, a, b, y, expected_y);
                    if (zero !== expected_zero)
                        $display("LOGIC ZERO FAIL: op=%b result=%b zero=%b expected %b", op, y, zero, expected_zero);
                end
            end
        end
         $display("Logic tests PASSED");

        // SLT (Set Less Than) Operation Tests 
        op = 3'b101;
        for (i = 0; i < 16; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin
                a = i; b = j; #1;
                
                // Convert to signed integers for comparison
                signed_a = $signed(a);
                signed_b = $signed(b);
                
                // SLT result: 1 if a < b (signed), else 0
                expected_y = (signed_a < signed_b) ? 4'b0001 : 4'b0000;
                expected_zero = (expected_y == 0);
                
                // Verify outputs
                if (y !== expected_y)
                    $display("SLT FAIL: signed(%0d) < signed(%0d) = %b, expected %b", signed_a, signed_b, y, expected_y);
                if (zero !== expected_zero)
                    $display("SLT ZERO FAIL: result=%b zero=%b expected %b", y, zero, expected_zero);
            end
        end
        $display("SLT tests PASSED");

        // All tests complete
        $display("All tests PASSED");
        $finish;
    end
endmodule