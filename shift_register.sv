module shift_register #(
    parameter int WIDTH = 8
) (
    input  logic             clk,
    input  logic             rst_n,
    input  logic             load,
    input  logic             shift_en,
    input  logic             dir,         // 0: shift left, 1: shift right
    input  logic             serial_in,
    input  logic [WIDTH-1:0] parallel_in,
    output logic [WIDTH-1:0] q
);

    always_ff @(posedge clk) begin
        if (!rst_n) begin
            q <= '0;
        end else if (load) begin
            q <= parallel_in;
        end else if (shift_en) begin
            if (dir == 1'b0) begin
                q <= {q[WIDTH-2:0], serial_in};
            end else begin
                q <= {serial_in, q[WIDTH-1:1]};
            end
        end
    end

endmodule