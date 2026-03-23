`timescale 1ns/1ps // Definisce l'unità di tempo: 1 nanosecondo

module tb_es03;

    // 1. Dichiariamo i fili per collegare il modulo finto
    reg  sim_clk;
    reg  sim_btn;
    wire sim_led;

    // 2. Istanziamo il modulo reale (il DUT - Device Under Test)
    // Sostituisci 'Led_toggle' con il nome esatto del tuo modulo
    Led_toggle dut (
        .i_Clk(sim_clk),
        .i_Switch_1(sim_btn),
        .o_LED_1(sim_led)
    );

    // 3. Generazione del Clock Finto (inverte il segnale ogni 10 nanosecondi)
    always #10 sim_clk = ~sim_clk;

    // 4. Lo Stimolo (Esecuzione sequenziale nel tempo)
    initial begin
        // Istruzioni per creare il file grafico per GTKWave
        $dumpfile("build/onda.vcd"); // Lo salviamo nella cartella build per tenerlo nascosto da git
        $dumpvars(0, tb_es03);

        // Condizioni di partenza (Tempo = 0)
        sim_clk = 0;
        sim_btn = 0;

        // Facciamo scorrere il tempo e simuliamo la pressione
        #100 sim_btn = 1; // Al nanosecondo 100, premiamo il bottone
        #50  sim_btn = 0; // Dopo 50 ns, lo rilasciamo
        
        #100 sim_btn = 1; // Lo premiamo di nuovo
        #50  sim_btn = 0; // E lo rilasciamo

        #200 $finish;     // Fine della simulazione
    end

endmodule
