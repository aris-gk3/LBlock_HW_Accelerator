vcom -2008 lblock_final.vhd
vsim -gui work.lblock_final(lblock_final_arch)
add wave -position insertpoint  \
sim:/lblock_final/K_IN \
sim:/lblock_final/X_IN \
sim:/lblock_final/CLK \
sim:/lblock_final/RST \
sim:/lblock_final/NEW_KEY \
sim:/lblock_final/NEW_DATA \
sim:/lblock_final/EN_DEC \
sim:/lblock_final/X_OUT \
sim:/lblock_final/OUTP_READY \
sim:/lblock_final/subkey_reg_file_1_inst/ram_signal
#####  Reset State  #####
force -freeze sim:/lblock_final/CLK 0 0
force -freeze sim:/lblock_final/NEW_KEY 0 0
force -freeze sim:/lblock_final/NEW_DATA 0 0
force -freeze sim:/lblock_final/RST 1 0
run 50
# Key,Data Function Start
force -freeze sim:/lblock_final/X_IN 0000000000000000000000000000000000000000000000000000000000000000 0
force -freeze sim:/lblock_final/K_IN 00000000000000000000000000000000000000000000000000000000000000000000000000000000 0
force -freeze sim:/lblock_final/RST 0 0
force -freeze sim:/lblock_final/EN_DEC 1 0
force -freeze sim:/lblock_final/NEW_DATA 1 0
force -freeze sim:/lblock_final/NEW_KEY 1 0
run
force -freeze sim:/lblock_final/CLK 1 0, 0 {50 ps} -r 100
force -freeze sim:/lblock_final/NEW_DATA 0 0
force -freeze sim:/lblock_final/NEW_KEY 0 0
run 6600
force -freeze sim:/lblock_final/NEW_DATA 1 0
force -freeze sim:/lblock_final/EN_DEC 0 0
force -freeze sim:/lblock_final/X_IN 1100001000011000000110000101001100001000111001110101101111001101 0
run
force -freeze sim:/lblock_final/NEW_DATA 0 0
run 3400
# Key,Data Function End

#####  Subkey Generation State  #####
force -freeze sim:/lblock_final/CLK 0 0
force -freeze sim:/lblock_final/NEW_KEY 0 0
force -freeze sim:/lblock_final/NEW_DATA 0 0
force -freeze sim:/lblock_final/RST 1 0
run 50
force -freeze sim:/lblock_final/X_IN 0000000000000000000000000000000000000000000000000000000000000000 0
force -freeze sim:/lblock_final/K_IN 00000000000000000000000000000000000000000000000000000000000000000000000000000000 0
force -freeze sim:/lblock_final/RST 0 0
force -freeze sim:/lblock_final/EN_DEC 1 0
force -freeze sim:/lblock_final/NEW_DATA 1 0
force -freeze sim:/lblock_final/NEW_KEY 1 0
run
force -freeze sim:/lblock_final/CLK 1 0, 0 {50 ps} -r 100
force -freeze sim:/lblock_final/NEW_DATA 0 0
force -freeze sim:/lblock_final/NEW_KEY 0 0
run 2500
# Key,Data Function Start
force -freeze sim:/lblock_final/X_IN 0000000000000000000000000000000000000000000000000000000000000000 0
force -freeze sim:/lblock_final/K_IN 00000000000000000000000000000000000000000000000000000000000000000000000000000000 0
force -freeze sim:/lblock_final/RST 0 0
force -freeze sim:/lblock_final/EN_DEC 1 0
force -freeze sim:/lblock_final/NEW_DATA 1 0
force -freeze sim:/lblock_final/NEW_KEY 1 0
run
force -freeze sim:/lblock_final/CLK 1 0, 0 {50 ps} -r 100
force -freeze sim:/lblock_final/NEW_DATA 0 0
force -freeze sim:/lblock_final/NEW_KEY 0 0
run 6600
force -freeze sim:/lblock_final/NEW_DATA 1 0
force -freeze sim:/lblock_final/EN_DEC 0 0
force -freeze sim:/lblock_final/X_IN 1100001000011000000110000101001100001000111001110101101111001101 0
run
force -freeze sim:/lblock_final/NEW_DATA 0 0
run 3400
# Key,Data Function End

