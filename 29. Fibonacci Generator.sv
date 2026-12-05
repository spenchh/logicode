module fib_gen #(
    parameter int DATA_WIDTH = 32
) (
    input  logic                  clk,
    input  logic                  resetn,
    output logic [DATA_WIDTH-1:0] fib
);
  // your code here
  logic [DATA_WIDTH-1:0] prev;

  always_ff @(posedge clk) begin
    if (!resetn) begin
      prev <= '0;
      fib <= 'd1;
    end else begin
      fib <= fib + prev;
      prev <= fib;
    end

  end

endmodule
