`timescale 1ns/1ps

module traffic_light_controller_tb;

reg clk;
reg reset;
wire [2:0] light;

traffic_light_controller uut(
    .clk(clk),
    .reset(reset),
    .light(light)
);

always #5 clk = ~clk;

initial begin
    clk = 0;
    reset = 1;

    #10 reset = 0;

    #80;

    $finish;
end

initial begin
    $dumpfile("traffic_light_controller.vcd");
    $dumpvars(0, traffic_light_controller_tb);

    $display("Time\tLight");
    $monitor("%0t\t%b", $time, light);
end

endmodule