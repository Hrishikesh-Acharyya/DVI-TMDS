module video_top (
                  input  logic clk_pixel,
                  input  logic clk_serial,
                  input  logic rst_n,
                  output logic channel_0,
                  output logic channel_1,
                  output logic channel_2,
                  output logic channel_C
                  );
import constants::*;

logic [$clog2(H_TOTAL)-1:0] x;
logic [$clog2(V_TOTAL)-1:0] y;
logic data_enable;
logic Hsync,Vsync;
logic [7:0] R,G,B;

raster_tracker tracker(.rst_n(rst_n), .clk(clk_pixel), .Hsync(Hsync),
                       .Vsync(Vsync), .data_enable(data_enable), .x_tracker(x),
                       .y_tracker(y));

framebuffer_load pixel_data (.clk(clk_pixel), .x(x), .y(y), .data_enable(data_enable),
                              .R(R), .G(G), .B(B));

tmds_transmitter transmitter (.clk_pixel(clk_pixel), .clk_serial(clk_serial), .rst_n(rst_n),
                              .R(R), .G(G), .B(B), .Hsync(Hsync), .Vsync(Vsync), .data_enable(data_enable),
                              .channel_0(channel_0), .channel_1(channel_1), .channel_2(channel_2),
                              .channel_C(channel_C));
endmodule

