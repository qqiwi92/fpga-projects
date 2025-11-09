all: simulate

simulate: clean
	ghdl -a src/$(N).vhd
	ghdl -a src/tb_$(N).vhd

	ghdl -e tb_$(N)
	ghdl -r tb_$(N) --stop-time=300ns --vcd=sim/$(N)_wave.vcd
	gtkwave sim/$(N)_wave.vcd

clean:
	rm -rf work*

# пример make name=jk_trigger
