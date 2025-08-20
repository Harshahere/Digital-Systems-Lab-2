module HA_2in_Nbit(sum, carry, input_a, input_b);
    input input_a, input_b;
    output sum, carry;
    assign sum = input_a ^ input_b;
    assign carry = input_a & input_b;
endmodule
