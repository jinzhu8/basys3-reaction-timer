`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/25/2026 03:37:17 PM
// Design Name: 
// Module Name: random_number_generator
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


module random_number_generator (
    input logic clk,
    input logic rst, 			// Active high, resets LFSR to a non-zero seed
    input logic generate_num, 	// When high, generate the next number
    output logic [7:0] random_number
);

    // Implement the shift and XOR feedback.
    // Remember to initialize the register to a non-zero value!
    logic feedback_bit;
    always_ff @(posedge clk) begin
        if(rst) begin
            random_number <= 8'b0000_0001;
        end else if(generate_num) begin
        //shift left by 1: drop [7], move everything left, and put feedback bit at [0]
            random_number <= {random_number[6:0], feedback_bit};
        end
    end
    
    always_comb begin
        //calculate the feedback bit using XOR's (could put this in the always_ff block)
        feedback_bit = random_number[7] ^ random_number[5] ^ 
            random_number[4] ^ random_number[3];
    end
endmodule

