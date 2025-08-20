module Top_assign2 #(parameter N = 4, Ls = 3)(input [N-1:0] a, b, d, input [Ls-1:0] s, output [2*N-1:0] c);
    wire [2*N-1:0] y [7:0];
    wire k_add = 0;
    wire k_sub = 1;

    wire [N:0] add_result;
    Adder_2in_Nbit #(N) DUT1 (.A(a), .B(b), .k(k_add), .S(add_result));
    assign y[0] = {{(N-1){add_result[N]}}, add_result};

    wire [N:0] sub_result;
    Adder_2in_Nbit #(N) DUT2 (.A(a), .B(b), .k(k_sub), .S(sub_result));
    assign y[1] = {{(N-1){sub_result[N]}}, sub_result};

    wire g, l;
    OG_Nbit_comparator #(N) DUT3 (.A(a), .B(b), .G(g), .L(l));
    assign y[2] = {{(2*N-1){1'b0}}, g}; // Greater than
    assign y[3] = {{(2*N-1){1'b0}}, l}; // Less than

    wire [(2*N)-1:0] multiply_result_us;
    Multiply_2in_Nbit_US #(N) DUT4 (.input_a(a), .input_b(b), .output_o(multiply_result_us));
    assign y[4] = multiply_result_us; // Unsigned multiplication

    wire [(2*N)-1:0] multiply_result_s;
    Multiply_2in_Nbit_S #(N) DUT5 (.input_a(a), .input_b(b), .product(multiply_result_s));
    assign y[5] = multiply_result_s; // Signed multiplication

    wire [(2*N)-1:0] operations_result;
    Operations_3in_Nbit #(N) DUT6 (.input_a(a), .input_b(b), .input_d(d), .output_o(operations_result));
    assign y[6] = operations_result; // Operations result

    // Mux to select from the outputs based on the selection signal
    genvar i;
    generate
        for (i = 0; i < 2*N; i = i + 1) begin : mux_gen
            mux8_1 #(2*N) MUX (.o(c[i]), .in({y[6][i], y[5][i], y[4][i], y[3][i], y[2][i], y[1][i], y[0][i]}), .s(s));
        end
    endgenerate
endmodule