// 80 cases for the buzzer block. Run it, and read what it prints.
// Nothing in this file has to change.

module check;
  reg clk = 0, reset;
  reg [2:0] p;
  wire r, g, b, w;
  integer s, i, bad = 0, n = 0;
  reg [3:0] st, e, before;

  buzzer block(clk, reset, p[2], p[1], p[0], r, g, b, w);

  task go(input rs, input [2:0] q);
    begin reset = rs; p = q; #5 clk = 1; #5 clk = 0; end
  endtask

  initial begin
    for (s = 0; s < 5; s = s + 1)
      for (i = 0; i < 16; i = i + 1) begin
        go(1, 0);
        case (s) 1: go(0, 4); 2: go(0, 2); 3: go(0, 1); 4: go(0, 7); default: ; endcase
        before = {r, g, b, w};
        st = s == 0 ? 0 : s == 1 ? 8 : s == 2 ? 4 : s == 3 ? 2 : 1;
        go(i[3], i[2:0]);
        e = i[3] ? 0 : st != 0 ? st : p == 0 ? 0 :
            (p == 4 || p == 2 || p == 1) ? {p, 1'b0} : 1;
        n = n + 1;
        if ({r, g, b, w} !== e) begin
          bad = bad + 1;
          if (bad == 1) begin
            $display("The first wrong case, lamps as R G B W and buttons as R G B:");
            $display("  lamps before this tick  %b %b %b %b", before[3], before[2], before[1], before[0]);
            $display("  reset %b, buttons down   %b %b %b", reset, p[2], p[1], p[0]);
            $display("  expected lamps          %b %b %b %b", e[3], e[2], e[1], e[0]);
            $display("  lamps that came         %b %b %b %b", r, g, b, w);
          end
        end
      end
    $display("%0d cases, %0d wrong", n, bad);
    $finish(0);
  end
endmodule
