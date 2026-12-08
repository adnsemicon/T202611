module ifels;

  initial $display("=======================================");
  final $display("=======================================");

  initial begin

    integer a;
    integer b;

    if (a > b) begin
      $display("This is line %0d is true", `__LINE__);
      $display("This is line %0d is true", `__LINE__);
      $display("This is line %0d is true", `__LINE__);
      $display("This is line %0d is true", `__LINE__);
    end else if (a === b) begin
      $display("This is line %0d is true", `__LINE__);
      $display("This is line %0d is true", `__LINE__);
      $display("This is line %0d is true", `__LINE__);
      $display("This is line %0d is true", `__LINE__);
    end else if (a == b) begin
      $display("This is line %0d is true", `__LINE__);
      $display("This is line %0d is true", `__LINE__);
      $display("This is line %0d is true", `__LINE__);
      $display("This is line %0d is true", `__LINE__);
    end else begin
      $display("This is line %0d is true", `__LINE__);
      $display("This is line %0d is true", `__LINE__);
      $display("This is line %0d is true", `__LINE__);
      $display("This is line %0d is true", `__LINE__);
    end

    $finish;

  end

endmodule
