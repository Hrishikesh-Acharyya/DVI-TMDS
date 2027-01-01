module tmds_encoder
import constants::*;
                    (input logic [7:0] word,
                     input logic clk,
                     input logic rst_n,
                     input logic data_enable,
                     output logic [9:0] word_transformed
                      );

logic signed [4:0] running_tally;
logic signed [4:0] current_tally;
logic signed [4:0] transformed_tally;
logic [8:0] word_transformed_stage_1;


always_comb begin

  current_tally = 0;
  
  for (int i = 0; i<8; i++) begin

    if(word[i] == 0) begin

      current_tally = current_tally - 1;

    end

    else begin

      current_tally = current_tally + 1;

    end

  end

end

always_comb begin

  word_transformed_stage_1[0] = word[0];

  if((current_tally > 0)
      || (current_tally == 0 && word[0] == 0)) begin

    for(int i = 1; i<8; i++) begin

      word_transformed_stage_1[i] = !(word_transformed_stage_1[i-1]^word[i]);

    end

    word_transformed_stage_1[8] = 0;

  end

  else if ((current_tally < 0)
             || (current_tally == 0 && word[0] == 1)) begin

    for(int i = 1; i<8; i++) begin

        word_transformed_stage_1[i] = (word_transformed_stage_1[i-1]^word[i]);

    end

    word_transformed_stage_1[8] = 1;

  end

  else begin

    word_transformed_stage_1 = '0;     

  end

end

always_comb begin

  transformed_tally = 0;
  for (int i = 0; i<8; i++) begin

    if(word_transformed_stage_1[i] == 0) begin

        transformed_tally = transformed_tally - 1;

    end

    else begin

      transformed_tally = transformed_tally + 1;

    end
  end

end

always_ff @ (posedge clk or negedge rst_n) begin


  if(!rst_n) begin

    running_tally <= 0;
    word_transformed <= 0;

  end

  else if (!data_enable) begin

    running_tally <= 0;
    word_transformed <= 0;

  end

  else begin
    
    if(running_tally == 0 || transformed_tally == 0) begin

      word_transformed[9] <= ~word_transformed_stage_1[8];
      word_transformed[8] <= word_transformed_stage_1[8];

      if(word_transformed_stage_1[8]) begin

        word_transformed[7:0] <= word_transformed_stage_1[7:0];
        running_tally <= running_tally + transformed_tally;

      end 

      else begin

        word_transformed[7:0] <= ~word_transformed_stage_1[7:0];
        running_tally <= running_tally - current_tally;

      end

    end

    else if ((running_tally > 0) && (transformed_tally > 0)
            || (running_tally < 0) && (transformed_tally < 0)) begin

            word_transformed[9] <= 1;
            word_transformed[8] <= word_transformed_stage_1[8];
            word_transformed[7:0] <= ~word_transformed_stage_1[7:0];

            running_tally <= running_tally - transformed_tally 
                            + (word_transformed_stage_1[8] ? 5'sd2 : 5'sd0);
                              

    end

    else begin

      word_transformed[9] <= 0;
      word_transformed[8] <= word_transformed_stage_1[8];
      word_transformed[7:0] <= word_transformed_stage_1[7:0];

      running_tally <= running_tally + transformed_tally
                      - (word_transformed_stage_1[8] ? 5'sd0 : 5'sd2);
                         

    end
  
  end

end

endmodule