module clock_divider #(
    parameter DIVISOR = 100_000 //100,000,000 / 1,000
) (
    input logic clk_in,    // Input clock (100 MHz)
    input logic rst,       // Active high reset
    output logic clk_out   // Output clock
);

    // Your counter logic here
    logic [$clog2(DIVISOR/2)-1:0] count; //counts from 0 to 49,999

    always_ff @(posedge clk_in) begin
	if (rst) begin
          count <= '0; //count = 0 
          clk_out <= 1'b0; //clk_out = 0

	end else if(count == (DIVISOR/2) -1) begin 

          count <= '0; //count = 0 to reset after achieving 49,999
          clk_out <= ~clk_out; //clk_out changes from 0 to 1 or 1 to 0 every 0.5 ms

       end else count <= count + 1; //count increases by 1
    end 

endmodule
