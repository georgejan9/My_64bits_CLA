`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/09/2026 04:25:18 PM
// Design Name: 
// Module Name: CLA_64bits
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


module CLA_64bits(
    input [ 63 : 0 ] g , p ,
    input Cin , 
    output [ 64 : 1] C ,
    output G , P
);
wire [3:0] G_w , P_W ;

//first 4 bits CLA
CLA_16bits_ML CLA_0 ( .g(g[15:0]) , .p(p[15:0]) , 
.Cin(Cin) , .C(C[15:1]) , .G(G_w[0]) , .P(P_W[0]));

//second 4 bits CLA
CLA_16bits_ML CLA_1 ( .g(g[31:16]) , .p(p[31:16]) , 
.Cin(C[16]) , .C(C[31:17]) , .G(G_w[1]) , .P(P_W[1]));

//third 4 bits CLA
CLA_16bits_ML CLA_2 ( .g(g[47:32]) , .p(p[47:32]) , 
.Cin(C[32]) , .C(C[47:33]) , .G(G_w[2]) , .P(P_W[2]));

//fourth 4 bits CLA
CLA_16bits_ML CLA_3 ( .g(g[63:48]) , .p(p[63:48]) , 
.Cin(C[48]) , .C(C[63:49]) , .G(G_w[3]) , .P(P_W[3]));

//last CLA
CLA_4bits CLA_LAST ( .g(G_w) , .p(P_W) , 
.Cin(Cin) , .C({C[64],C[48],C[32],C[16]}) , .G(G) , .P(P));


endmodule
