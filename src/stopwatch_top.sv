`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/25/2026 07:14:19 PM
// Design Name: 
// Module Name: stopwatch_top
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


module stopwatch_top(
    input logic start_stop_btn,
    input logic clk, //100 MHz
    input logic rst, //active high
    output logic [3:0] an,
    output logic [6:0] seg,
    output logic go //led
    );
    
    // State encodings and variables 
	typedef enum logic [1:0] {RESET, SET, GO, SCORE} statetype;
	statetype state, next_state;
	
	logic [7:0] random_num;
	logic gen_num;
	logic [$clog2(10000)-1:0] time_passed;
	logic watch_start;
	logic [6:0] display [3:0];
	
	//module instantiations
    stopwatch stopwatch0(
        .clk(clk),
        .rst(rst),
        .start_watch(watch_start),
        .elapsed_time(time_passed)
    ); //get time passed
    binary_to_ssd convert(
        .binary_in(time_passed),
        .display_out(display)
    ); //get digits of time passed
    basys_ssd print(
        .clk(clk),
        .rst(rst),
        .ssd_in(display),
        .an(an),
        .seg(seg)
    ); //display the digits
    random_number_generator delay(
        .clk(clk),
        .rst(rst),
        .generate_num(gen_num),
        .random_number(random_num)
    ); //generate delay value
    
    
    //delay counter: the wait ends when it reaches random_num * about 10.5 ms
    //random_num does not change during SET b/c gen_num is only high in RESET
    //technically SV has functions that can "wait" as well but it's only for 
    //simulation, not actual hardware
    logic [27:0] delay_counter;
    
    always_ff @(posedge clk) begin
        if (rst || state == RESET) delay_counter <= '0;
        else if(state == SET) delay_counter <= delay_counter + 1;
    end
    
	
	// State register
	always_ff @(posedge clk) begin
		if(rst) state <= RESET;
             else state <= next_state;
	end
	
	// Next state logic
	always_comb begin
             next_state = state;
		case (state)
	           RESET:
	               if(start_stop_btn) next_state = SET;
	           SET:
	               if(delay_counter >= {random_num, 20'b0}) next_state = GO;
	           GO:
	               if(start_stop_btn) next_state = SCORE;
	           SCORE: next_state = SCORE;
	           default:
	               next_state = RESET;
		endcase
	end
	
	// Output logic
	always_comb begin
	   gen_num = 1'b0;
       watch_start = 1'b0;
       go = 1'b0;
	   case(state)
	       RESET:
	           gen_num = 1'b1;
           GO: begin
               watch_start = 1'b1;
               go = 1'b1;
           end
       endcase    
	end
    
endmodule


