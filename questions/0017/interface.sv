module parallel_to_serial (
  input     wire      clk,
  input     wire      reset,

  output    wire      empty_o,
  input     wire[3:0] parallel_i,

  output    wire      serial_o,
  output    wire      valid_o
);

  reg serial_reg, valid_reg, empty_reg ;
  reg [2:0] bit_indx ;
  reg [3:0] parallel_reg ;
  reg [4:0] shift2count_reg ; // counting 5 clock cycles by shifting on from lsb to msb output
  reg trigger_count_reg ;

  parameter COUNT_CYCLES = 4 ;

  assign serial_o = serial_reg ;
  assign valid_o  = valid_reg  ;
  assign empty_o  = empty_reg  ;


  `define METHOD_2_REG_SHIFTER
  // `define METHOD_1_COUNTER


  `ifdef METHOD_1_COUNTER
  always_ff @( posedge clk, posedge reset ) begin : shift_counter_seq
    if(reset) begin
      bit_indx     <= 3'b000 ;
    end else begin
      bit_indx <= (bit_indx == COUNT_CYCLES) ? 3'b000 : bit_indx + 1 ;
    end
  end


  always_ff @( posedge clk, posedge reset ) begin
    if(reset) begin
      serial_reg    <= 1'b0 ;
      valid_reg     <= 1'b0 ;
      empty_reg     <= 1'b1 ;
      parallel_reg  <= 4'b0 ;
    end else begin
      if ( bit_indx == COUNT_CYCLES ) begin
        parallel_reg  <= parallel_i ;
        serial_reg    <= 1'b0 ;
        valid_reg     <= 1'b0 ;
        empty_reg     <= 1'b1 ;
      end 
      else begin
        parallel_reg  <= {1'b0, parallel_reg[3:1]} ;
        serial_reg    <= parallel_reg[0] ;
        valid_reg     <= 1'b1 ;
        empty_reg     <= 1'b0 ;
      end 
    end
  end

`elsif METHOD_2_REG_SHIFTER
  // Counter by shifting bits to left
  always_ff @( posedge clk, posedge reset ) begin : shift_counter_seq
    if(reset) begin
      shift2count_reg   <= 5'b00001 ;
      serial_reg        <= 1'b0 ;
      valid_reg         <= 1'b0 ;
      empty_reg         <= 1'b1 ;
      parallel_reg      <= 4'b0 ;
    end else begin
      // Shifter for counting
      shift2count_reg = {shift2count_reg[3:0], shift2count_reg[4]} ; // Should be blocking assignement.
      
      if ( shift2count_reg[0] == 1'b1 ) begin
        parallel_reg  <= parallel_i ;
        serial_reg    <= 1'b0 ;
        valid_reg     <= 1'b0 ;
        empty_reg     <= 1'b1 ;
      end 
      else begin
        parallel_reg  <= {1'b0, parallel_reg[3:1]} ;
        serial_reg    <= parallel_reg[0] ;
        valid_reg     <= 1'b1 ;
        empty_reg     <= 1'b0 ;
      end 
    end
  end
`endif

endmodule