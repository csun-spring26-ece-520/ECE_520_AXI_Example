quit -sim

# AXI Register Block
vlog ../rtl/example_axi_register_block.v

# Top-Level Module
vlog ../rtl/example_top.v

# Testbench
vlog ../tests/tb_example_top.v

vsim -voptargs="+acc" work.tb_example_top

add wave -divider -height 30 {Example Top-Level Module}
add wave sim:/tb_example_top/DUT/*

add wave -divider -height 30 {Example AXI Register Block}
add wave sim:/tb_example_top/DUT/example_axi_register_block_inst_/*

run 5us
