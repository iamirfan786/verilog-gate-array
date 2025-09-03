# Tools
IVERILOG = iverilog
VVP = vvp
GTK = gtkwave

# Files
SRC = gate_array.v tb_gate_array.v
OUT = gate_array_out
VCD = gate_array.vcd

# Default target
all: run wave

build:
	@echo "Compiling Verilog source..."
	$(IVERILOG) -o $(OUT) $(SRC)

run: build
	@echo "Running simulation..."
	$(VVP) $(OUT)

wave: run
	@echo "Opening waveform..."
	$(GTK) $(VCD) &

clean:
	@echo "Cleaning up..."
	rm -f $(OUT) $(VCD)
