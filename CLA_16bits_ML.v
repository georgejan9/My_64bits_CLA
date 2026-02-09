`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/09/2026 04:07:02 PM
// Design Name: 
// Module Name: CLA_16bits_ML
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


module CLA_16bits_ML(
    input [ 15 : 0 ] g , p ,
    input Cin , 
    output [ 16 : 1] C ,
    output G , P
    );
wire [3:0] G_w , P_W ;

//first 4 bits CLA
CLA_4bits CLA_0 ( .g(g[3:0]) , .p(p[3:0]) , 
.Cin(Cin) , .C(C[3:1]) , .G(G_w[0]) , .P(P_W[0]));

//second 4 bits CLA
CLA_4bits CLA_1 ( .g(g[7:4]) , .p(p[7:4]) , 
.Cin(C[4]) , .C(C[7:5]) , .G(G_w[1]) , .P(P_W[1]));

//third 4 bits CLA
CLA_4bits CLA_2 ( .g(g[11:8]) , .p(p[11:8]) , 
.Cin(C[8]) , .C(C[11:9]) , .G(G_w[2]) , .P(P_W[2]));

//fourth 4 bits CLA
CLA_4bits CLA_3 ( .g(g[15:12]) , .p(p[15:12]) , 
.Cin(C[12]) , .C(C[15:13]) , .G(G_w[3]) , .P(P_W[3]));

//last CLA
CLA_4bits CLA_LAST ( .g(G_w) , .p(P_W) , 
.Cin(Cin) , .C({C[16],C[12],C[8],C[4]}) , .G(G) , .P(P));


endmodule
