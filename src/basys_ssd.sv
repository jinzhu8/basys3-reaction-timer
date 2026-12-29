`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/17/2026 04:33:01 PM
// Design Name: 
// Module Name: basys_ssd
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

//purely a display driver: takes four pre-encoded segment patterns and 
//flashes them one slot at a time so fast your eyes see all four at once
module basys_ssd(
    input logic clk, 					// 100MHz system clock
    input logic rst, 					// Active high reset
    input logic [6:0] ssd_in [3:0], 	// The four digits to display
    output logic [3:0] an, 				// Which display to drive
    output logic [6:0] seg 				// The number to display
);

// 1. Declare a wire/logic for the 1kHz clock signal AND one that acts as the selector for a 
// multiplexer that switches between the four digits on every tick of new_clk b/c it can only
// change one digit at a time
    logic new_clk;
    logic [1:0] dig_select;
    
    // instantiate the clock_divider module.
    clock_divider div(
        .clk_in(clk),
        .rst(rst),
        .clk_out(new_clk)
    );  
    
    //Because dig_select is declared as a 2-bit variable (logic [1:0]), 
    //binary addition naturally rolls back over to 00 after 11
    always_ff @(posedge new_clk or posedge rst) begin
        if(rst) dig_select <= 2'd0;
        else dig_select <= dig_select + 2'd1;
    end
    
    always_comb begin
        case(dig_select)
            2'b00: begin
                an = 4'b1110;
                seg = ssd_in[0];
            end
            2'b01: begin
                an = 4'b1101;
                seg = ssd_in[1];
            end
            2'b10: begin
                an = 4'b1011;
                seg = ssd_in[2];
            end
            2'b11: begin
                an = 4'b0111;
                seg = ssd_in[3];
            end
        endcase
    end

endmodule

