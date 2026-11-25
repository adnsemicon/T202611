module hello;

    initial begin
        $timeformat(-9,0,"ns");
        $display("AAA --- %0t", $realtime);
        #10ns;
        $display("DDD --- %0t", $realtime);
    end

    initial begin
        $display("BBB --- %0t", $realtime);
        #130ns;
        #130ns;
        $display("EEE --- %0t", $realtime);
    end

    initial begin
        $display("CCC --- %0t", $realtime);
        #1000ns;
        $finish;
    end

    final begin
        $display("FINALLY THIS IS OVER :) --- %0t", $realtime);
    end

endmodule
