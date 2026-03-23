module Lfsr_22 (
    input i_Clk,
    output [21:0] o_Lfsr_Data,
    output o_Lfsr_Done
);
reg [21:0] r_Lfsr;
wire w_XNOR;

always @(posedge i_Clk)
begin
    r_Lfsr <= {r_Lfsr[20:0], w_XNOR};
end
assign w_XNOR = r_Lfsr[21] ^~ r_Lfsr[20];
assign o_Lfsr_Done = (r_Lfsr == 22'd0);
assign o_Lfsr_Data = r_Lfsr;


endmodule
