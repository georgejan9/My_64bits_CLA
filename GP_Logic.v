`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/09/2026 03:15:50 PM
// Design Name: 
// Module Name: GP_Logic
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


module  GP_Logic # (parameter bits = 64)(
    input [bits - 1:0] X , Y ,
    output[bits - 1:0] g , p
    );
    assign g = X & Y ;
    assign p = X ^ Y ;
endmodule
