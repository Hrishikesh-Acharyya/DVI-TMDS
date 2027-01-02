module framebuffer_load
import constants::*;
                        (input logic clk, 
                         input logic [$clog2(H_TOTAL)-1:0] x,
                         input logic [$clog2(V_TOTAL)-1:0] y,
                         input logic data_enable,
                         output logic [7:0] R,
                         output logic [7:0] G,
                         output logic [7:0] B);


logic [PIXEL_WIDTH-1:0] framebuffer [FB_WIDTH*FB_HEIGHT-1:0];
logic [PIXEL_WIDTH-1:0] pixel;

//The picture.hex itself stores the data in the reduced 320x240 form
initial $readmemh("picture.hex", framebuffer); //Valid for FPGAs

always_ff@(posedge clk) begin
  
  /*Purpose: Read pixel data and introduce one clock delay to
    bring data enable in sync with pixel */

    pixel <= framebuffer[(y>>1)*FB_WIDTH + (x>>1)];

end

/*
Data enable sits one clock behind x,y, as in raster_tracker it is
one ff after  the x_tracker, y_trackr. Hence we read the pixel first in 
a clocked block to swallow the one pixel delay, and assign RGB 
combinatorially, essentially bringing data enable in sync with correct pixel
*/
assign R = data_enable ? pixel[23:16] : 8'h00;
assign G = data_enable ? pixel[15:8]  : 8'h00;
assign B = data_enable ? pixel[7:0]   : 8'h00;


endmodule

