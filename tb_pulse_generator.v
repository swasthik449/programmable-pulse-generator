module tb_pulse_generator;

    reg clk = 0;
    reg rst = 1;
    wire p1, p2, p3, p4, p5;

   
    reg [7:0] p1_width, p1_period;
    reg [7:0] p2_width, p2_period;
    reg [7:0] p3_width, p3_period;
    reg [7:0] p4_width, p4_period;
    reg [7:0] p5_width, p5_period;

    integer i;
    integer errors = 0;

    always #5 clk = ~clk;            // 10 ns clock

    
    pulse_generator #(.PULSE_DURATION(3), .PULSE_PERIOD(10)) dut1 (.clk(clk), .rst(rst), .pulse(p1));
    pulse_generator #(.PULSE_DURATION(1), .PULSE_PERIOD(4))  dut2 (.clk(clk), .rst(rst), .pulse(p2));
    pulse_generator #(.PULSE_DURATION(5), .PULSE_PERIOD(8))  dut3 (.clk(clk), .rst(rst), .pulse(p3));
    pulse_generator #(.PULSE_DURATION(1), .PULSE_PERIOD(2))  dut4 (.clk(clk), .rst(rst), .pulse(p4));
    pulse_generator #(.PULSE_DURATION(5), .PULSE_PERIOD(5))  dut5 (.clk(clk), .rst(rst), .pulse(p5));  

    initial begin
        p1_width = dut1.PULSE_DURATION;   p1_period = dut1.PULSE_PERIOD;
        p2_width = dut2.PULSE_DURATION;   p2_period = dut2.PULSE_PERIOD;
        p3_width = dut3.PULSE_DURATION;   p3_period = dut3.PULSE_PERIOD;
        p4_width = dut4.PULSE_DURATION;   p4_period = dut4.PULSE_PERIOD;
        p5_width = dut5.PULSE_DURATION;   p5_period = dut5.PULSE_PERIOD;

        $dumpfile("dump.vcd");
        $dumpvars(0, tb_pulse_generator);

        
        repeat (3) @(negedge clk);
        if (p1 !== 0 || p2 !== 0 || p3 !== 0 || p4 !== 0 || p5 !== 0) errors = errors + 1;
        rst = 0;

        $display("cycle  (3,10)  (1,4)  (5,8)  (1,2)  (5,5)");

        for (i = 0; i < 20; i = i + 1) begin
            @(negedge clk);          // check in the middle of the cycle
            $display("%5d    %b       %b      %b      %b      %b", i, p1, p2, p3, p4, p5);

            if (p1 !== (i % 10 < 3)) errors = errors + 1;
            if (p2 !== (i % 4  < 1)) errors = errors + 1;
            if (p3 !== (i % 8  < 5)) errors = errors + 1;
            if (p4 !== (i % 2  < 1)) errors = errors + 1;
            if (p5 !== (i % 5  < 5)) errors = errors + 1;
        end

        if (errors == 0)
            $display("TEST PASSED");
        else
            $display("TEST FAILED: %0d errors", errors);

        $finish;
    end

endmodule
