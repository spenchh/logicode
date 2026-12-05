module freq_divbyfrac #(
    parameter integer MUL2_DIV_CLK = 7,
    parameter integer MUL2_DIV_CLK_WIDTH = $clog2(MUL2_DIV_CLK)
) (
    input  logic rst_n,
    input  logic clk,
    output logic clk_div
);
  // your code here

  // counter that goes up to 7
  logic [MUL2_DIV_CLK_WIDTH-1:0] counter = '0;

  // Sequential logic
  always_ff @(posedge clk) begin
    // if active low reset all inputs
    if (!rst_n) begin
      counter = '0;
      clk_div = 1'b0;
    end else begin
      // if counter is 
      if (counter == 6) begin
        counter <= '0;
      end else
        counter <= counter + 1;
    end
  end
  // After counter = 3, clk_div goes low
  always_ff @(negedge clk) begin
    if (!rst_n) begin
      counter = '0;
      clk_div = 1'b0;
    end else begin
      // if counter is 
      if (counter == 6) begin
        counter <= '0;
      end else
        counter <= counter + 1;
    end
  end

  always_comb begin
    if (counter == 2) begin
      clk_div = 1'b1;
    end else begin
      if (counter == 5) 
      clk_div = 1'b0;
    end
  end
endmodule
