module vm16bit(product,a,b);
input [15:0]a,b;
output [31:0]product;
wire [15:0]p0,p1,p2,p3;
vm8bit m1(p0,a[7:0],b[7:0]);
vm8bit m2(p1,a[7:0],b[15:8]);
vm8bit m3(p2,a[15:8],b[7:0]);
vm8bit m4(p3,a[15:8],b[15:8]);
//giving inputs to carry save adders
wire [16:0]sum1,sum2;
wire c1,c2;
csa16bit csa1(sum1,c1,p1,p2,16'b0000000000000000,1'b0); 
csa16bit csa2(sum2,c1,sum1[15:0],{8'b00000000,p0[15:8]},{p3[7:0],8'b00000000},1'b0);
wire orresult;
assign orresult=sum1[16]|sum2[16];
///assigning product values 
assign product[7:0]=p0[7:0];
assign product[23:8]=sum2[15:0];
wire c3,c4,c5,c6,c7,c8,c9,c10;
ha add1(product[24],c3,p3[8],orresult);
ha add2(product[25],c4,p3[9],c3);
ha add3(product[26],c5,p3[10],c4);
ha add4(product[27],c6,p3[11],c5);
ha add5(product[28],c7,p3[12],c6);
ha add6(product[29],c8,p3[13],c7);
ha add7(product[30],c9,p3[14],c8);
ha add8(product[31],c10,p3[15],c9);
endmodule
