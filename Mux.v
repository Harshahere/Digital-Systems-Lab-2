module mux8_1#(parameter N = 8)(o,in,s);
input [7:0]in;
input [2:0]s;
output o;
assign o = (s == 3'd0 ) ? in[0] :
             (s == 3'd1 ) ? in[1] :
             (s == 3'd2 ) ? in[2] :
             (s == 3'd3 ) ? in[3] :
             (s == 3'd4 ) ? in[4] :
             (s == 3'd5 ) ? in[5] :
             (s == 3'd6 ) ? in[6] :
             in[7];
endmodule
