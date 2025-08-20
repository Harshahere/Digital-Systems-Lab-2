
module Operations_3in_Nbit #(parameter N=4)(output_o, input_a, input_b, input_d);
    input [N-1:0] input_a, input_b, input_d;
    output [(2*N)-1:0] output_o;
    wire [(2*N)-1:0] temp;
    wire [(2*N)-1:0] extended_d;
    wire kin;
    
    assign kin = 0;
    assign extended_d = {{(N){input_d[N-1]}}, input_d};

    Multiply_2in_Nbit_S #(N) Multiply_inst(.product(temp), .input_a(input_a), .input_b(input_b));
    Adder_2in_Nbit #(2*N) Adder_inst(.A(temp), .B(extended_d), .S(output_o), .k(kin));
endmodule