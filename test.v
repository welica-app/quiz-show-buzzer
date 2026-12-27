// The test of the buzzer block. One line that starts with "tick" is one
// tick of the clock. You write what goes in and which lamps must be on
// after it. 1 means pressed or on. 0 means not pressed or off.

module test;
  reg clk = 0, reset, press_red, press_green, press_blue;
  wire red, green, blue, white;
  integer ticks = 0, wrong = 0;

  buzzer block(clk, reset, press_red, press_green, press_blue,
               red, green, blue, white);

  initial begin
    $display("              press    expected   got");
    $display("tick  reset   R G B    R G B W    R G B W");

    //  reset  press    expected lamps
    //         R G B    R G B W
    tick(1,    0,0,0,   0,0,0,0);
    tick(0,    0,0,0,   0,0,0,0);

    tick(0,    1,0,0,   1,0,0,0);
    tick(0,    0,1,0,   1,0,0,0);
    tick(0,    0,1,1,   1,0,0,0);
    tick(1,    0,0,0,   0,0,0,0);

    tick(0,    0,1,0,   0,1,0,0);
    tick(0,    0,0,1,   0,1,0,0);
    tick(1,    0,0,0,   0,0,0,0);

    tick(0,    0,0,1,   0,0,1,0);
    tick(0,    1,0,0,   0,0,1,0);
    tick(1,    1,0,0,   0,0,0,0);

    // Your new lines go here.


    $display("%0d ticks, %0d wrong", ticks, wrong);
    $finish(0);
  end

  // Below here nothing has to change. This part sends one tick to the
  // block, looks at the lamps and compares them with the expected ones.
  task tick(input rs, input pr, input pg, input pb,
            input er, input eg, input eb, input ew);
    begin
      reset = rs; press_red = pr; press_green = pg; press_blue = pb;
      #5 clk = 1;
      #1 ticks = ticks + 1;
      $write("%4d    %b     %b %b %b    %b %b %b %b    %b %b %b %b",
             ticks, rs, pr, pg, pb, er, eg, eb, ew, red, green, blue, white);
      if ({red, green, blue, white} === {er, eg, eb, ew})
        $display("   ok");
      else begin
        wrong = wrong + 1;
        $display("   WRONG");
      end
      #4 clk = 0;
    end
  endtask
endmodule
