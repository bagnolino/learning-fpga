module Demux_Lfsr (
    input i_Clk,
    input i_Switch_1,
    input i_Switch_2,
    output o_Led_0,
    output o_Led_1,
    output o_Led_2,
    output o_Led_3
);
reg r_Lfsr_Toggle = 1'b0;
wire w_Lfsr_Done;

Lfsr_22 Lfsr_Inst(
    .i_Clk (i_Clk),
    .o_Lfsr_Data (),
    .o_Lfsr_Done (w_Lfsr_Done)
);
always @(posedge i_Clk) begin
    if (w_Lfsr_Done) begin
        r_Lfsr_Toggle <= ~r_Lfsr_Toggle;
    end
end

Demux_1_to_4 Demux_Inst(
    .i_Data (r_Lfsr_Toggle),
    .i_Sel_1 (i_Switch_1),
    .i_Sel_0 (i_Switch_2),
    .o_Data_0 (o_Led_0),
    .o_Data_1 (o_Led_1),
    .o_Data_2 (o_Led_2),
    .o_Data_3 (o_Led_3)
);
    
endmodule
