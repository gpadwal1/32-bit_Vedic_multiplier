module vm8bit(product,a,b);
input [7:0]a,b;
output [15:0]product;
wire [7:0]p0,p1,p2,p3;
vm4bit m1(p0,a[3:0],b[3:0]);
vm4bit m2(p1,a[3:0],b[7:4]);
vm4bit m3(p2,a[7:4],b[3:0]);
vm4bit m4(p3,a[7:4],b[7:4]);
wire [8:0]sum1,sum2;
wire c1,c2;
carrysaveadder8bit cs1(sum1,c1,p1,p2,8'b00000000,1'b0);
carrysaveadder8bit cs2(sum2,c2,sum1[7:0],{4'b0000,p0[7:4]},{p3[3:0],4'b0000},1'b0);
wire orresult;
assign orresult=sum1[8]|sum2[8];
assign product[3:0]=p0[3:0];
assign product[11:4]=sum2[7:0];
wire c3,c4,c5,c6;
ha add1(product[12],c3,p3[4],orresult);
ha add2(product[13],c4,p3[5],c3);
ha add3(product[14],c5,p3[6],c4);
ha add4(product[15],c6,p3[7],c5);
endmodule
//////////////
module carrysaveadder8bit(sum,cout,x,y,z,cin);
input [7:0]x,y,z;
input cin;
output [8:0]sum;
wire [7:0]sum1;
output cout;
wire [7:0]carry1,carry2;
assign sum1=x^y^z;
assign carry1=x&y |y&z |z&x;
fulladder  fa1(sum[0],carry2[0],sum1[0],1'b0,cin);
fulladder  fa2(sum[1],carry2[1],sum1[1],carry1[0],carry2[0]);
fulladder  fa3(sum[2],carry2[2],sum1[2],carry1[1],carry2[1]);
fulladder  fa4(sum[3],carry2[3],sum1[3],carry1[2],carry2[2]);
fulladder  fa5(sum[4],carry2[4],sum1[4],carry1[3],carry2[3]);
fulladder  fa6(sum[5],carry2[5],sum1[5],carry1[4],carry2[4]);
fulladder  fa7(sum[6],carry2[6],sum1[6],carry1[5],carry2[5]);
fulladder  fa8(sum[7],carry2[7],sum1[7],carry1[6],carry2[6]); 
fulladder  fa9(sum[8],cout,1'b0,carry1[7],carry2[7]);
endmodule
module fulladder(s,c,x,y,z);
input x,y,z;
output s,c;
assign s=x^y^z;
assign c=(x&y)|(y&z)|(z&x);
endmodule
/////////////
module ha(s,c,a,b);
input a,b;
output s,c;
assign s=a^b;
assign c=a&b;
endmodule
