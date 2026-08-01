module odd_counter (
  input     wire        clk,
  input     wire        reset,

  output    reg [7:0]  cnt_o
);

  always_ff @( posedge clk, posedge reset ) begin : odd_counter_seq
    if(reset) begin
      cnt_o <= 8'b1 ;
    end else begin
      cnt_o <= (cnt_o == 255) ? 8'b1 : cnt_o + 8'b10 ;
    end
  end

endmodule