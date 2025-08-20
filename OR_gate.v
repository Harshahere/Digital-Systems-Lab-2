module Or_2in_Nbit0#(parameter N=4)(c,a,b);
input [N-1:0]a,b;
output [N-1:0]c;
assign c = a|b;
endmodule