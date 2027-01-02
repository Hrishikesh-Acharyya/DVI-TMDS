`timescale 1ns/1ps
`default_nettype none

package constants;

  // Clock frequency
  parameter realtime SLOW_CLK_PERIOD = 39.72ns; // 25.175 MHz
  parameter realtime FAST_CLK_PERIOD = 3.972ns; // 251.75 MHz
  parameter int PICTURE_WIDTH = 640;
  parameter int PICTURE_HEIGHT = 480;

  parameter int H_SYNC_PULSE = 96;
  parameter int H_BACK_PORCH = 48;
  parameter int H_FRONT_PORCH = 16;

  parameter int V_SYNC_PULSE = 2;
  parameter int V_BACK_PORCH = 33;
  parameter int V_FRONT_PORCH = 10;

  parameter int H_TOTAL = PICTURE_WIDTH + H_SYNC_PULSE + H_BACK_PORCH + H_FRONT_PORCH;
  parameter int V_TOTAL = PICTURE_HEIGHT + V_SYNC_PULSE + V_BACK_PORCH + V_FRONT_PORCH;

  parameter logic [9:0] CTRL_00 = 10'b1101010100;
  parameter logic [9:0] CTRL_01 = 10'b0010101011;
  parameter logic [9:0] CTRL_10 = 10'b0101010100;
  parameter logic [9:0] CTRL_11 = 10'b1010101011;

  // Reduced picture width for the reduced resolution mode (320x240). For testing on pynq.
  parameter int FB_WIDTH = 320;
  parameter int FB_HEIGHT = 240;

  parameter int PIXEL_WIDTH = 24; // RGB888
  parameter int FB_ADDR_W = $clog2(FB_WIDTH * FB_HEIGHT);

 /*
 in old analog VGA, monitors used the polarity pair to tell resolutions apart,
 and 640×480 is the one with both low. With DVI, hsync and vsync travel as C0 and
 C1(control bits) on the blue channel during blanking. So polarity decides which control symbols you send:
 through most of blanking, both are 1 and blue sends CTRL_11, and during the hsync pulse it
 switches to CTRL_10.
 */

  parameter bit H_SYNC_POL = 1'b0;
  parameter bit V_SYNC_POL = 1'b0;

  parameter PIXEL_CLK_WORD = 10'b0000011111;

endpackage

`default_nettype wire


