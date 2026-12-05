module seq_detector (
    input  logic clk,
    input  logic resetn,
    input  logic din,
    output logic dout
);
  // your code here
  logic prev_2;
  logic prev;
  logic curr;

  always_ff @(posedge clk) begin
    if (!resetn) begin
      prev_2 <= 0;
      prev   <= 0;
      curr   <= 0;
    end else begin
      prev_2 <= prev;
      prev   <= curr;
      curr   <= din;
      if ({prev_2, prev, curr, din} == 4'b1010)
        dout <= 1;
      else
        dout <= 0;
  end
  end
endmodule
