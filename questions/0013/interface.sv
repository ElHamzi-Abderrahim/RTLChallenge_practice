module lfsr (
  input     wire      clk,
  input     wire      reset,

  output    wire[3:0] lfsr_o
);

  reg [3:0] lfsr_reg ;
  reg       feedback_reg ;

  assign lfsr_o       = lfsr_reg ;
  
  assign feedback_reg = lfsr_reg[3] ^ lfsr_reg[1] ;  

  always_ff @( posedge clk, posedge reset ) begin : lfsr_seq
    if (reset) begin
      lfsr_reg <= 4'b1110 ; // seed
    end else begin
      lfsr_reg <= {lfsr_reg[2:0], feedback_reg} ;
    end
  end

endmodule