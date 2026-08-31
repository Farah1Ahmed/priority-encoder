`timescale 1ns / 1ps

module tb_parametric_priority_encoder();

    parameter IN_WIDTH  = 16;
    parameter OUT_WIDTH = 4;

    reg  [IN_WIDTH-1:0]  tb_in;
    wire [OUT_WIDTH-1:0] tb_out;
    wire                 tb_valid;


    parametric_priority_encoder #(
        .INPUT_WIDTH(IN_WIDTH),
        .OUTPUT_WIDTH(OUT_WIDTH)
    ) uut (
        .in(tb_in),
        .out(tb_out),
        .valid(tb_valid)
    );

    initial begin
         tb_in = 16'h0000;
        #10;
        if (tb_valid == 1'b0) begin
            $display("[SUCCESS] Test 1 Passed: Input = 0000, Valid is Correctly 0");
        end else begin
            $display("[ERROR]   Test 1 FAILED: Valid should be 0!");
        end
        
       
        tb_in = 16'h0001;
        #10;
        if (tb_out == 4'd0 && tb_valid == 1'b1) begin
            $display("[SUCCESS] Test 2 Passed: Input = 0001, Out = %0d, Valid = 1", tb_out);
        end else begin
            $display("[ERROR]   Test 2 FAILED: Expected Out = 0, Got = %0d", tb_out);
        end

      
        tb_in = 16'h0010;
        #10;
        if (tb_out == 4'd4 && tb_valid == 1'b1) begin
            $display("[SUCCESS] Test 3 Passed: Input = 0010, Out = %0d, Valid = 1", tb_out);
        end else begin
            $display("[ERROR]   Test 3 FAILED: Expected Out = 4, Got = %0d", tb_out);
        end

       
        tb_in = 16'h8001; 
        #10;
        if (tb_out == 4'd15 && tb_valid == 1'b1) begin
            $display("[SUCCESS] Test 4 Passed: Input = 8001 (Priority Test), Out = %0d, Valid = 1", tb_out);
        end else begin
            $display("[ERROR]   Test 4 FAILED: Expected Out = 15, Got = %0d", tb_out);
        end

      
        #10;
        if (tb_out == 4'd8 && tb_valid == 1'b1) begin
            $display("[SUCCESS] Test 5 Passed: Input = 0124 (Multi-bit Test), Out = %0d, Valid = 1", tb_out);
        end else begin
            $display("[ERROR]   Test 5 FAILED: Expected Out = 8, Got = %0d", tb_out);
        end

       
        $finish;
    end

endmodule
