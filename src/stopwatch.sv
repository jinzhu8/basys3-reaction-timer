`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/16/2026 04:23:42 PM
// Design Name: 
// Module Name: stopwatch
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


module stopwatch (
    input logic clk,         // System clock (100MHz)
    input logic rst,         // Active high reset
    input logic start_watch, // When high, the watch counts
    output logic [$clog2(10000)-1:0] elapsed_time // Time in ms (needs to hold up to 9999)
);

    // Your logic here:
    // 1. Declare a wire/logic for the 1kHz clock signal.
    logic new_clk;
    // 2. Instantiate your clock_divider module.
    clock_divider div(
        .clk_in(clk),
        .rst(rst),
        .clk_out(new_clk)
    );
    // 3. On the rising edge of your new 1kHz clock,
    //    if start_watch is high, increment elapsed_time.
    // 4. The counter should reset to 0 with rst.
    always_ff @(posedge new_clk or posedge rst) begin
        if(rst) elapsed_time <= '0;
    
        else if(start_watch) 
            if (elapsed_time == 'd9999) elapsed_time <= '0;
            else elapsed_time <= elapsed_time + 'd1;
    end
    
endmodule
