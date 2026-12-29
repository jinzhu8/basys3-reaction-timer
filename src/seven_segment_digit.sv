`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/16/2026 04:58:38 PM
// Design Name: 
// Module Name: seven_segment_digit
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

//turns the given binary value of a digit into segment display bits that display that digit (active low)
module seven_segment_digit(
        input logic [3:0] digit,
        output logic [6:0] display_bits //Active low
    );
            always_comb begin
            case(digit)
                4'd0: display_bits = 7'b100_0000;
                4'd1: display_bits = 7'b111_1001;
                4'd2: display_bits = 7'b010_0100;
                4'd3: display_bits = 7'b011_0000;
                4'd4: display_bits = 7'b001_1001;
                4'd5: display_bits = 7'b001_0010;
                4'd6: display_bits = 7'b000_0010;
                4'd7: display_bits = 7'b111_1000;
                4'd8: display_bits = 7'b000_0000;
                4'd9: display_bits = 7'b001_0000;
                default: display_bits = 7'b111_1111;
            
            endcase
        end
    
endmodule









