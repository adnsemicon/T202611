module strb_disp;

`include "vip/tb_ess.sv"

  initial begin
    int a;
    int b;
  
    a = 5;
    b = 7;
  
    a <= b;
    b <= a;
    $display("DISPLAY1: A:%0d B:%0d", a, b);
    $strobe("STROBE: A:%0d B:%0d", a, b);
    $display("DISPLAY2: A:%0d B:%0d", a, b);
    #1ns;
    $display("DISPLAY3: A:%0d B:%0d", a, b);
    $fatal(1, "dadsad");
    // $finish;
  end

endmodule
