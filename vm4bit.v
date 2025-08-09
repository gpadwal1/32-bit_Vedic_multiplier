module vm4bit(product,a,b);
input [3:0] a,b;
output [7:0]product;
wire [3:0]p0,p1,p2,p3;
wire [4:0]sum1,sum2;
wire c1,c2,orresult;
vedicmultiplier2bit m1(p0,a[1:0],b[1:0]);
vedicmultiplier2bit m2(p1,a[1:0],b[3:2]);
vedicmultiplier2bit m3(p2,b[1:0],a[3:2]);
vedicmultiplier2bit m4(p3,a[3:2],b[3:2]);
//partially product terms are completed according to block diagram ie;4 two bit multiplier outputs are obtained
//adding cross products and 4'b0000 with carry save adder according to diagram
carrysaveadder cs1(sum1,c1,p1,p2,4'b0000,1'b0);
//csa2 is used to compute further sum of obtained sum1,msb 2bits of p0,lsb two bits of p3
carrysaveadder cs2(sum2,c2,sum1[3:0],{2'b00,p0[3:2]},{p3[1:0],2'b00},1'b0);
//doing or operation for carry and carry2 obtained from carry sav eadders
or(orresult,sum1[4],sum2[4]);//here we used carry bits as msb of sum1 and sum2 because the csa sum is max of 5bits but we used only 4bits so we use the left over bits for or result
//assign product values upto 5
assign product[1:0]=p0[1:0];
assign product[5:2]=sum2[3:0];
//adding or result with 2msb bits of the p3 and obtainig result of product terms 6 and 7 as follows
xor(product[6],orresult,p3[2]);
wire c3;
and(c3,orresult,p3[2]);
xor(product[7],c3,p3[3]);
endmodule
/////////////////////////////////
module vedicmultiplier2bit(p,a,b);
input [1:0] a,b;
output [3:0]p;
wire carry1,mul1,mul2,mul3;
assign p[0]=a[0]&b[0];
assign mul1=a[1]&b[1];
assign mul2=a[1]&b[0];
assign mul3=a[0]&b[1];
halfadder ha1(p[1],carry1,mul2,mul3);
halfadder ha2(p[2],p[3],mul1,carry1);
endmodule
/////
module halfadder(sum,carry,a,b);
input a,b;
output sum,carry;
assign sum=a^b;
assign carry=a&b;
endmodule
////////////////////////////////////////
module carrysaveadder(sum,cout,x,y,z,cin);
input [3:0] x,y,z;
input cin;
output [4:0] sum;
output cout;
wire [3:0]sum1;
wire [3:0]carry;
wire [3:0]c1;
assign sum1= x ^ y ^ z;
assign carry=(x&y) | (y&z) | (z&x);
adder  fa1(sum[0],c1[0],sum1[0],cin,1'b0);
adder  fa2(sum[1],c1[1],sum1[1],carry[0],c1[0]);
adder  fa3(sum[2],c1[2],sum1[2],carry[1],c1[1]);
adder  fa4(sum[3],c1[3],sum1[3],carry[2],c1[2]);
adder  fa5(sum[4],cout,1'b0,carry[3],c1[3]);
endmodule
/////////
module adder(s,c,x,y,z);
input x,y,z;
output s,c;
assign s=x^y^z;
assign c=(x&y)|(y&z)|(z&x);
endmodule
