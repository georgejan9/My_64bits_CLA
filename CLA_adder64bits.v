`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/09/2026 04:37:07 PM
// Design Name: 
// Module Name: CLA_adder64bits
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


module CLA_adder64bits(
    input [63 : 0] A , B ,
    input Cin , 
    output [63 : 0] SUM ,
    output Cout
    );
wire [63:0] g,p;
wire [63:1] C;
GP_Logic #(.bits(64)) GP_logic (.X(A) ,.Y(B) ,.g(g) ,.p(p));    
CLA_64bits CLA64(.g(g) ,.p(p) ,.Cin(Cin) ,.C({Cout,C}) ,.G() ,.P());
SUM_logic #(.bits(64))SUM_logic (.C({C,Cin}) , .p(p) ,.SUM(SUM));
endmodule
