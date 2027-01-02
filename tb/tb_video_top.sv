`timescale 1ns/1ps

module tb_video_top;
import constants::*;

logic clk_serial;
logic clk_pixel;
logic rst_n;
logic ch0, ch1, ch2, chC;


initial begin

  clk_serial = 1'b0;
  forever #(FAST_CLK_PERIOD/2) clk_serial = ~clk_serial;

end

initial begin

  clk_pixel = 1'b0;
  forever begin

    repeat (5) @(posedge clk_serial);
    clk_pixel = ~clk_pixel;

  end

end

task automatic do_reset();

    /*
    Purpose:
    ---
    do_reset: asserts reset with a genuine falling edge and holds it across
    RESET_CLKS edges. Does NOT release.
    */

    rst_n = 1'b1;
    #1;
    rst_n = 1'b0;
    repeat (3) @(posedge clk_pixel);
    #3;

endtask

task automatic tick(input int n = 1);

    /*
    Purpose:
    ---
    tick: advance n edges, then DRIVE_OFFSET_NS, so the next stimulus is
    unambiguously after the edge rather than at it
    */

    repeat (n) @(posedge clk_pixel);
    #3;

endtask

task automatic dump_vcd();

  $dumpfile({"tb_video_top", ".vcd"});
  $dumpvars(0, tb_video_top);

endtask


video_top dut (
  .clk_pixel (clk_pixel),
  .clk_serial(clk_serial),
  .rst_n     (rst_n),
  .channel_0 (ch0), .channel_1 (ch1), .channel_2 (ch2), .channel_C (chC)
);



initial begin

  $display("\n=== %s ===\n", "Video_top testbench");
  dump_vcd();

  #1
  do_reset();
  rst_n = 1'b1;
  tick(4);

  repeat (2 * H_TOTAL * V_TOTAL) tick();
  $display("=== done ===");
  $finish;


end




endmodule