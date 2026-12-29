`timescale 1ns/1ps

module shift_register_tb;
    localparam int WIDTH = 8;

    logic             clk;
    logic             rst_n;
    logic             load;
    logic             shift_en;
    logic             dir;
    logic             serial_in;
    logic [WIDTH-1:0] parallel_in;
    logic [WIDTH-1:0] q;

    shift_register #(.WIDTH(WIDTH)) dut (
        .clk(clk),
        .rst_n(rst_n),
        .load(load),
        .shift_en(shift_en),
        .dir(dir),
        .serial_in(serial_in),
        .parallel_in(parallel_in),
        .q(q)
    );

    always #5 clk = ~clk;

    task automatic step_check(
        input logic [WIDTH-1:0] expected,
        input string msg
    );
        @(posedge clk);
        #1;
        if (q !== expected) begin
            $display("FAIL: %s | got=%b expected=%b", msg, q, expected);
            $fatal(1);
        end else begin
            $display("PASS: %s | q=%b", msg, q);
        end
    endtask

    initial begin
        $dumpfile("shift_reg.vcd");
        $dumpvars(0, shift_register_tb);

        clk = 0;
        rst_n = 0;
        load = 0;
        shift_en = 0;
        dir = 0;
        serial_in = 0;
        parallel_in = '0;

        step_check(8'b0000_0000, "reset");

        rst_n = 1;
        load = 1;
        parallel_in = 8'b1010_0101;
        step_check(8'b1010_0101, "parallel load");

        load = 0;
        shift_en = 1;
        dir = 0; // left
        serial_in = 1;
        step_check(8'b0100_1011, "shift left 1");

        dir = 1; // right
        serial_in = 0;
        step_check(8'b0010_0101, "shift right 1");

        shift_en = 0;
        step_check(8'b0010_0101, "hold state");

        $display("ALL SHIFT REGISTER TESTS PASSED!");
        $finish;
    end
endmodule