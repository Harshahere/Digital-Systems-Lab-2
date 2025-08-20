module Multiply_2in_Nbit_S #(parameter N = 4) (
    input signed [N-1:0] input_a, 
    input signed [N-1:0] input_b, 
    output signed [2*N-1:0] product 
);
    wire [N-1:0] partial_products[N-1:0];
    wire [2*N-1:0] pp_sum[N-1:0];
    
    genvar i, j;
    generate
        for (i = 0; i < N; i = i + 1) begin : i_loop
            for (j = 0; j < N; j = j + 1) begin : j_loop
                assign partial_products[i][j] = input_a[i] & input_b[j];
            end
        end
    endgenerate

    assign pp_sum[0] = { {(N){partial_products[0][N-1]}}, partial_products[0] }; 
    generate
        for (i = 1; i < N; i = i + 1) begin : sum_loop
            assign pp_sum[i] = pp_sum[i-1] + ({ {(N){partial_products[i][N-1]}}, partial_products[i] } << i);
        end
    endgenerate
    assign product = pp_sum[N-2] + ~({ {(N){partial_products[N-1][N-1]}}, partial_products[N-1] } << (N-1))+1;
endmodule
