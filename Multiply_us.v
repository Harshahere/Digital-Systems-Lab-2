module Multiply_2in_Nbit_US #(parameter N = 4)(output_o, input_a, input_b);
    input [N-1:0] input_a, input_b;
    output [(2*N)-1:0] output_o;
    reg [(2*N)-1:0] product;
    integer i;
    
    always @(*) begin
        product = {(2*N){1'b0}};
        for(i = 0; i < N; i = i + 1) begin 
            if (input_b[i])
                product = product + (input_a << i);
        end
    end
    assign output_o = product;
endmodule
