`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/10/2026 11:27:31 PM
// Design Name: 
// Module Name: displayEncoder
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


module binary_to_ssd(
        input logic [$clog2(10000)-1:0] binary_in,	// Up to 9999
        output logic [6:0] display_out [3:0] 

    );
        //for each of the 4 seven segment digits on a basys3 board, instantiate a module with the correct decimal digit
        //of the input binary number, so that digit alone can be displayed correctly on the board
        seven_segment_digit digit3 (
        .digit(4'((binary_in/1000) % 10)),
        .display_bits(display_out[3])
        );
        
        seven_segment_digit digit2 (
        .digit(4'((binary_in/100) % 10)),
        .display_bits(display_out[2])
        );
        
        seven_segment_digit digit1 (
        .digit(4'((binary_in/10) % 10)),
        .display_bits(display_out[1])
        );
        
        seven_segment_digit digit0 (
        .digit(4'(binary_in % 10)),
        .display_bits(display_out[0])
        );
        
endmodule
