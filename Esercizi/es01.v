module Switches_To_LEDs
(
    input i_Switch_1,
    input i_Switch_2,
    output o_Led_1,
    output o_Led_2);

    assign o_Led_1 = i_Switch_1;
    assign o_Led_2 = i_Switch_2;

endmodule
