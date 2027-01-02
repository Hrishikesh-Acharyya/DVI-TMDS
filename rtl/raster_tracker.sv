module raster_tracker
import constants::*;

                    ( input logic rst_n,
                      input logic clk,
                      output logic Hsync,
                      output logic Vsync,
                      output logic data_enable,
                      output logic [$clog2(H_TOTAL)-1:0] x_tracker,
                      output logic [$clog2(V_TOTAL)-1:0] y_tracker);


always_ff @ (posedge clk or negedge rst_n) begin

  /*
  Purpose: x and y tracker
  */

    if (!rst_n) begin

      x_tracker <= '0;
      y_tracker <= '0;

    end
    
    else begin

      if(x_tracker == H_TOTAL -1) begin

        x_tracker <= '0;

        if(y_tracker == V_TOTAL - 1) begin

          y_tracker <= '0;

        end

        else begin

          y_tracker <= y_tracker + 1;

        end

      end

      else begin

        x_tracker <= x_tracker + 1;  

      end

    end

end

always_ff @ (posedge clk or negedge rst_n) begin

  /*
    Purpose: Hsync, vsync, data enable generator
  */

  if(!rst_n) begin

    Hsync <= !H_SYNC_POL;
    Vsync <= !V_SYNC_POL;
    data_enable <= '0;

  end

  else begin

    data_enable <= (x_tracker < PICTURE_WIDTH && y_tracker < PICTURE_HEIGHT);

    Hsync <= (x_tracker >= (PICTURE_WIDTH + H_FRONT_PORCH) && x_tracker < (H_TOTAL - H_BACK_PORCH)) ? H_SYNC_POL : !H_SYNC_POL;
    Vsync <= (y_tracker >= (PICTURE_HEIGHT + V_FRONT_PORCH) && y_tracker < (V_TOTAL - V_BACK_PORCH)) ? V_SYNC_POL : !V_SYNC_POL;

  end

end

endmodule

