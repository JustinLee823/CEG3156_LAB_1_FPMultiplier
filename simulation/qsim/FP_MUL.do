onerror {quit -f}
vlib work
vlog -work work FP_MUL.vo
vlog -work work FP_MUL.vt
vsim -novopt -c -t 1ps -L cycloneive_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.eightBitComparator_vlg_vec_tst
vcd file -direction FP_MUL.msim.vcd
vcd add -internal eightBitComparator_vlg_vec_tst/*
vcd add -internal eightBitComparator_vlg_vec_tst/i1/*
add wave /*
run -all
