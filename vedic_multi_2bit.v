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
////
module testbenchb;
reg [1:0] a,b;
wire [3:0]p;
vedicmultiplier2bit dut(p,a,b);
initial begin 
#10;a=2;
b=3;
#10; a=1;b=1;#10;
#10; a=1;b=2;#10;
#10; a=1;b=0;#10;#10; a=3;b=3;#10;
#10; a=3;b=1;#10;
#10; a=3;b=0;#10;

$finish;
end 
endmodule
/////////
module halfadder(sum,carry,a,b);
input a,b;
output sum,carry;
assign sum=a^b;
assign carry=a&b;
endmodule
