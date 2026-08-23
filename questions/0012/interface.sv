module shift_register(
  input     wire        clk,
  input     wire        reset,
  input     wire        x_i,      // Serial input

  output    wire[3:0]   sr_o
);

  reg [3:0] rs_reg ;
  
  assign sr_o = rs_reg ;

  always_ff @( posedge clk, posedge reset ) begin : shift_reg_seq
    if (reset) begin
      rs_reg <= 4'b0 ;
    end else begin
      rs_reg <= {rs_reg[2:0], x_i} ;
    end
  end

endmodule