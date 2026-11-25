module builtin_methods;

  bit addr;  
  bit data;
  bit wen;

  initial begin
    $display("We are simulating %m");
    $dumpfile("builtin_methods.vcd");
    $dumpvars;
    $timeformat(-9,0,"ns");
    $monitor("ADDR:0x%01x DATA:0x%01x WEN:0x%01x [%0t]", addr, data, wen, $realtime);
    #20ns;
    $finish;
  end

  initial begin
    #0ns; addr = 0; data = 1; wen = 0;
    #1ns; addr = 1; data = 0; wen = 0;
    #1ns; addr = 0; data = 1; wen = 0;
    #1ns; addr = 0; data = 0; wen = 1;
    #1ns; addr = 0; data = 1; wen = 0;
    #1ns; addr = 1; data = 0; wen = 0;
    #1ns; addr = 0; data = 1; wen = 0;
  end

endmodule
