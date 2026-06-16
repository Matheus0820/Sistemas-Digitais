onerror {quit -f}
vlib work
vlog -work work cofre_digital.vo
vlog -work work cofre_digital.vt
vsim -novopt -c -t 1ps -L cycloneii_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.cofre_digital_vlg_vec_tst
vcd file -direction cofre_digital.msim.vcd
vcd add -internal cofre_digital_vlg_vec_tst/*
vcd add -internal cofre_digital_vlg_vec_tst/i1/*
add wave /*
run -all
