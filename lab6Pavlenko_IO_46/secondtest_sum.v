module test_sum_8bit;
    wire Ci, cm, cr;
    wire [7:0] Ain, Bin;
    reg [7:0] Ain_r, Bin_r;
    reg Ci_r;
    wire [7:0] res_my, res_ref;

    my_sum_8bit my_block (Ain, Bin, Ci, res_my, cm);
    ref_sum_8bit ref_block (Ain, Bin, Ci, res_ref, cr);

    initial begin
        $display("Time\t Ain\t Bin\t Ci\t Res_My\t Cm\t Res_Ref\t Cr");
        $monitor($time, "\t %d\t %d\t %b\t %d\t %b\t %d\t %b", Ain, Bin, Ci, res_my, cm, res_ref, cr);
        #400 $finish;
    end

    initial begin
        Ain_r = 10;  Bin_r = 20;  Ci_r = 0;

        #100 Ain_r = 120; Bin_r = 100; Ci_r = 1;

        #100 Ain_r = 150; Bin_r = 150; Ci_r = 0;

        #100 Ain_r = 255; Bin_r = 1;   Ci_r = 0;
    end

    assign Ain = Ain_r; assign Bin = Bin_r; assign Ci = Ci_r;
endmodule