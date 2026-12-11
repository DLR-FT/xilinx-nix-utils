create_clock -period 6.400 -name SERIAL_REFCLK [get_ports SERIAL_REFCLK_P];         # 156.25 MHz MGTREFCLK0

set_property -dict { LOC Y6 } [get_ports SERIAL_REFCLK_P];                          # B224_CLK0_P
set_property -dict { LOC Y5 } [get_ports SERIAL_REFCLK_N];                          # B224_CLK0_N

set_property -dict { LOC W4 } [get_ports SERIAL_TX_P[0]];                           # B224_TX0_P
set_property -dict { LOC W3 } [get_ports SERIAL_TX_N[0]];                           # B224_TX0_N
set_property -dict { LOC U4 } [get_ports SERIAL_TX_P[1]];                           # B224_TX1_P
set_property -dict { LOC U3 } [get_ports SERIAL_TX_N[1]];                           # B224_TX1_N

set_property -dict { LOC Y8 IOSTANDARD LVCMOS12 } [get_ports LED[0]];               # B65_L1_N
set_property -dict { LOC W8 IOSTANDARD LVCMOS12 } [get_ports LED[1]];               # B65_L1_P
set_property -dict { LOC T7 IOSTANDARD LVCMOS12 } [get_ports LED[2]];               # B65_L5_N
set_property -dict { LOC R7 IOSTANDARD LVCMOS12 } [get_ports LED[3]];               # B65_L5_P

# set_property -dict { LOC W9 IOSTANDARD LVCMOS12 } [get_ports DBG_SYS_CLK];          # B65_T0
# set_property -dict { LOC H2 IOSTANDARD LVCMOS12 } [get_ports DBG_TRACE_CLK];        # B65_T1
# set_property -dict { LOC P9 IOSTANDARD LVCMOS12 } [get_ports DBG_SERIAL_REFCLK];    # B65_T2
# set_property -dict { LOC K5 IOSTANDARD LVCMOS12 } [get_ports DBG_SERIAL_USER_CLK];  # B65_T3

# set_property -dict { LOC C7 IOSTANDARD LVCMOS12 } [get_ports PMOD_DIR[0]];          # B66_T3
# set_property -dict { LOC G4 IOSTANDARD LVCMOS12 } [get_ports PMOD_DIR[1]];          # B66_T0
# set_property -dict { LOC D2 IOSTANDARD LVCMOS12 } [get_ports PMOD_DIR[2]];          # B66_T1
# set_property -dict { LOC E7 IOSTANDARD LVCMOS12 } [get_ports PMOD_DIR[3]];          # B66_T2
