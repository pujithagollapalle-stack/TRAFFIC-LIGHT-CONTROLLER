module traffic_light_controller(
    input clk,
    input reset,
    output reg [2:0] light
);

// State Encoding
parameter RED    = 3'b100;
parameter YELLOW = 3'b010;
parameter GREEN  = 3'b001;

reg [1:0] state;

always @(posedge clk or posedge reset) begin
    if (reset)
        state <= 2'b00;
    else
        state <= state + 1;
end

always @(*) begin
    case(state)
        2'b00: light = GREEN;
        2'b01: light = YELLOW;
        2'b10: light = RED;
        default: light = GREEN;
    endcase
end

endmodule