#####  Subkey Generation State  #####
force -freeze sim:/lblock_final/CLK 0 0
force -freeze sim:/lblock_final/NEW_KEY 0 0
force -freeze sim:/lblock_final/NEW_DATA 0 0
force -freeze sim:/lblock_final/RST 1 0
run 50
force -freeze sim:/lblock_final/X_IN 0000000000000000000000000000000000000000000000000000000000000000 0
force -freeze sim:/lblock_final/K_IN 00000000000000000000000000000000000000000000000000000000000000000000000000000000 0
force -freeze sim:/lblock_final/RST 0 0
force -freeze sim:/lblock_final/EN_DEC 1 0
force -freeze sim:/lblock_final/NEW_DATA 1 0
force -freeze sim:/lblock_final/NEW_KEY 1 0
run
force -freeze sim:/lblock_final/CLK 1 0, 0 {50 ps} -r 100
force -freeze sim:/lblock_final/NEW_DATA 0 0
force -freeze sim:/lblock_final/NEW_KEY 0 0
run 2500
# Data Function Start
force -freeze sim:/lblock_final/X_IN 1100001000011000000110000101001100001000111001110101101111001101 0
force -freeze sim:/lblock_final/RST 0 0
force -freeze sim:/lblock_final/EN_DEC 0 0
force -freeze sim:/lblock_final/NEW_DATA 1 0
run
force -freeze sim:/lblock_final/CLK 1 0, 0 {50 ps} -r 100
force -freeze sim:/lblock_final/NEW_DATA 0 0
run 3400
force -freeze sim:/lblock_final/NEW_DATA 1 0
force -freeze sim:/lblock_final/EN_DEC 1 0
force -freeze sim:/lblock_final/X_IN 0000000000000000000000000000000000000000000000000000000000000000 0
run
force -freeze sim:/lblock_final/NEW_DATA 0 0
run 3400
# Data Function End

#####  Data Processing State  #####
force -freeze sim:/lblock_final/CLK 0 0
force -freeze sim:/lblock_final/NEW_KEY 0 0
force -freeze sim:/lblock_final/NEW_DATA 0 0
force -freeze sim:/lblock_final/RST 1 0
run 50
force -freeze sim:/lblock_final/X_IN 0000000000000000000000000000000000000000000000000000000000000000 0
force -freeze sim:/lblock_final/K_IN 00000000000000000000000000000000000000000000000000000000000000000000000000000000 0
force -freeze sim:/lblock_final/RST 0 0
force -freeze sim:/lblock_final/EN_DEC 1 0
force -freeze sim:/lblock_final/NEW_DATA 1 0
force -freeze sim:/lblock_final/NEW_KEY 1 0
run
force -freeze sim:/lblock_final/CLK 1 0, 0 {50 ps} -r 100
force -freeze sim:/lblock_final/NEW_DATA 0 0
force -freeze sim:/lblock_final/NEW_KEY 0 0
run 4000
# Key,Data Function Start
force -freeze sim:/lblock_final/X_IN 0000000000000000000000000000000000000000000000000000000000000000 0
force -freeze sim:/lblock_final/K_IN 00000000000000000000000000000000000000000000000000000000000000000000000000000000 0
force -freeze sim:/lblock_final/RST 0 0
force -freeze sim:/lblock_final/EN_DEC 1 0
force -freeze sim:/lblock_final/NEW_DATA 1 0
force -freeze sim:/lblock_final/NEW_KEY 1 0
run
force -freeze sim:/lblock_final/CLK 1 0, 0 {50 ps} -r 100
force -freeze sim:/lblock_final/NEW_DATA 0 0
force -freeze sim:/lblock_final/NEW_KEY 0 0
run 6600
force -freeze sim:/lblock_final/NEW_DATA 1 0
force -freeze sim:/lblock_final/EN_DEC 0 0
force -freeze sim:/lblock_final/X_IN 1100001000011000000110000101001100001000111001110101101111001101 0
run
force -freeze sim:/lblock_final/NEW_DATA 0 0
run 3400
# Key,Data Function End

#####  Data Processing State  #####
force -freeze sim:/lblock_final/CLK 0 0
force -freeze sim:/lblock_final/NEW_KEY 0 0
force -freeze sim:/lblock_final/NEW_DATA 0 0
force -freeze sim:/lblock_final/RST 1 0
run 50
force -freeze sim:/lblock_final/X_IN 0000000000000000000000000000000000000000000000000000000000000000 0
force -freeze sim:/lblock_final/K_IN 00000000000000000000000000000000000000000000000000000000000000000000000000000000 0
force -freeze sim:/lblock_final/RST 0 0
force -freeze sim:/lblock_final/EN_DEC 1 0
force -freeze sim:/lblock_final/NEW_DATA 1 0
force -freeze sim:/lblock_final/NEW_KEY 1 0
run
force -freeze sim:/lblock_final/CLK 1 0, 0 {50 ps} -r 100
force -freeze sim:/lblock_final/NEW_DATA 0 0
force -freeze sim:/lblock_final/NEW_KEY 0 0
run 4000
# Data Function Start
force -freeze sim:/lblock_final/X_IN 1100001000011000000110000101001100001000111001110101101111001101 0
force -freeze sim:/lblock_final/RST 0 0
force -freeze sim:/lblock_final/EN_DEC 0 0
force -freeze sim:/lblock_final/NEW_DATA 1 0
run
force -freeze sim:/lblock_final/CLK 1 0, 0 {50 ps} -r 100
force -freeze sim:/lblock_final/NEW_DATA 0 0
run 3400
force -freeze sim:/lblock_final/NEW_DATA 1 0
force -freeze sim:/lblock_final/EN_DEC 1 0
force -freeze sim:/lblock_final/X_IN 0000000000000000000000000000000000000000000000000000000000000000 0
run
force -freeze sim:/lblock_final/NEW_DATA 0 0
run 3400
# Data Function End

