module tmds_transmitter (
                          input logic clk_pixel,
                          input logic rst_n,
                          input logic clk_serial,
                          input logic [7:0] R,G,B,
                          input logic Hsync,
                          input logic Vsync,
                          input logic data_enable,
                          output logic channel_0,
                          output logic channel_1,
                          output logic channel_2,
                          output logic channel_C

);
import constants::*;
logic [9:0] R_transformed, G_transformed, B_transformed;
logic [9:0] R_channel_word, G_channel_word, B_channel_word;



tmds_encoder R_encoder (.word(R), .clk(clk_pixel), .rst_n(rst_n),
                        .data_enable(data_enable), .word_transformed(R_transformed));

tmds_encoder G_encoder (.word(G), .clk(clk_pixel), .rst_n(rst_n),
                        .data_enable(data_enable), .word_transformed(G_transformed));

tmds_encoder B_encoder (.word(B), .clk(clk_pixel), .rst_n(rst_n),
                        .data_enable(data_enable), .word_transformed(B_transformed));

tmds_mux R_mux (.clk(clk_pixel), .rst_n(rst_n), .data_enable(data_enable),
                .ctrl(2'b00), .encoded_word(R_transformed), .data_out(R_channel_word));

tmds_mux G_mux (.clk(clk_pixel), .rst_n(rst_n), .data_enable(data_enable),
                .ctrl(2'b00), .encoded_word(G_transformed), .data_out(G_channel_word));

tmds_mux B_mux (.clk(clk_pixel), .rst_n(rst_n), .data_enable(data_enable),
                .ctrl({Vsync,Hsync}), .encoded_word(B_transformed), .data_out(B_channel_word));

tmds_serializer B_serial (.clock_serial(clk_serial), .rst_n(rst_n), .word(B_channel_word),
                          .serial_data(channel_0));

tmds_serializer G_serial (.clock_serial(clk_serial), .rst_n(rst_n), .word(G_channel_word),
                          .serial_data(channel_1));

tmds_serializer R_serial (.clock_serial(clk_serial), .rst_n(rst_n), .word(R_channel_word),
                          .serial_data(channel_2));     

tmds_serializer C_serial (.clock_serial(clk_serial), .rst_n(rst_n), .word(PIXEL_CLK_WORD),
                          .serial_data(channel_C));               
        

endmodule

