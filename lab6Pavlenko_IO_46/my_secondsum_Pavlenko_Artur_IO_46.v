module my_sum_8bit (Ain, Bin, Ci, Sout, Co);
    input [7:0] Ain, Bin;
    input Ci;
    output [7:0] Sout;
    output Co;
    wire [7:0] C;

    bitsum_8bit sum1(Ain[0], Bin[0], Sout[0], Ci,   C[0]);
    bitsum_8bit sum2(Ain[1], Bin[1], Sout[1], C[0], C[1]);
    bitsum_8bit sum3(Ain[2], Bin[2], Sout[2], C[1], C[2]);
    bitsum_8bit sum4(Ain[3], Bin[3], Sout[3], C[2], C[3]);
    bitsum_8bit sum5(Ain[4], Bin[4], Sout[4], C[3], C[4]);
    bitsum_8bit sum6(Ain[5], Bin[5], Sout[5], C[4], C[5]);
    bitsum_8bit sum7(Ain[6], Bin[6], Sout[6], C[5], C[6]);
    bitsum_8bit sum8(Ain[7], Bin[7], Sout[7], C[6], C[7]);

    assign Co = C[7];
endmodule

module bitsum_8bit (A, B, S, Cin, Cout);
    input A, B, Cin;
    output S, Cout;
    wire Res, c1, c2;
    xor(Res, A, B);
    and(c1, A, B);
    xor(S, Cin, Res);
    and(c2, Cin, Res);
    or(Cout, c1, c2);
endmodule
