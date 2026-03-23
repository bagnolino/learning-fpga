module Demux_1_to_4 (
    input i_Data,
    input i_Sel_1,
    input i_Sel_0,
    output o_Data_0,
    output o_Data_1,
    output o_Data_2,
    output o_Data_3
);

assign o_Data_0 = !i_Sel_1 && !i_Sel_0 ? i_Data : 1'b0;
assign o_Data_1 = !i_Sel_1 && i_Sel_0 ? i_Data : 1'b0;
assign o_Data_2 = i_Sel_1 && !i_Sel_0 ? i_Data : 1'b0;
assign o_Data_3 = i_Sel_1 && i_Sel_0 ? i_Data : 1'b0;

    
endmodule
