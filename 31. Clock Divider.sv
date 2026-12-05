  module divide_by_evens_clock (
    input  logic clk,
    input  logic resetn,
    output logic div2,
    output logic div4,
    output logic div6
);
  // your code here
  logic       count4;
  logic [1:0] count6;


  always_ff @(posedge clk) begin

    if (!resetn) begin
      div2   <= 1'b0;
      div4   <= 1'b0;
      div6   <= 1'b0;

      
      count4 <= 1'b1;
      count6 <= 2'b10;

    end else begin
      
      div2 <= ~div2;

      if (count4 == 1'b1) begin
        div4   <= ~div4;
        count4 <= 1'b0;
      end else begin
        count4 <= count4 + 1'b1;
      end

      if (count6 == 2'b10) begin
        div6   <= ~div6;
        count6 <= 2'b00;
      end else begin
        count6 <= count6 + 2'b01;
      end

    end

      




  end
endmodule
