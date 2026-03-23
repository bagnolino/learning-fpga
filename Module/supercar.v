module Supercar_Scanner #(
    parameter CLK_FREQ = 27000000 // 27 MHz
)(
    input  wire       i_Clk,
    input  wire       i_Turbo,    // Segnale per accelerare
    output reg  [5:0] o_Leds      // Uscita a 6 bit per l'animazione
);

    // --- 1. CLOCK DIVIDER ---
    // Calcoliamo i cicli per avere un tick ogni 80ms (Normale) o 30ms (Turbo)
    localparam TICK_NORMALE = CLK_FREQ / 12;
    localparam TICK_TURBO   = CLK_FREQ / 33;
    
    reg [24:0] r_Contatore = 0;
    reg        r_Tick = 0;
    
    wire [24:0] w_Limite = i_Turbo ? TICK_TURBO : TICK_NORMALE;

    always @(posedge i_Clk) begin
        if (r_Contatore >= w_Limite) begin
            r_Contatore <= 0;
            r_Tick      <= 1'b1; // Genera un impulso di un singolo ciclo di clock
        end else begin
            r_Contatore <= r_Contatore + 1'b1;
            r_Tick      <= 1'b0;
        end
    end

    // --- 2. SHIFT REGISTER MACCHINA A STATI ---
    reg       r_Direzione = 1'b0; // 0 = Sinistra (<<), 1 = Destra (>>)
    reg [5:0] r_Pattern   = 6'b000001; // Stato di partenza: un solo LED acceso

    always @(posedge i_Clk) begin
        if (r_Tick) begin
            if (r_Direzione == 1'b0) begin
                r_Pattern <= r_Pattern << 1;
                // Se siamo arrivati al penultimo LED a sinistra, inverti direzione
                if (r_Pattern == 6'b010000) r_Direzione <= 1'b1;
            end else begin
                r_Pattern <= r_Pattern >> 1;
                // Se siamo arrivati al penultimo LED a destra, inverti direzione
                if (r_Pattern == 6'b000010) r_Direzione <= 1'b0;
            end
        end
    end

    // Collega il registro all'uscita
    always @(posedge i_Clk) begin
        o_Leds <= r_Pattern;
    end

endmodule