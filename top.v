// =================================================================
// FILE: top.v
// DESCRIZIONE: Wrapper Hardware per Tang Nano 9K
// =================================================================

module top (
    input  clk,              // Clock 27MHz (Pin 52)
    input  btn1,             // Pulsante S2 (Pin 3) - Active Low
    input  btn2,             // Pulsante S1 (Pin 4) - Active Low
    output [5:0] led         // LED 0-5 (Pin 10-16) - Active Low
);


    // 1. ASTRAZIONE HARDWARE (Segnali "Umani")


    wire s1 = ~btn1;         // s1 vale 1 quando premi S2
    wire s2 = ~btn2;         // s2 vale 1 quando premi S1
    
    // Wire per i risultati della logica (1 = Accendi LED)
    wire [5:0] res;


    // 2. ISTANZIAZIONE ESERCIZIO

    // Es1
    Switches_To_LEDs test(
        .i_Switch_1 (s1),
        .i_Switch_2 (s2),
        .o_Led_1 (res[0]),
        .o_Led_2 (res[1])
    );
    /* // ESERCIZIO 02: Porta XOR (Esempio per il futuro)
    es02_xor modulo_test (
        .in_A  (s1),
        .in_B  (s2),
        .out_Y (res[0])
    );
    */

    // 3. GESTIONE USCITE E LED NON USATI

    assign led[0] = ~res[0];
    assign led[1] = ~res[1];

    assign led[5:2] = 4'b1111;

endmodule
