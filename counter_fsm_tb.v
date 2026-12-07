`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/28/2023 01:35:20 PM
// Design Name: 
// Module Name: le9_tb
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

module test;
  reg en,clk,reset;
  reg [7:0] termcnt1;
  reg [7:0] termcnt2;
  wire pulse1;
  wire pulse2;
  wire [7:0] cnt1;
  wire [7:0] cnt2;
    
  // Instantiate design under test
  state_cntr U1(.en(en), .clk(clk), .reset(reset), .pulse(pulse1), .termcnt(termcnt1), .cnt(cnt1));
  state_cntr U2(.en(pulse1), .clk(clk), .reset(reset), .pulse(pulse2), .termcnt(termcnt2), .cnt(cnt2));
    initial begin
    en = 0; //initalized en
    reset = 0; //initalized reset
    clk = 0; //initalized clk
    termcnt1 = 8'd9; //ones counts up to 9
    termcnt2 = 8'd3; //tens counts up to 3
    #2
    reset = 1; //turn everything off
    #2 
    reset = 0; //turn everything on
    #6
    en = 1; //start counting
    #800 // let the counter count
    $finish;
    //$display("Value of c in hex is %h", c);
    //$display("Parity of c is %b", parity);
  end
  
  always begin
    #10
    clk = ~clk; //have the clock switch signals every 10 ps
  end
  
endmodule