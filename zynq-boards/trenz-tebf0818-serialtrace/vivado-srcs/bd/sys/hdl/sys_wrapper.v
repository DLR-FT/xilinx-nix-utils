//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.2.1 (lin64) Build 6403652 Thu Mar 19 13:47:00 MDT 2026
//Date        : Fri Dec 11 17:02:31 2026
//Host        : ft-ssy-avs012 running 64-bit NixOS 26.05 (Yarara)
//Command     : generate_target sys_wrapper.bd
//Design      : sys_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module sys_wrapper
   (LED,
    SERIAL_REFCLK_N,
    SERIAL_REFCLK_P,
    SERIAL_TX_N,
    SERIAL_TX_P);
  output [3:0]LED;
  input SERIAL_REFCLK_N;
  input SERIAL_REFCLK_P;
  output [0:1]SERIAL_TX_N;
  output [0:1]SERIAL_TX_P;

  wire [3:0]LED;
  wire SERIAL_REFCLK_N;
  wire SERIAL_REFCLK_P;
  wire [0:1]SERIAL_TX_N;
  wire [0:1]SERIAL_TX_P;

  sys sys_i
       (.LED(LED),
        .SERIAL_REFCLK_N(SERIAL_REFCLK_N),
        .SERIAL_REFCLK_P(SERIAL_REFCLK_P),
        .SERIAL_TX_N(SERIAL_TX_N),
        .SERIAL_TX_P(SERIAL_TX_P));
endmodule
