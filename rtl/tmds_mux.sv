module tmds_mux
import constants::*;
              (
                input logic clk,
                input logic rst_n,
                input logic data_enable,
                input logic [1:0] ctrl,
                input logic [9:0] encoded_word,
                output logic [9:0] data_out
              );

logic data_enable_d;
logic [1:0] ctrl_d;

always_ff @ (posedge clk or negedge rst_n) begin

  if(!rst_n) begin

    ctrl_d <= '0;
    data_enable_d <= 0;

  end

  else begin

    data_enable_d <= data_enable;
    ctrl_d <= ctrl;

  end

end


always_comb begin

  if(data_enable_d) begin

    data_out = encoded_word;

  end

  else begin

    case (ctrl_d)

      2'b00: data_out = CTRL_00;
      2'b01: data_out = CTRL_01;
      2'b10: data_out = CTRL_10;
      2'b11: data_out = CTRL_11;
      default: data_out = CTRL_00;

    endcase

  end

end

endmodule

