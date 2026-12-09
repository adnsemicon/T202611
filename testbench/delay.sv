module delay;


  initial $display("=======================================");
  final $display("=======================================");

  logic clk = 0;
  logic rst = 0;
  logic en = 0;

  logic q;

  always #5ns begin
    clk <= ~clk;
  end

  always @(posedge clk) begin
    en <= $urandom;
  end

  // YOUR IMPLEMENTATION HERE
  always @(posedge clk) begin
    if (rst == 1) begin
      q <= 0;
    end else begin
      q <= ~q;
    end
  end

  initial begin

    $timeformat(-9, 0, "ns");
    $dumpfile("delay.vcd");
    $dumpvars(0, delay);

    repeat (5) @(posedge clk);

    rst <= 1;
    @(posedge clk);
    rst <= 0;

    #1us;

    $finish;

  end

endmodule
