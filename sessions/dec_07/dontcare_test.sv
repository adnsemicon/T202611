module dontcare_test;

  initial $display("=======================================");
  final $display("=======================================");

  initial begin

    bit [3:0] y;

    y = 'bzx10;

    casex (y)
      'b?x1?:  $display("This is line %0d is true", `__LINE__);
      default: $display("This is line %0d is true", `__LINE__);
    endcase


    $finish;

  end

endmodule
