module tmds_serializer(
                        input logic clock_serial,
                        input logic rst_n,
                        input logic [9:0] word,
                        output logic serial_data
                        );

logic [3:0] clock_count;
logic [9:0] shift_word;

always_ff @ (posedge clock_serial or negedge rst_n) begin

  if(!rst_n) begin

    clock_count <= '0;
    shift_word <= 0;
    serial_data <= 0;

  end

  else begin

    serial_data <= shift_word[0];

    if(clock_count != 4'd9) begin

      clock_count <= clock_count + 4'b1;
      shift_word <= shift_word >> 1;

    end

    else begin

      clock_count <= '0;
      shift_word <= word;

    end

  end

end

endmodule

