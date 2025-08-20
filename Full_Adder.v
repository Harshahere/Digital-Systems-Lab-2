module FA_2in_Nbit(sum, carry_out, input_a, input_b, carry_in);
    input input_a, input_b, carry_in;
    output sum, carry_out;
    wire [2:0] temp;
    
    HA_2in_Nbit HA1 (.sum(temp[0]), .carry(temp[1]), .input_a(input_a), .input_b(input_b));
    HA_2in_Nbit HA2 (.sum(sum), .carry(temp[2]), .input_a(temp[0]), .input_b(carry_in));
    Or_2in_Nbit0 Or1(carry_out, temp[1], temp[2]);
endmodule