#####  Output Ready State  #####
force -freeze sim:/lblock_final/CLK 0 0
force -freeze sim:/lblock_final/NEW_KEY 0 0
force -freeze sim:/lblock_final/NEW_DATA 0 0
force -freeze sim:/lblock_final/RST 1 0
run 50
force -freeze sim:/lblock_final/X_IN 0000000000000000000000000000000000000000000000000000000000000000 0
force -freeze sim:/lblock_final/K_IN 00000000000000000000000000000000000000000000000000000000000000000000000000000000 0
force -freeze sim:/lblock_final/RST 0 0
force -freeze sim:/lblock_final/EN_DEC 1 0
force -freeze sim:/lblock_final/NEW_DATA 1 0
force -freeze sim:/lblock_final/NEW_KEY 1 0
run
force -freeze sim:/lblock_final/CLK 1 0, 0 {50 ps} -r 100
force -freeze sim:/lblock_final/NEW_DATA 0 0
force -freeze sim:/lblock_final/NEW_KEY 0 0
run 6400
# Key,Data Function Start
force -freeze sim:/lblock_final/X_IN 0000000000000000000000000000000000000000000000000000000000000000 0
force -freeze sim:/lblock_final/K_IN 00000000000000000000000000000000000000000000000000000000000000000000000000000000 0
force -freeze sim:/lblock_final/RST 0 0
force -freeze sim:/lblock_final/EN_DEC 1 0
force -freeze sim:/lblock_final/NEW_DATA 1 0
force -freeze sim:/lblock_final/NEW_KEY 1 0
run
force -freeze sim:/lblock_final/CLK 1 0, 0 {50 ps} -r 100
force -freeze sim:/lblock_final/NEW_DATA 0 0
force -freeze sim:/lblock_final/NEW_KEY 0 0
run 6600
force -freeze sim:/lblock_final/NEW_DATA 1 0
force -freeze sim:/lblock_final/EN_DEC 0 0
force -freeze sim:/lblock_final/X_IN 1100001000011000000110000101001100001000111001110101101111001101 0
run
force -freeze sim:/lblock_final/NEW_DATA 0 0
run 3400
# Key,Data Function End

#####  Output Ready State  #####
force -freeze sim:/lblock_final/CLK 0 0
force -freeze sim:/lblock_final/NEW_KEY 0 0
force -freeze sim:/lblock_final/NEW_DATA 0 0
force -freeze sim:/lblock_final/RST 1 0
run 50
force -freeze sim:/lblock_final/X_IN 0000000000000000000000000000000000000000000000000000000000000000 0
force -freeze sim:/lblock_final/K_IN 00000000000000000000000000000000000000000000000000000000000000000000000000000000 0
force -freeze sim:/lblock_final/RST 0 0
force -freeze sim:/lblock_final/EN_DEC 1 0
force -freeze sim:/lblock_final/NEW_DATA 1 0
force -freeze sim:/lblock_final/NEW_KEY 1 0
run
force -freeze sim:/lblock_final/CLK 1 0, 0 {50 ps} -r 100
force -freeze sim:/lblock_final/NEW_DATA 0 0
force -freeze sim:/lblock_final/NEW_KEY 0 0
run 6400
# Data Function Start
force -freeze sim:/lblock_final/X_IN 1100001000011000000110000101001100001000111001110101101111001101 0
force -freeze sim:/lblock_final/RST 0 0
force -freeze sim:/lblock_final/EN_DEC 0 0
force -freeze sim:/lblock_final/NEW_DATA 1 0
run
force -freeze sim:/lblock_final/CLK 1 0, 0 {50 ps} -r 100
force -freeze sim:/lblock_final/NEW_DATA 0 0
run 3400
force -freeze sim:/lblock_final/NEW_DATA 1 0
force -freeze sim:/lblock_final/EN_DEC 1 0
force -freeze sim:/lblock_final/X_IN 0000000000000000000000000000000000000000000000000000000000000000 0
run
force -freeze sim:/lblock_final/NEW_DATA 0 0
run 3400
# Data Function End