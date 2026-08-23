module self_reload_counter (
  input     wire          clk,
  input     wire          reset,
  input     wire          load_i,
  input     wire[3:0]     load_val_i,

  output    wire[3:0]     count_o
);

  reg [3:0] counter_val_reg ;
  reg [3:0] load_val_reg ;

  assign count_o      = counter_val_reg ;

  // Another appraoch to load the intial value of the counter asynchronosly.
  // assign load_val_reg = (reset == 1'b1) ? (4'b0) : ((load_i == 1'b1) ? load_val_i : load_val_reg) ;

  always_ff @( posedge clk, posedge reset ) begin
    if(reset) begin
      counter_val_reg <= 4'b0 ;
      load_val_reg    <= 4'b0 ;
    end else begin
      if (load_i) begin // Load counter synchronously 
        counter_val_reg <= load_val_i ;
        load_val_reg    <= load_val_i ;
      end else begin
        counter_val_reg <= (counter_val_reg == {4{1'b1}}) ? load_val_reg : (counter_val_reg + 1) ;
      end
    end
  end

endmodule