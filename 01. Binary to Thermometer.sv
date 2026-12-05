module bin_to_thermo #(
    parameter DIN_WIDTH = 8
) (
    input logic [DIN_WIDTH-1:0] din,
    output logic [2**DIN_WIDTH-1:0] dout
);
  // your code here
  /*
    Task: 
      Output dout as as 2^N bit thermometer representation
        - Set lowest m bits to 1 and remaining to 0
  */

  // while din < 
  always_comb begin
    dout = '0;
    for (int i = 0; i < din; i++) begin
      dout[i] = 1'b1;
    end
  end
  


endmodule
