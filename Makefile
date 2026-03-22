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

# Sorgenti Verilog: prende top.v e TUTTI i file dentro esercizi/
SRCS = top.v $(wildcard esercizi/*.v)

# Cartella per i file temporanei
BUILD_DIR = build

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
	$(YOSYS) -p "read_verilog $(SRCS); synth_gowin -json $@"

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

.PHONY: all load flash clean