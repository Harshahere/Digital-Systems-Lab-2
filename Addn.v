module Adder_2in_Nbit #(parameter N=4)(A, B, k, S);
    input [N-1:0] A, B; // N-bit inputs
    input k; 
    output [N:0] S; // N+1-bit output 

    wire [N+1:0] C; // N+1 bits 
    wire [N:0] A_ext, B_ext;
    wire [N:0] B_mod;

    assign A_ext = {A[N-1], A};
    assign B_ext = {B[N-1], B};
    assign B_mod = k ? ~B_ext : B_ext; // XOR with k

    assign C[0] = k;

    genvar i; 
    generate 
        for (i = 0; i < N+1; i=i+1) begin : FA_loop
            FA_2in_Nbit uut (.input_a(A_ext[i]), .input_b(B_mod[i]), .carry_in(C[i]), .sum(S[i]), .carry_out(C[i+1])); 
        end
    endgenerate
endmodule