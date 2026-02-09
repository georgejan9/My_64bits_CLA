`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/09/2026 03:25:09 PM
// Design Name: 
// Module Name: SUM_logic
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


module SUM_logic #(parameter bits = 64)(
    input [ bits - 1 : 0 ] C , p ,
    output [ bits - 1 : 0 ] SUM
    );
    
    assign SUM = C ^ p ;
endmodule
