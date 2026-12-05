  module fixed_point_adder #(
    parameter Q = 15,
    parameter N = 32
) (
    input  logic [N-1:0] a,
    input  logic [N-1:0] b,
    output logic [N-1:0] c
);
  // your code here

  // Step 1: figure out sign bit
  logic sign1;
  logic sign2;
  logic [N-2:0] mag1;
  logic [N-2:0] mag2;

  assign sign1 = a[N-1];
  assign sign2 = b[N-1];
  assign mag1 = a[N-2:0];
  assign mag2 = b[N-2:0];
  // Step 2: compare sign bit + mag
  logic sign;
  assign sign = mag2 > mag1 ? sign2 : sign1;
  always_comb begin
    
    if (sign1 == sign2) begin
      c = {sign1, mag1+mag2};
    end else begin
      if (mag1 == mag2) begin
        c = '0;
      end else 
      if (mag1 < mag2) begin
        c = {sign, mag2-mag1};
      end else
      begin
        c = {sign, mag1-mag2};
      end
    end

  end


  // Step 3: perform addition
    // subtraction = 2's complement
  // Step 4: preserve sign bit
endmodule
