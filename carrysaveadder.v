module carrysaveadder(sum,carry,x,y,z);
input [3:0] x,y,z;
output [3:0] sum;
output [4:0]carry;
assign sum= x ^ y ^ z;
assign carry=(x&y) | (y&z) | (z&x);
endmodule
