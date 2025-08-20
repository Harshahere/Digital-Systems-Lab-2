module OG_Nbit_comparator #(parameter N = 4) (
    input [N-1:0] A, B, 
    output G, L
);
    wire [N-1:0] g, l;             
    wire [N-1:0] G_out, L_out;

    genvar i;
    generate 
        for (i = 0; i < N; i = i + 1) begin : loop_one
            assign g[i] = (A[i] & ~B[i]); // A[i] > B[i]
            assign l[i] = (~A[i] & B[i]); // A[i] < B[i]
        end
    endgenerate

    // Initial conditions for comparison outputs
    assign G_out[0] = 0;
    assign L_out[0] = 0;

    generate
        for (i = 0; i < N-1; i = i + 1) begin : loop_two
            assign G_out[i+1] = g[i] | (G_out[i] & ~l[i]);
            assign L_out[i+1] = l[i] | (L_out[i] & ~g[i]);
        end
    endgenerate

    assign G = G_out[N-1];  
    assign L = L_out[N-1];

endmodule
