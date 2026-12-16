create_clock -period 6.400 -name SERIAL_REFCLK [get_ports SERIAL_REFCLK_P];         # 156.25 MHz MGTREFCLK0

set_property -dict { LOC G8 } [get_ports SERIAL_REFCLK_P];                          # FMC_HPC0_GBTCLK0_M2C_P, B229
set_property -dict { LOC G7 } [get_ports SERIAL_REFCLK_N];                          # FMC_HPC0_GBTCLK0_M2C_N, B229

set_property -dict { LOC G4 } [get_ports SERIAL_TX_P[0]];                           # FMC_HPC0_DP0_C2M_P, B229
set_property -dict { LOC G3 } [get_ports SERIAL_TX_N[0]];                           # FMC_HPC0_DP0_C2M_N, B229
set_property -dict { LOC H6 } [get_ports SERIAL_TX_P[1]];                           # FMC_HPC0_DP1_C2M_P, B229
set_property -dict { LOC H5 } [get_ports SERIAL_TX_N[1]];                           # FMC_HPC0_DP1_C2M_P, B229

set_property -dict { LOC V11 IOSTANDARD LVCMOS18 } [get_ports LED[0]];              # FMC_HPC0_LA33_N
set_property -dict { LOC V12 IOSTANDARD LVCMOS18 } [get_ports LED[1]];              # FMC_HPC0_LA33_P
set_property -dict { LOC T11 IOSTANDARD LVCMOS18 } [get_ports LED[2]];              # FMC_HPC0_LA32_N
set_property -dict { LOC U11 IOSTANDARD LVCMOS18 } [get_ports LED[3]];              # FMC_HPC0_LA32_P