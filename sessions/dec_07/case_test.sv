module case_test;

  initial $display("=======================================");
  final $display("=======================================");

  initial begin

    int a;
    int b;
    int c;
    int d;

    a = 1;
    b = 2;
    c = 1;
    d = 3;

    // case (c)
    // priority case (c)
    unique case (c)
      a: begin
        $display("This is line %0d is true", `__LINE__);
      end

      b: begin
        $display("This is line %0d is true", `__LINE__);
      end

      2: begin
        $display("This is line %0d is true", `__LINE__);
      end

      4: begin
        $display("This is line %0d is true", `__LINE__);
      end

      default: begin
        $display("This is line %0d is true", `__LINE__);
      end

    endcase


    $finish;

  end

endmodule
