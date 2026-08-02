module binary_to_gray_code #(
  parameter VEC_W = 4
)(
  input     wire[VEC_W-1:0] bin_i,
  output    wire[VEC_W-1:0] gray_o

);

  assign gray_o[VEC_W-1] = bin_i[VEC_W-1] ;

  genvar i ;
  generate
    for(i=0; i < VEC_W-1; i=i+1) begin
      assign gray_o[i] = bin_i[i] ^ bin_i[i+1] ;
    end
  endgenerate

endmodule