module tmds_encoder
import constants::*;
                    (input logic [7:0] word,
                     input logic clk,
                     input logic rst_n,
                     output logic [9:0] word_transformed,
                      );

assign signed int running_tally = '0;
assign logic signed int current_tally = '0;
assign word_transormed = '0

always_comb begin
  
  for (int i = 0; i<8; i++) begin

    if(word[i] == 0) begin

      current_tally = current_tally - $signed(int'(1));

    end

    else begin

      current_tally = current_tally + $signed(int'(1));

    end

  end

end

always_comb begin

   word_transformed[7] = word[7]

  if((current_tally > $signed(int'(4)))
      || (current_tally == $signed(int'(4)) && word[0] == 1)) begin

    for(int i = 6; i>=0; i--) begin

      word_transformed[i+2] = !(word[i]^word[i+1]);

    end

    word_transformed[8] == 1;

  end

  else if ((current_tally < $signed(int'(4)))
             || (current_tally == $signed(int'(4)) && word[0] == 0)) begin

    for(int i = 6; i>=0; i--) begin

      word_transformed[i+2] = !(word[i]^word[i+1]);

    end

    word_transformed[8] == 0;

  end

  else begin

    word_transformed == '0;

  end

end


always_comb begin

  
end

endmodule