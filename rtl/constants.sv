`timescale 1ns/1ps
`default_nettype none

package constants;

  // Clock frequency
  parameter realtime SLOW_CLK_PERIOD = 39.72ns; // 25.175 MHz
  parameter realtime FAST_CLK_PERIOD = 3.972ns; // 251.75 MHz
  parameter int PICTURE_WIDTH = 640;
  parameter int PICTURE_HEIGHT = 480;

endpackage

'default_nettype wire

