// The buzzer block of the quiz desk.
// The clock ticks 1,000 times a second. At each tick, the block looks at
// its inputs once and then sets the lamps. The rules stand in rules.md.

module buzzer(
  input clk,            // the clock
  input reset,          // the host's reset button
  input press_red,      // 1 while the red button is down
  input press_green,
  input press_blue,
  output reg red,       // 1 while the red lamp is on
  output reg green,
  output reg blue,
  output reg white
);

  always @(posedge clk) begin
    if (reset) begin
      red   <= 0;
      green <= 0;
      blue  <= 0;
      white <= 0;
    end
    else if (!red && !green && !blue) begin
      if (press_red)   red   <= 1;
      if (press_green) green <= 1;
      if (press_blue)  blue  <= 1;
    end
  end

endmodule
