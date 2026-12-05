module dot_prod (
    input logic [7:0] din,
    input logic clk,
    input logic resetn,
    output logic [17:0] dout,
    output logic run
);
  // your code here
  logic [2:0] counter;
  logic [23:0] a;
  logic [15:0] b;


  always_ff @(posedge clk) begin
    if (!resetn) begin
      counter <= 0;
      a <= 0;
      b <= 0;
      dout <= 0;
      run <= 1;
    end else begin

      run <= 0;
      case (counter)
        3'd0 : begin
          a[7:0] <= din;
          counter <= 3'd1;
        end

        3'd1 : begin
          a[15:8] <= din;
          counter <= 3'd2;
        end

        3'd2 : begin
          a[23:16] <= din;
          counter <= 3'd3;
        end

        3'd3 : begin
          b[7:0] <= din;
          counter <= 3'd4;
        end

        3'd4 : begin
          b[15:8] <= din;
          counter <= 3'd5;

        end

        3'd5 : begin
          run <= 1'b1;
          dout <= (a[7:0] * b[7:0]) + (a[15:8] * b[15:8]) + (a[23:16] * din);
          counter <= 0;
        end
      endcase
    end


  end


endmodule
