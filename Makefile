# ==========================================
# CONFIGURAZIONE PROGETTO TANG NANO 9K
# ==========================================

# Nome del file finale
PROJECT = mio_progetto

# Risorse hardware
BOARD  = tangnano9k
FAMILY = GW1N-9C
DEVICE = GW1NR-LV9QN88PC6/I5

# File dei vincoli (Constraints)
CST = tangnano9k.cst

# Sorgenti Verilog: prende top.v e TUTTI i file dentro Esercizi/
SRCS = top.v $(wildcard Esercizi/*.v) $(wildcard Module/*.v)

# Cartella per i file temporanei
BUILD_DIR = build

# ==========================================
# CONFIGURAZIONE SIMULAZIONE
# ==========================================
# Nome dell'esercizio di default (se non specifichi nulla nel terminale)
EX ?= es03

# Costruzione dinamica dei percorsi
SIM_TB  = sim/tb_$(EX).v
SIM_SRC = Esercizi/$(EX).v

# ==========================================
# TOOLCHAIN (OSS CAD Suite)
# ==========================================
YOSYS      = yosys
NEXTPNR = nextpnr-himbaechel
GOWIN_PACK = gowin_pack
LOADER     = openFPGALoader

# ==========================================
# TARGETS PRINCIPALI
# ==========================================

# Di default, compila tutto
all: $(BUILD_DIR)/$(PROJECT).fs

# 1. SINTESI (Genera il file .json)
$(BUILD_DIR)/$(PROJECT).json: $(SRCS)
	@mkdir -p $(BUILD_DIR)
	$(YOSYS) -p "read_verilog $(SRCS); synth_gowin -top top -json $@"

# 2. PLACE & ROUTE (Genera il file _pnr.json)
$(BUILD_DIR)/$(PROJECT)_pnr.json: $(BUILD_DIR)/$(PROJECT).json $(CST)
	$(NEXTPNR) --json $< \
		--write $@ \
		--device $(DEVICE) \
		--vopt family=$(FAMILY) \
		--vopt cst=$(CST)

# 3. GENERAZIONE BITSTREAM (Genera il file .fs finale)
$(BUILD_DIR)/$(PROJECT).fs: $(BUILD_DIR)/$(PROJECT)_pnr.json
	$(GOWIN_PACK) -d $(FAMILY) -o $@ $<

# ==========================================
# COMANDI UTILI
# ==========================================

# Carica il programma nella SRAM (si cancella se stacchi il cavo)
load: $(BUILD_DIR)/$(PROJECT).fs
	$(LOADER) -b $(BOARD) $<

# Carica il programma nella FLASH (permanente)
flash: $(BUILD_DIR)/$(PROJECT).fs
	$(LOADER) -b $(BOARD) -f $<

# Pulisce la cartella dai file generati
clean:
	rm -rf $(BUILD_DIR)


# ==========================================
# SIMULAZIONE (Icarus Verilog + GTKWave)
# ==========================================
sim:
	@mkdir -p $(BUILD_DIR)
	@echo "Compilazione testbench..."
	# Modifica questa riga qui sotto:
	iverilog -o $(BUILD_DIR)/simulazione.vvp $(SIM_TB) Esercizi/*.v
	@echo "Esecuzione simulazione..."
	vvp $(BUILD_DIR)/simulazione.vvp
	@echo "Apertura GTKWave..."
	gtkwave $(BUILD_DIR)/onda.vcd &

.PHONY: all load flash clean sim