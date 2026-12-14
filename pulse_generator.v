module pulse_generator #(
    parameter PULSE_DURATION = 3,    
    parameter PULSE_PERIOD   = 10    
)(
    input  wire clk,
    input  wire rst,                 
    output reg  pulse
);

    
    reg [$clog2(PULSE_PERIOD)-1:0] count;

    always @(posedge clk) begin
        if (rst) begin
            count <= 0;
            pulse <= 0;
        end
        else begin
           
            pulse <= (count < PULSE_DURATION);

           
            if (count == PULSE_PERIOD - 1)
                count <= 0;
            else
                count <= count + 1;
        end
    end

endmodule
