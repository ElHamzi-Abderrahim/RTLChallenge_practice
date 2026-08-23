module priority_arbiter #(
  parameter NUM_PORTS = 4
)(
    input       wire[NUM_PORTS-1:0] req_i,
    output      wire[NUM_PORTS-1:0] gnt_o   // One-hot grant signal
);

  logic [NUM_PORTS-1:0] gnt_s;

  assign gnt_o = gnt_s ;
  assign gnt_s[0] = req_i[0] ;
  
  genvar i ;
  
  generate
    for(i = 1 ; i<NUM_PORTS; i++) begin
      assign gnt_s[i]  = req_i[i] & ~|gnt_s[i-1:0] ;
    end  
  endgenerate

endmodule