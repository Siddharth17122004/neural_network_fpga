

# ====== TOOLS ======
IVERILOG = iverilog
VVP = vvp
GTKWAVE = gtkwave

# ====== DIRECTORIES ======
SRC_DIR = src
TB_DIR  = tb
SIM_DIR = sim

# ====== FILE SELECTION ======
# usage: make run file=simple_neuron
FILE ?= simple_neuron

SRC = $(SRC_DIR)/$(FILE).v
TB  = $(TB_DIR)/tb_$(FILE).v
OUT = $(SIM_DIR)/$(FILE).vvp
VCD = $(SIM_DIR)/$(FILE).vcd

# ====== GIT CONFIG ======
REPO_URL = https://github.com/Siddharth17122004/neural_network_fpga.git

# ====== DEFAULT ======
all:
	@echo "Usage:"
	@echo " make run file=<name>"
	@echo " make wave file=<name>"
	@echo " make init_git"
	@echo " make push m='message'"

# ====== RUN SIMULATION ======
run:
	@mkdir -p $(SIM_DIR)
	$(IVERILOG) -o $(OUT) $(SRC) $(TB)
	$(VVP) $(OUT)

# ====== VIEW WAVEFORM ======
wave:
	$(GTKWAVE) $(VCD)

# ====== CLEAN ======
clean:
	rm -f $(SIM_DIR)/*.vvp $(SIM_DIR)/*.vcd

# ====== INITIALIZE GIT (ONE TIME) ======
init_git:
	git init
	git branch -M main
	git remote add origin $(REPO_URL)
	git add .
	git commit -m "initial commit"
	git push -u origin main

# ====== GIT PUSH ======
push:
	git add .
	git commit -m "$(m)"
	git push
