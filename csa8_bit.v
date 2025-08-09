module csa8bit(sum,cout,a,b,cin); 
input [7:0]a,b;
input cin;
output [7:0]sum;
output cout;
wire carryselect;
wire  cout0,cout1;
wire [3:0] sum0,sum1;
wire c0,c1; 
//calcuating sum for 4Lsb bits
adder4b fa4b(carryselect,sum[3:0],a[3:0],b[3:0],cin);
///carry of first 4bit is c0arryselect now
adder4b forc0(c0,sum0,a[7:4],b[7:4],1'b0);
adder4b forc1(c1,sum1,a[7:4],b[7:4],1'b1);
///selecting MSB sum of 4bits according to carryselect bit using mux
mux s4(sum[4],carryselect,sum0[0],sum1[0]);
mux s5(sum[5],carryselect,sum0[1],sum1[1]);
mux s6(sum[6],carryselect,sum0[2],sum1[2]);
mux s7(sum[7],carryselect,sum0[3],sum1[3]);
mux c(cout,carryselect,c0,c1);
endmodule
////////////////
module adder(c,s,x,y,z);
input x,y,z;
output s,c;
assign s=x^y^z;
assign c=(x&y)|(y&z)|(z&x);
endmodule
////instatiating full adder to design 4 bit adder
module adder4b(c,s,x,y,z);
input [3:0] x,y;
input z;
output [3:0]s;
output c;
wire c1,c2,c3;
adder fa0(c1,s[0],x[0],y[0],z);
adder fa1(c2,s[1],x[1],y[1],c1);
adder fa2(c3,s[2],x[2],y[2],c2);
adder fa3(c,s[3],x[3],y[3],c3);
endmodule
//////
module mux(y,s,a,b);
input s,a,b;
output y;
assign y=(~s&a)|(s&b);
endmodule
