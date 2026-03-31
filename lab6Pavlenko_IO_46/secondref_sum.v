module ref_sum_8bit (Ain, Bin, Ci, Sout, Co);
    input [7:0] Ain, Bin;
    input Ci;
    output [7:0] Sout;
    output Co;
    reg [8:0] S;

    always @(Ain, Bin, Ci)
        S = Ain + Bin + Ci;

    assign Sout = S[7:0];
    assign Co = S[8];
endmodule
