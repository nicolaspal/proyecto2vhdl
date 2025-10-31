-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus II 64-Bit"
-- VERSION "Version 13.1.0 Build 162 10/23/2013 SJ Web Edition"

-- DATE "10/30/2025 15:35:28"

-- 
-- Device: Altera EP3C16F484C6 Package FBGA484
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY CYCLONEIII;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE CYCLONEIII.CYCLONEIII_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	top_vending IS
    PORT (
	CLOCK_50 : IN std_logic;
	SW : IN std_logic_vector(9 DOWNTO 0);
	KEY : IN std_logic_vector(2 DOWNTO 0);
	HEX0 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX1 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX2 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX3 : BUFFER std_logic_vector(6 DOWNTO 0);
	LEDG : BUFFER std_logic_vector(9 DOWNTO 0);
	GPIO_0 : BUFFER std_logic;
	GPIO_1 : BUFFER std_logic;
	GPIO_2 : BUFFER std_logic
	);
END top_vending;

-- Design Ports Information
-- SW[4]	=>  Location: PIN_G5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[5]	=>  Location: PIN_J7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[6]	=>  Location: PIN_H7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[7]	=>  Location: PIN_E3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[0]	=>  Location: PIN_E11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[1]	=>  Location: PIN_F11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[2]	=>  Location: PIN_H12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[3]	=>  Location: PIN_H13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[4]	=>  Location: PIN_G12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[5]	=>  Location: PIN_F12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[6]	=>  Location: PIN_F13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[0]	=>  Location: PIN_A13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[1]	=>  Location: PIN_B13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[2]	=>  Location: PIN_C13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[3]	=>  Location: PIN_A14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[4]	=>  Location: PIN_B14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[5]	=>  Location: PIN_E14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[6]	=>  Location: PIN_A15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[0]	=>  Location: PIN_D15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[1]	=>  Location: PIN_A16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[2]	=>  Location: PIN_B16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[3]	=>  Location: PIN_E15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[4]	=>  Location: PIN_A17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[5]	=>  Location: PIN_B17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[6]	=>  Location: PIN_F14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[0]	=>  Location: PIN_B18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[1]	=>  Location: PIN_F15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[2]	=>  Location: PIN_A19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[3]	=>  Location: PIN_B19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[4]	=>  Location: PIN_C19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[5]	=>  Location: PIN_D19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[6]	=>  Location: PIN_G15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDG[0]	=>  Location: PIN_J1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDG[1]	=>  Location: PIN_J2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDG[2]	=>  Location: PIN_J3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDG[3]	=>  Location: PIN_H1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDG[4]	=>  Location: PIN_F2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDG[5]	=>  Location: PIN_E1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDG[6]	=>  Location: PIN_C1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDG[7]	=>  Location: PIN_C2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDG[8]	=>  Location: PIN_B2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDG[9]	=>  Location: PIN_B1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- GPIO_0	=>  Location: PIN_AB16,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- GPIO_1	=>  Location: PIN_U7,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- GPIO_2	=>  Location: PIN_W6,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- SW[0]	=>  Location: PIN_J6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[1]	=>  Location: PIN_H5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[3]	=>  Location: PIN_G4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[2]	=>  Location: PIN_H6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[8]	=>  Location: PIN_E4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- CLOCK_50	=>  Location: PIN_G21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[9]	=>  Location: PIN_D2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[2]	=>  Location: PIN_F1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[1]	=>  Location: PIN_G3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[0]	=>  Location: PIN_H2,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF top_vending IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_CLOCK_50 : std_logic;
SIGNAL ww_SW : std_logic_vector(9 DOWNTO 0);
SIGNAL ww_KEY : std_logic_vector(2 DOWNTO 0);
SIGNAL ww_HEX0 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX1 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX2 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX3 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_LEDG : std_logic_vector(9 DOWNTO 0);
SIGNAL ww_GPIO_0 : std_logic;
SIGNAL ww_GPIO_1 : std_logic;
SIGNAL ww_GPIO_2 : std_logic;
SIGNAL \CLOCK_50~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \SW[4]~input_o\ : std_logic;
SIGNAL \SW[5]~input_o\ : std_logic;
SIGNAL \SW[6]~input_o\ : std_logic;
SIGNAL \SW[7]~input_o\ : std_logic;
SIGNAL \HEX0[0]~output_o\ : std_logic;
SIGNAL \HEX0[1]~output_o\ : std_logic;
SIGNAL \HEX0[2]~output_o\ : std_logic;
SIGNAL \HEX0[3]~output_o\ : std_logic;
SIGNAL \HEX0[4]~output_o\ : std_logic;
SIGNAL \HEX0[5]~output_o\ : std_logic;
SIGNAL \HEX0[6]~output_o\ : std_logic;
SIGNAL \HEX1[0]~output_o\ : std_logic;
SIGNAL \HEX1[1]~output_o\ : std_logic;
SIGNAL \HEX1[2]~output_o\ : std_logic;
SIGNAL \HEX1[3]~output_o\ : std_logic;
SIGNAL \HEX1[4]~output_o\ : std_logic;
SIGNAL \HEX1[5]~output_o\ : std_logic;
SIGNAL \HEX1[6]~output_o\ : std_logic;
SIGNAL \HEX2[0]~output_o\ : std_logic;
SIGNAL \HEX2[1]~output_o\ : std_logic;
SIGNAL \HEX2[2]~output_o\ : std_logic;
SIGNAL \HEX2[3]~output_o\ : std_logic;
SIGNAL \HEX2[4]~output_o\ : std_logic;
SIGNAL \HEX2[5]~output_o\ : std_logic;
SIGNAL \HEX2[6]~output_o\ : std_logic;
SIGNAL \HEX3[0]~output_o\ : std_logic;
SIGNAL \HEX3[1]~output_o\ : std_logic;
SIGNAL \HEX3[2]~output_o\ : std_logic;
SIGNAL \HEX3[3]~output_o\ : std_logic;
SIGNAL \HEX3[4]~output_o\ : std_logic;
SIGNAL \HEX3[5]~output_o\ : std_logic;
SIGNAL \HEX3[6]~output_o\ : std_logic;
SIGNAL \LEDG[0]~output_o\ : std_logic;
SIGNAL \LEDG[1]~output_o\ : std_logic;
SIGNAL \LEDG[2]~output_o\ : std_logic;
SIGNAL \LEDG[3]~output_o\ : std_logic;
SIGNAL \LEDG[4]~output_o\ : std_logic;
SIGNAL \LEDG[5]~output_o\ : std_logic;
SIGNAL \LEDG[6]~output_o\ : std_logic;
SIGNAL \LEDG[7]~output_o\ : std_logic;
SIGNAL \LEDG[8]~output_o\ : std_logic;
SIGNAL \LEDG[9]~output_o\ : std_logic;
SIGNAL \GPIO_0~output_o\ : std_logic;
SIGNAL \GPIO_1~output_o\ : std_logic;
SIGNAL \GPIO_2~output_o\ : std_logic;
SIGNAL \CLOCK_50~input_o\ : std_logic;
SIGNAL \CLOCK_50~inputclkctrl_outclk\ : std_logic;
SIGNAL \clkdiv|Add0~0_combout\ : std_logic;
SIGNAL \SW[9]~input_o\ : std_logic;
SIGNAL \clkdiv|Add0~1\ : std_logic;
SIGNAL \clkdiv|Add0~2_combout\ : std_logic;
SIGNAL \clkdiv|Add0~3\ : std_logic;
SIGNAL \clkdiv|Add0~4_combout\ : std_logic;
SIGNAL \clkdiv|Add0~5\ : std_logic;
SIGNAL \clkdiv|Add0~6_combout\ : std_logic;
SIGNAL \clkdiv|Add0~7\ : std_logic;
SIGNAL \clkdiv|Add0~8_combout\ : std_logic;
SIGNAL \clkdiv|Add0~9\ : std_logic;
SIGNAL \clkdiv|Add0~10_combout\ : std_logic;
SIGNAL \clkdiv|Add0~11\ : std_logic;
SIGNAL \clkdiv|Add0~12_combout\ : std_logic;
SIGNAL \clkdiv|Add0~13\ : std_logic;
SIGNAL \clkdiv|Add0~14_combout\ : std_logic;
SIGNAL \clkdiv|counter~11_combout\ : std_logic;
SIGNAL \clkdiv|Add0~15\ : std_logic;
SIGNAL \clkdiv|Add0~16_combout\ : std_logic;
SIGNAL \clkdiv|Add0~17\ : std_logic;
SIGNAL \clkdiv|Add0~18_combout\ : std_logic;
SIGNAL \clkdiv|Equal0~5_combout\ : std_logic;
SIGNAL \clkdiv|Equal0~7_combout\ : std_logic;
SIGNAL \clkdiv|Equal0~6_combout\ : std_logic;
SIGNAL \clkdiv|Add0~19\ : std_logic;
SIGNAL \clkdiv|Add0~20_combout\ : std_logic;
SIGNAL \clkdiv|Add0~21\ : std_logic;
SIGNAL \clkdiv|Add0~22_combout\ : std_logic;
SIGNAL \clkdiv|Add0~23\ : std_logic;
SIGNAL \clkdiv|Add0~24_combout\ : std_logic;
SIGNAL \clkdiv|counter~10_combout\ : std_logic;
SIGNAL \clkdiv|Add0~25\ : std_logic;
SIGNAL \clkdiv|Add0~26_combout\ : std_logic;
SIGNAL \clkdiv|counter~9_combout\ : std_logic;
SIGNAL \clkdiv|Equal0~3_combout\ : std_logic;
SIGNAL \clkdiv|Add0~27\ : std_logic;
SIGNAL \clkdiv|Add0~28_combout\ : std_logic;
SIGNAL \clkdiv|counter~8_combout\ : std_logic;
SIGNAL \clkdiv|Add0~29\ : std_logic;
SIGNAL \clkdiv|Add0~30_combout\ : std_logic;
SIGNAL \clkdiv|counter~7_combout\ : std_logic;
SIGNAL \clkdiv|Add0~31\ : std_logic;
SIGNAL \clkdiv|Add0~32_combout\ : std_logic;
SIGNAL \clkdiv|Add0~33\ : std_logic;
SIGNAL \clkdiv|Add0~34_combout\ : std_logic;
SIGNAL \clkdiv|counter~6_combout\ : std_logic;
SIGNAL \clkdiv|Equal0~2_combout\ : std_logic;
SIGNAL \clkdiv|Add0~35\ : std_logic;
SIGNAL \clkdiv|Add0~36_combout\ : std_logic;
SIGNAL \clkdiv|Add0~37\ : std_logic;
SIGNAL \clkdiv|Add0~38_combout\ : std_logic;
SIGNAL \clkdiv|counter~5_combout\ : std_logic;
SIGNAL \clkdiv|Add0~39\ : std_logic;
SIGNAL \clkdiv|Add0~40_combout\ : std_logic;
SIGNAL \clkdiv|counter~4_combout\ : std_logic;
SIGNAL \clkdiv|Add0~41\ : std_logic;
SIGNAL \clkdiv|Add0~42_combout\ : std_logic;
SIGNAL \clkdiv|counter~3_combout\ : std_logic;
SIGNAL \clkdiv|Add0~43\ : std_logic;
SIGNAL \clkdiv|Add0~44_combout\ : std_logic;
SIGNAL \clkdiv|counter~2_combout\ : std_logic;
SIGNAL \clkdiv|Add0~45\ : std_logic;
SIGNAL \clkdiv|Add0~46_combout\ : std_logic;
SIGNAL \clkdiv|counter~1_combout\ : std_logic;
SIGNAL \clkdiv|Add0~47\ : std_logic;
SIGNAL \clkdiv|Add0~48_combout\ : std_logic;
SIGNAL \clkdiv|Add0~49\ : std_logic;
SIGNAL \clkdiv|Add0~50_combout\ : std_logic;
SIGNAL \clkdiv|counter~0_combout\ : std_logic;
SIGNAL \clkdiv|Equal0~0_combout\ : std_logic;
SIGNAL \clkdiv|Equal0~1_combout\ : std_logic;
SIGNAL \clkdiv|Equal0~4_combout\ : std_logic;
SIGNAL \clkdiv|Equal0~8_combout\ : std_logic;
SIGNAL \clkdiv|tick_reg~q\ : std_logic;
SIGNAL \SW[2]~input_o\ : std_logic;
SIGNAL \SW[3]~input_o\ : std_logic;
SIGNAL \selector|Mux0~0_combout\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \key_sync[0]~2_combout\ : std_logic;
SIGNAL \coins|Add1~9\ : std_logic;
SIGNAL \coins|Add1~11\ : std_logic;
SIGNAL \coins|Add1~12_combout\ : std_logic;
SIGNAL \coins|Add1~1\ : std_logic;
SIGNAL \coins|Add1~3\ : std_logic;
SIGNAL \coins|Add1~4_combout\ : std_logic;
SIGNAL \coins|Add0~5\ : std_logic;
SIGNAL \coins|Add0~6_combout\ : std_logic;
SIGNAL \coins|saldo_reg~8_combout\ : std_logic;
SIGNAL \coins|Add0~7\ : std_logic;
SIGNAL \coins|Add0~9\ : std_logic;
SIGNAL \coins|Add0~11\ : std_logic;
SIGNAL \coins|Add0~13\ : std_logic;
SIGNAL \coins|Add0~14_combout\ : std_logic;
SIGNAL \coins|saldo_reg[7]~1_combout\ : std_logic;
SIGNAL \coins|saldo_reg[7]~2_combout\ : std_logic;
SIGNAL \coins|process_0~3_combout\ : std_logic;
SIGNAL \coins|process_0~4_combout\ : std_logic;
SIGNAL \coins|process_0~5_combout\ : std_logic;
SIGNAL \coins|Add0~0_combout\ : std_logic;
SIGNAL \coins|saldo_reg~6_combout\ : std_logic;
SIGNAL \coins|Add0~1\ : std_logic;
SIGNAL \coins|Add0~2_combout\ : std_logic;
SIGNAL \coins|Add1~0_combout\ : std_logic;
SIGNAL \coins|saldo_reg~10_combout\ : std_logic;
SIGNAL \coins|Add0~3\ : std_logic;
SIGNAL \coins|Add0~4_combout\ : std_logic;
SIGNAL \coins|Add1~2_combout\ : std_logic;
SIGNAL \coins|saldo_reg~9_combout\ : std_logic;
SIGNAL \coins|process_0~0_combout\ : std_logic;
SIGNAL \coins|process_0~1_combout\ : std_logic;
SIGNAL \KEY[1]~input_o\ : std_logic;
SIGNAL \key_sync[1]~1_combout\ : std_logic;
SIGNAL \coins|process_0~2_combout\ : std_logic;
SIGNAL \coins|saldo_reg[2]~0_combout\ : std_logic;
SIGNAL \coins|Add1~10_combout\ : std_logic;
SIGNAL \coins|Add0~12_combout\ : std_logic;
SIGNAL \coins|saldo_reg[6]~3_combout\ : std_logic;
SIGNAL \coins|saldo_reg[6]~4_combout\ : std_logic;
SIGNAL \SW[1]~input_o\ : std_logic;
SIGNAL \selector|Mux1~0_combout\ : std_logic;
SIGNAL \SW[0]~input_o\ : std_logic;
SIGNAL \selector|Mux2~0_combout\ : std_logic;
SIGNAL \selector|Mux3~0_combout\ : std_logic;
SIGNAL \selector|Mux4~0_combout\ : std_logic;
SIGNAL \selector|Mux5~0_combout\ : std_logic;
SIGNAL \stocker|LessThan1~1_cout\ : std_logic;
SIGNAL \stocker|LessThan1~3_cout\ : std_logic;
SIGNAL \stocker|LessThan1~5_cout\ : std_logic;
SIGNAL \stocker|LessThan1~7_cout\ : std_logic;
SIGNAL \stocker|LessThan1~9_cout\ : std_logic;
SIGNAL \stocker|LessThan1~11_cout\ : std_logic;
SIGNAL \stocker|LessThan1~12_combout\ : std_logic;
SIGNAL \KEY[2]~input_o\ : std_logic;
SIGNAL \key_sync[2]~0_combout\ : std_logic;
SIGNAL \buy_pulse~combout\ : std_logic;
SIGNAL \stocker|stock_ram[15][0]~feeder_combout\ : std_logic;
SIGNAL \stocker|Decoder0~16_combout\ : std_logic;
SIGNAL \stocker|Decoder0~25_combout\ : std_logic;
SIGNAL \stocker|stock_ram[15][0]~q\ : std_logic;
SIGNAL \stocker|Decoder0~12_combout\ : std_logic;
SIGNAL \stocker|Decoder0~22_combout\ : std_logic;
SIGNAL \stocker|stock_ram[13][0]~q\ : std_logic;
SIGNAL \stocker|Decoder0~14_combout\ : std_logic;
SIGNAL \stocker|Decoder0~24_combout\ : std_logic;
SIGNAL \stocker|stock_ram[12][0]~q\ : std_logic;
SIGNAL \stocker|stock_ram[14][0]~feeder_combout\ : std_logic;
SIGNAL \stocker|Decoder0~9_combout\ : std_logic;
SIGNAL \stocker|Decoder0~10_combout\ : std_logic;
SIGNAL \stocker|Decoder0~23_combout\ : std_logic;
SIGNAL \stocker|stock_ram[14][0]~q\ : std_logic;
SIGNAL \stocker|Mux3~7_combout\ : std_logic;
SIGNAL \stocker|Mux3~8_combout\ : std_logic;
SIGNAL \stocker|stock_ram[11][0]~feeder_combout\ : std_logic;
SIGNAL \stocker|Decoder0~6_combout\ : std_logic;
SIGNAL \stocker|Decoder0~7_combout\ : std_logic;
SIGNAL \stocker|Decoder0~8_combout\ : std_logic;
SIGNAL \stocker|stock_ram[11][0]~q\ : std_logic;
SIGNAL \stocker|Decoder0~0_combout\ : std_logic;
SIGNAL \stocker|Decoder0~1_combout\ : std_logic;
SIGNAL \stocker|stock_ram[10][0]~q\ : std_logic;
SIGNAL \stocker|Decoder0~4_combout\ : std_logic;
SIGNAL \stocker|Decoder0~5_combout\ : std_logic;
SIGNAL \stocker|stock_ram[8][0]~q\ : std_logic;
SIGNAL \stocker|stock_ram[9][0]~feeder_combout\ : std_logic;
SIGNAL \stocker|Decoder0~2_combout\ : std_logic;
SIGNAL \stocker|Decoder0~3_combout\ : std_logic;
SIGNAL \stocker|stock_ram[9][0]~q\ : std_logic;
SIGNAL \stocker|Mux3~0_combout\ : std_logic;
SIGNAL \stocker|Mux3~1_combout\ : std_logic;
SIGNAL \stocker|stock_ram[5][0]~feeder_combout\ : std_logic;
SIGNAL \stocker|Decoder0~13_combout\ : std_logic;
SIGNAL \stocker|stock_ram[5][0]~q\ : std_logic;
SIGNAL \stocker|Decoder0~17_combout\ : std_logic;
SIGNAL \stocker|stock_ram[7][0]~q\ : std_logic;
SIGNAL \stocker|Decoder0~15_combout\ : std_logic;
SIGNAL \stocker|stock_ram[4][0]~q\ : std_logic;
SIGNAL \stocker|stock_ram[6][0]~feeder_combout\ : std_logic;
SIGNAL \stocker|Decoder0~11_combout\ : std_logic;
SIGNAL \stocker|stock_ram[6][0]~q\ : std_logic;
SIGNAL \stocker|Mux3~2_combout\ : std_logic;
SIGNAL \stocker|Mux3~3_combout\ : std_logic;
SIGNAL \stocker|stock_ram[2][0]~feeder_combout\ : std_logic;
SIGNAL \stocker|Decoder0~18_combout\ : std_logic;
SIGNAL \stocker|stock_ram[2][0]~q\ : std_logic;
SIGNAL \stocker|Decoder0~21_combout\ : std_logic;
SIGNAL \stocker|stock_ram[3][0]~q\ : std_logic;
SIGNAL \stocker|Decoder0~20_combout\ : std_logic;
SIGNAL \stocker|stock_ram[0][0]~q\ : std_logic;
SIGNAL \stocker|stock_ram[1][0]~feeder_combout\ : std_logic;
SIGNAL \stocker|Decoder0~19_combout\ : std_logic;
SIGNAL \stocker|stock_ram[1][0]~q\ : std_logic;
SIGNAL \stocker|Mux3~4_combout\ : std_logic;
SIGNAL \stocker|Mux3~5_combout\ : std_logic;
SIGNAL \stocker|Mux3~6_combout\ : std_logic;
SIGNAL \stocker|Mux3~9_combout\ : std_logic;
SIGNAL \stocker|Add1~2_combout\ : std_logic;
SIGNAL \stocker|stock_ram[14][1]~feeder_combout\ : std_logic;
SIGNAL \stocker|stock_ram[14][1]~q\ : std_logic;
SIGNAL \stocker|stock_ram[8][1]~q\ : std_logic;
SIGNAL \stocker|stock_ram[10][1]~feeder_combout\ : std_logic;
SIGNAL \stocker|stock_ram[10][1]~q\ : std_logic;
SIGNAL \stocker|Mux2~0_combout\ : std_logic;
SIGNAL \stocker|stock_ram[12][1]~feeder_combout\ : std_logic;
SIGNAL \stocker|stock_ram[12][1]~q\ : std_logic;
SIGNAL \stocker|Mux2~1_combout\ : std_logic;
SIGNAL \stocker|stock_ram[15][1]~feeder_combout\ : std_logic;
SIGNAL \stocker|stock_ram[15][1]~q\ : std_logic;
SIGNAL \stocker|stock_ram[13][1]~q\ : std_logic;
SIGNAL \stocker|stock_ram[9][1]~q\ : std_logic;
SIGNAL \stocker|stock_ram[11][1]~feeder_combout\ : std_logic;
SIGNAL \stocker|stock_ram[11][1]~q\ : std_logic;
SIGNAL \stocker|Mux2~7_combout\ : std_logic;
SIGNAL \stocker|Mux2~8_combout\ : std_logic;
SIGNAL \stocker|stock_ram[5][1]~feeder_combout\ : std_logic;
SIGNAL \stocker|stock_ram[5][1]~q\ : std_logic;
SIGNAL \stocker|stock_ram[7][1]~q\ : std_logic;
SIGNAL \stocker|stock_ram[1][1]~q\ : std_logic;
SIGNAL \stocker|stock_ram[3][1]~feeder_combout\ : std_logic;
SIGNAL \stocker|stock_ram[3][1]~q\ : std_logic;
SIGNAL \stocker|Mux2~2_combout\ : std_logic;
SIGNAL \stocker|Mux2~3_combout\ : std_logic;
SIGNAL \stocker|stock_ram[4][1]~feeder_combout\ : std_logic;
SIGNAL \stocker|stock_ram[4][1]~q\ : std_logic;
SIGNAL \stocker|stock_ram[6][1]~q\ : std_logic;
SIGNAL \stocker|stock_ram[0][1]~q\ : std_logic;
SIGNAL \stocker|stock_ram[2][1]~feeder_combout\ : std_logic;
SIGNAL \stocker|stock_ram[2][1]~q\ : std_logic;
SIGNAL \stocker|Mux2~4_combout\ : std_logic;
SIGNAL \stocker|Mux2~5_combout\ : std_logic;
SIGNAL \stocker|Mux2~6_combout\ : std_logic;
SIGNAL \stocker|Mux2~9_combout\ : std_logic;
SIGNAL \stocker|Add1~1_combout\ : std_logic;
SIGNAL \stocker|stock_ram[13][2]~q\ : std_logic;
SIGNAL \stocker|stock_ram[12][2]~feeder_combout\ : std_logic;
SIGNAL \stocker|stock_ram[12][2]~q\ : std_logic;
SIGNAL \stocker|stock_ram[8][2]~q\ : std_logic;
SIGNAL \stocker|stock_ram[9][2]~feeder_combout\ : std_logic;
SIGNAL \stocker|stock_ram[9][2]~q\ : std_logic;
SIGNAL \stocker|Mux1~0_combout\ : std_logic;
SIGNAL \stocker|Mux1~1_combout\ : std_logic;
SIGNAL \stocker|stock_ram[15][2]~feeder_combout\ : std_logic;
SIGNAL \stocker|stock_ram[15][2]~q\ : std_logic;
SIGNAL \stocker|stock_ram[11][2]~q\ : std_logic;
SIGNAL \stocker|stock_ram[10][2]~q\ : std_logic;
SIGNAL \stocker|stock_ram[14][2]~feeder_combout\ : std_logic;
SIGNAL \stocker|stock_ram[14][2]~q\ : std_logic;
SIGNAL \stocker|Mux1~7_combout\ : std_logic;
SIGNAL \stocker|Mux1~8_combout\ : std_logic;
SIGNAL \stocker|stock_ram[4][2]~feeder_combout\ : std_logic;
SIGNAL \stocker|stock_ram[4][2]~q\ : std_logic;
SIGNAL \stocker|stock_ram[5][2]~q\ : std_logic;
SIGNAL \stocker|stock_ram[0][2]~q\ : std_logic;
SIGNAL \stocker|stock_ram[1][2]~feeder_combout\ : std_logic;
SIGNAL \stocker|stock_ram[1][2]~q\ : std_logic;
SIGNAL \stocker|Mux1~4_combout\ : std_logic;
SIGNAL \stocker|Mux1~5_combout\ : std_logic;
SIGNAL \stocker|stock_ram[3][2]~q\ : std_logic;
SIGNAL \stocker|stock_ram[7][2]~q\ : std_logic;
SIGNAL \stocker|stock_ram[2][2]~q\ : std_logic;
SIGNAL \stocker|stock_ram[6][2]~feeder_combout\ : std_logic;
SIGNAL \stocker|stock_ram[6][2]~q\ : std_logic;
SIGNAL \stocker|Mux1~2_combout\ : std_logic;
SIGNAL \stocker|Mux1~3_combout\ : std_logic;
SIGNAL \stocker|Mux1~6_combout\ : std_logic;
SIGNAL \stocker|Mux1~9_combout\ : std_logic;
SIGNAL \stocker|Add1~0_combout\ : std_logic;
SIGNAL \stocker|stock_ram[15][3]~feeder_combout\ : std_logic;
SIGNAL \stocker|stock_ram[15][3]~q\ : std_logic;
SIGNAL \stocker|stock_ram[13][3]~q\ : std_logic;
SIGNAL \stocker|stock_ram[12][3]~q\ : std_logic;
SIGNAL \stocker|stock_ram[14][3]~feeder_combout\ : std_logic;
SIGNAL \stocker|stock_ram[14][3]~q\ : std_logic;
SIGNAL \stocker|Mux0~7_combout\ : std_logic;
SIGNAL \stocker|Mux0~8_combout\ : std_logic;
SIGNAL \stocker|stock_ram[2][3]~q\ : std_logic;
SIGNAL \stocker|stock_ram[3][3]~q\ : std_logic;
SIGNAL \stocker|stock_ram[0][3]~q\ : std_logic;
SIGNAL \stocker|stock_ram[1][3]~q\ : std_logic;
SIGNAL \stocker|Mux0~4_combout\ : std_logic;
SIGNAL \stocker|Mux0~5_combout\ : std_logic;
SIGNAL \stocker|stock_ram[6][3]~feeder_combout\ : std_logic;
SIGNAL \stocker|stock_ram[6][3]~q\ : std_logic;
SIGNAL \stocker|stock_ram[7][3]~q\ : std_logic;
SIGNAL \stocker|stock_ram[4][3]~q\ : std_logic;
SIGNAL \stocker|stock_ram[5][3]~feeder_combout\ : std_logic;
SIGNAL \stocker|stock_ram[5][3]~q\ : std_logic;
SIGNAL \stocker|Mux0~2_combout\ : std_logic;
SIGNAL \stocker|Mux0~3_combout\ : std_logic;
SIGNAL \stocker|Mux0~6_combout\ : std_logic;
SIGNAL \stocker|stock_ram[11][3]~feeder_combout\ : std_logic;
SIGNAL \stocker|stock_ram[11][3]~q\ : std_logic;
SIGNAL \stocker|stock_ram[10][3]~q\ : std_logic;
SIGNAL \stocker|stock_ram[8][3]~q\ : std_logic;
SIGNAL \stocker|stock_ram[9][3]~feeder_combout\ : std_logic;
SIGNAL \stocker|stock_ram[9][3]~q\ : std_logic;
SIGNAL \stocker|Mux0~0_combout\ : std_logic;
SIGNAL \stocker|Mux0~1_combout\ : std_logic;
SIGNAL \stocker|Mux0~9_combout\ : std_logic;
SIGNAL \stocker|LessThan2~0_combout\ : std_logic;
SIGNAL \stocker|process_0~0_combout\ : std_logic;
SIGNAL \stocker|Add4~0_combout\ : std_logic;
SIGNAL \stocker|timer_30s[0]~7_combout\ : std_logic;
SIGNAL \stocker|process_0~1_combout\ : std_logic;
SIGNAL \stocker|timer_30s[0]~9_combout\ : std_logic;
SIGNAL \stocker|timer_30s[0]~8_combout\ : std_logic;
SIGNAL \stocker|Add4~1\ : std_logic;
SIGNAL \stocker|Add4~2_combout\ : std_logic;
SIGNAL \stocker|timer_30s[1]~3_combout\ : std_logic;
SIGNAL \stocker|Add4~3\ : std_logic;
SIGNAL \stocker|Add4~4_combout\ : std_logic;
SIGNAL \stocker|timer_30s[2]~2_combout\ : std_logic;
SIGNAL \stocker|Add4~5\ : std_logic;
SIGNAL \stocker|Add4~6_combout\ : std_logic;
SIGNAL \stocker|timer_30s[3]~1_combout\ : std_logic;
SIGNAL \stocker|Add4~7\ : std_logic;
SIGNAL \stocker|Add4~8_combout\ : std_logic;
SIGNAL \stocker|timer_30s[4]~0_combout\ : std_logic;
SIGNAL \stocker|timer_30s[0]~6_combout\ : std_logic;
SIGNAL \stocker|Selector12~0_combout\ : std_logic;
SIGNAL \stocker|Selector12~1_combout\ : std_logic;
SIGNAL \stocker|state.WAITING~q\ : std_logic;
SIGNAL \stocker|cambio_timer[0]~0_combout\ : std_logic;
SIGNAL \stocker|cambio_timer[1]~1_combout\ : std_logic;
SIGNAL \stocker|cambio_timer[0]~2_combout\ : std_logic;
SIGNAL \stocker|Selector0~0_combout\ : std_logic;
SIGNAL \stocker|Selector0~1_combout\ : std_logic;
SIGNAL \stocker|show_cambio_reg~q\ : std_logic;
SIGNAL \coins|clear_prev~q\ : std_logic;
SIGNAL \coins|process_0~6_combout\ : std_logic;
SIGNAL \coins|Add1~5\ : std_logic;
SIGNAL \coins|Add1~6_combout\ : std_logic;
SIGNAL \coins|Add0~8_combout\ : std_logic;
SIGNAL \coins|saldo_reg~7_combout\ : std_logic;
SIGNAL \coins|Add1~7\ : std_logic;
SIGNAL \coins|Add1~8_combout\ : std_logic;
SIGNAL \coins|Add0~10_combout\ : std_logic;
SIGNAL \coins|saldo_reg~5_combout\ : std_logic;
SIGNAL \stocker|cambio_reg[0]~9\ : std_logic;
SIGNAL \stocker|cambio_reg[1]~11\ : std_logic;
SIGNAL \stocker|cambio_reg[2]~13\ : std_logic;
SIGNAL \stocker|cambio_reg[3]~15\ : std_logic;
SIGNAL \stocker|cambio_reg[4]~17\ : std_logic;
SIGNAL \stocker|cambio_reg[5]~18_combout\ : std_logic;
SIGNAL \stocker|cambio_reg[5]~19\ : std_logic;
SIGNAL \stocker|cambio_reg[6]~21\ : std_logic;
SIGNAL \stocker|cambio_reg[7]~22_combout\ : std_logic;
SIGNAL \stocker|cambio_reg[6]~20_combout\ : std_logic;
SIGNAL \SW[8]~input_o\ : std_logic;
SIGNAL \saldo_sel|mostrar_cambio~0_combout\ : std_logic;
SIGNAL \saldo_sel|mostrar_cambio~q\ : std_logic;
SIGNAL \saldo_sel|LessThan1~0_combout\ : std_logic;
SIGNAL \saldo_sel|LessThan1~1_combout\ : std_logic;
SIGNAL \stocker|cambio_reg[3]~14_combout\ : std_logic;
SIGNAL \saldo_sel|v[3]~7_combout\ : std_logic;
SIGNAL \saldo_sel|v[6]~1_combout\ : std_logic;
SIGNAL \saldo_sel|v[6]~2_combout\ : std_logic;
SIGNAL \saldo_sel|v[5]~3_combout\ : std_logic;
SIGNAL \saldo_sel|v[5]~4_combout\ : std_logic;
SIGNAL \stocker|cambio_reg[4]~16_combout\ : std_logic;
SIGNAL \saldo_sel|v[4]~5_combout\ : std_logic;
SIGNAL \saldo_sel|v[4]~6_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[32]~63_combout\ : std_logic;
SIGNAL \saldo_sel|LessThan1~2_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[32]~43_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[36]~38_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[35]~40_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[35]~39_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[34]~41_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[34]~61_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[33]~42_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[33]~62_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[41]~67_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[45]~64_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[45]~44_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[44]~45_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[44]~76_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[43]~46_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[43]~65_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[42]~47_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[42]~66_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[41]~48_combout\ : std_logic;
SIGNAL \stocker|cambio_reg[2]~12_combout\ : std_logic;
SIGNAL \saldo_sel|v[2]~8_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[40]~68_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[0]~12_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[40]~49_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~7\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~9\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~11\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[50]~73_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[50]~54_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[49]~74_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[49]~55_combout\ : std_logic;
SIGNAL \stocker|cambio_reg[1]~10_combout\ : std_logic;
SIGNAL \saldo_sel|v[1]~9_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[48]~75_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[0]~14_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[48]~56_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~3\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~5\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~6_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[54]~69_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~10_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[54]~50_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[53]~70_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[53]~51_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~6_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[52]~52_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[52]~71_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[51]~72_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[51]~53_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~7\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~9_cout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~11_cout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~13_cout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[7]~15_cout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[59]~60_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~2_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[57]~58_combout\ : std_logic;
SIGNAL \stocker|cambio_reg[0]~8_combout\ : std_logic;
SIGNAL \saldo_sel|v[0]~0_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[0]~0_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[56]~57_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~4_combout\ : std_logic;
SIGNAL \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[58]~59_combout\ : std_logic;
SIGNAL \dec0|Mux6~0_combout\ : std_logic;
SIGNAL \dec0|Mux5~0_combout\ : std_logic;
SIGNAL \dec0|Mux4~0_combout\ : std_logic;
SIGNAL \dec0|Mux3~0_combout\ : std_logic;
SIGNAL \dec0|Mux2~0_combout\ : std_logic;
SIGNAL \dec0|Mux1~0_combout\ : std_logic;
SIGNAL \dec0|Mux0~0_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|StageOut[23]~23_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|StageOut[23]~22_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|StageOut[22]~24_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|StageOut[22]~35_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|StageOut[21]~25_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|StageOut[21]~36_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|StageOut[20]~37_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|StageOut[20]~26_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|StageOut[28]~38_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|StageOut[28]~27_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|StageOut[27]~28_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|StageOut[27]~39_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|StageOut[26]~29_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|StageOut[26]~40_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|StageOut[25]~41_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|StageOut[25]~30_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ : std_logic;
SIGNAL \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~3\ : std_logic;
SIGNAL \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~5\ : std_logic;
SIGNAL \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~6_combout\ : std_logic;
SIGNAL \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~7\ : std_logic;
SIGNAL \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[4]~9_cout\ : std_logic;
SIGNAL \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~11_cout\ : std_logic;
SIGNAL \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[6]~13_cout\ : std_logic;
SIGNAL \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[7]~15_cout\ : std_logic;
SIGNAL \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\ : std_logic;
SIGNAL \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[59]~3_combout\ : std_logic;
SIGNAL \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~4_combout\ : std_logic;
SIGNAL \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[58]~2_combout\ : std_logic;
SIGNAL \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~2_combout\ : std_logic;
SIGNAL \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[57]~1_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|StageOut[33]~42_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|StageOut[33]~31_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|StageOut[32]~43_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|StageOut[32]~32_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|StageOut[31]~44_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|StageOut[31]~33_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|StageOut[30]~34_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|StageOut[30]~45_combout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[1]~1_cout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[2]~3_cout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[3]~5_cout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[4]~7_cout\ : std_logic;
SIGNAL \saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\ : std_logic;
SIGNAL \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[0]~0_combout\ : std_logic;
SIGNAL \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[56]~0_combout\ : std_logic;
SIGNAL \dec1|Mux6~0_combout\ : std_logic;
SIGNAL \dec1|Mux5~0_combout\ : std_logic;
SIGNAL \dec1|Mux4~0_combout\ : std_logic;
SIGNAL \dec1|Mux3~0_combout\ : std_logic;
SIGNAL \dec1|Mux2~0_combout\ : std_logic;
SIGNAL \dec1|Mux1~0_combout\ : std_logic;
SIGNAL \dec1|Mux0~0_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[14]~1_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[15]~2_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[13]~0_combout\ : std_logic;
SIGNAL \dec2|Mux6~0_combout\ : std_logic;
SIGNAL \dec2|Mux5~0_combout\ : std_logic;
SIGNAL \dec2|Mux4~0_combout\ : std_logic;
SIGNAL \dec2|Mux3~0_combout\ : std_logic;
SIGNAL \dec2|Mux2~0_combout\ : std_logic;
SIGNAL \dec2|Mux1~0_combout\ : std_logic;
SIGNAL \dec2|Mux0~0_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ : std_logic;
SIGNAL \stocker|buzzer_reg~q\ : std_logic;
SIGNAL \stocker|Selector8~0_combout\ : std_logic;
SIGNAL \stocker|Selector8~1_combout\ : std_logic;
SIGNAL \stocker|disp_active~q\ : std_logic;
SIGNAL \stocker|ready_reg~q\ : std_logic;
SIGNAL \stocker|stock_actual[0]~0_combout\ : std_logic;
SIGNAL \servo0_ctrl|counter[0]~20_combout\ : std_logic;
SIGNAL \stocker|Equal4~0_combout\ : std_logic;
SIGNAL \stocker|Selector9~0_combout\ : std_logic;
SIGNAL \stocker|Equal5~0_combout\ : std_logic;
SIGNAL \stocker|dispense_pulse_count[0]~0_combout\ : std_logic;
SIGNAL \stocker|dispense_pulse_count[1]~4_combout\ : std_logic;
SIGNAL \stocker|Add0~1_combout\ : std_logic;
SIGNAL \stocker|dispense_pulse_count[2]~3_combout\ : std_logic;
SIGNAL \stocker|Add0~0_combout\ : std_logic;
SIGNAL \stocker|dispense_pulse_count[3]~2_combout\ : std_logic;
SIGNAL \stocker|dispense9_reg~1_combout\ : std_logic;
SIGNAL \stocker|dispense_pulse_count[0]~1_combout\ : std_logic;
SIGNAL \stocker|dispense9_reg~0_combout\ : std_logic;
SIGNAL \stocker|Selector9~1_combout\ : std_logic;
SIGNAL \stocker|dispense0_reg~q\ : std_logic;
SIGNAL \servo0_ctrl|enable_prev~feeder_combout\ : std_logic;
SIGNAL \servo0_ctrl|enable_prev~q\ : std_logic;
SIGNAL \servo0_ctrl|Selector0~0_combout\ : std_logic;
SIGNAL \servo0_ctrl|hold_timer[0]~21_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~0_combout\ : std_logic;
SIGNAL \servo0_ctrl|hold_timer[0]~20_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~1\ : std_logic;
SIGNAL \servo0_ctrl|Add0~2_combout\ : std_logic;
SIGNAL \servo0_ctrl|hold_timer[1]~19_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~3\ : std_logic;
SIGNAL \servo0_ctrl|Add0~4_combout\ : std_logic;
SIGNAL \servo0_ctrl|hold_timer[2]~18_combout\ : std_logic;
SIGNAL \servo0_ctrl|LessThan0~7_combout\ : std_logic;
SIGNAL \servo0_ctrl|Selector2~1_combout\ : std_logic;
SIGNAL \servo0_ctrl|hold_timer[7]~2_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~5\ : std_logic;
SIGNAL \servo0_ctrl|Add0~6_combout\ : std_logic;
SIGNAL \servo0_ctrl|hold_timer[3]~17_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~7\ : std_logic;
SIGNAL \servo0_ctrl|Add0~8_combout\ : std_logic;
SIGNAL \servo0_ctrl|hold_timer[4]~16_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~9\ : std_logic;
SIGNAL \servo0_ctrl|Add0~10_combout\ : std_logic;
SIGNAL \servo0_ctrl|hold_timer[5]~15_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~11\ : std_logic;
SIGNAL \servo0_ctrl|Add0~12_combout\ : std_logic;
SIGNAL \servo0_ctrl|hold_timer[6]~14_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~13\ : std_logic;
SIGNAL \servo0_ctrl|Add0~14_combout\ : std_logic;
SIGNAL \servo0_ctrl|Selector27~0_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~15\ : std_logic;
SIGNAL \servo0_ctrl|Add0~16_combout\ : std_logic;
SIGNAL \servo0_ctrl|Selector26~0_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~17\ : std_logic;
SIGNAL \servo0_ctrl|Add0~18_combout\ : std_logic;
SIGNAL \servo0_ctrl|hold_timer[9]~13_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~19\ : std_logic;
SIGNAL \servo0_ctrl|Add0~20_combout\ : std_logic;
SIGNAL \servo0_ctrl|hold_timer[10]~12_combout\ : std_logic;
SIGNAL \servo0_ctrl|LessThan0~5_combout\ : std_logic;
SIGNAL \servo0_ctrl|hold_timer[22]~3_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~21\ : std_logic;
SIGNAL \servo0_ctrl|Add0~22_combout\ : std_logic;
SIGNAL \servo0_ctrl|hold_timer[11]~11_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~23\ : std_logic;
SIGNAL \servo0_ctrl|Add0~24_combout\ : std_logic;
SIGNAL \servo0_ctrl|Selector22~0_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~25\ : std_logic;
SIGNAL \servo0_ctrl|Add0~26_combout\ : std_logic;
SIGNAL \servo0_ctrl|hold_timer[13]~10_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~27\ : std_logic;
SIGNAL \servo0_ctrl|Add0~28_combout\ : std_logic;
SIGNAL \servo0_ctrl|hold_timer[14]~9_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~29\ : std_logic;
SIGNAL \servo0_ctrl|Add0~30_combout\ : std_logic;
SIGNAL \servo0_ctrl|hold_timer[15]~8_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~31\ : std_logic;
SIGNAL \servo0_ctrl|Add0~32_combout\ : std_logic;
SIGNAL \servo0_ctrl|Selector18~0_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~33\ : std_logic;
SIGNAL \servo0_ctrl|Add0~34_combout\ : std_logic;
SIGNAL \servo0_ctrl|Selector17~0_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~35\ : std_logic;
SIGNAL \servo0_ctrl|Add0~36_combout\ : std_logic;
SIGNAL \servo0_ctrl|Selector16~0_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~37\ : std_logic;
SIGNAL \servo0_ctrl|Add0~38_combout\ : std_logic;
SIGNAL \servo0_ctrl|Selector15~0_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~39\ : std_logic;
SIGNAL \servo0_ctrl|Add0~40_combout\ : std_logic;
SIGNAL \servo0_ctrl|hold_timer[20]~7_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~41\ : std_logic;
SIGNAL \servo0_ctrl|Add0~42_combout\ : std_logic;
SIGNAL \servo0_ctrl|hold_timer[21]~6_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~43\ : std_logic;
SIGNAL \servo0_ctrl|Add0~44_combout\ : std_logic;
SIGNAL \servo0_ctrl|hold_timer[22]~5_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~45\ : std_logic;
SIGNAL \servo0_ctrl|Add0~46_combout\ : std_logic;
SIGNAL \servo0_ctrl|hold_timer[23]~4_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~47\ : std_logic;
SIGNAL \servo0_ctrl|Add0~48_combout\ : std_logic;
SIGNAL \servo0_ctrl|Selector10~0_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~49\ : std_logic;
SIGNAL \servo0_ctrl|Add0~50_combout\ : std_logic;
SIGNAL \servo0_ctrl|Selector9~0_combout\ : std_logic;
SIGNAL \servo0_ctrl|Add0~51\ : std_logic;
SIGNAL \servo0_ctrl|Add0~52_combout\ : std_logic;
SIGNAL \servo0_ctrl|Selector8~0_combout\ : std_logic;
SIGNAL \servo0_ctrl|LessThan0~0_combout\ : std_logic;
SIGNAL \servo0_ctrl|LessThan0~2_combout\ : std_logic;
SIGNAL \servo0_ctrl|LessThan0~3_combout\ : std_logic;
SIGNAL \servo0_ctrl|LessThan0~1_combout\ : std_logic;
SIGNAL \servo0_ctrl|LessThan0~4_combout\ : std_logic;
SIGNAL \servo0_ctrl|LessThan0~6_combout\ : std_logic;
SIGNAL \servo0_ctrl|LessThan0~8_combout\ : std_logic;
SIGNAL \servo0_ctrl|Selector1~0_combout\ : std_logic;
SIGNAL \servo0_ctrl|Selector4~0_combout\ : std_logic;
SIGNAL \servo0_ctrl|servo_state.MOVING_TO_180~q\ : std_logic;
SIGNAL \servo0_ctrl|servo_state.HOLDING_180~q\ : std_logic;
SIGNAL \servo0_ctrl|servo_state.MOVING_TO_0~q\ : std_logic;
SIGNAL \servo0_ctrl|servo_state.HOLDING_0~q\ : std_logic;
SIGNAL \servo0_ctrl|Selector0~1_combout\ : std_logic;
SIGNAL \servo0_ctrl|pwm_active~q\ : std_logic;
SIGNAL \servo0_ctrl|counter[3]~51_combout\ : std_logic;
SIGNAL \servo0_ctrl|counter[3]~50_combout\ : std_logic;
SIGNAL \servo0_ctrl|counter[3]~52_combout\ : std_logic;
SIGNAL \servo0_ctrl|counter[17]~60\ : std_logic;
SIGNAL \servo0_ctrl|counter[18]~61_combout\ : std_logic;
SIGNAL \servo0_ctrl|counter[18]~62\ : std_logic;
SIGNAL \servo0_ctrl|counter[19]~63_combout\ : std_logic;
SIGNAL \servo0_ctrl|counter[3]~53_combout\ : std_logic;
SIGNAL \servo0_ctrl|counter[3]~54_combout\ : std_logic;
SIGNAL \servo0_ctrl|counter[0]~21\ : std_logic;
SIGNAL \servo0_ctrl|counter[1]~22_combout\ : std_logic;
SIGNAL \servo0_ctrl|counter[1]~23\ : std_logic;
SIGNAL \servo0_ctrl|counter[2]~24_combout\ : std_logic;
SIGNAL \servo0_ctrl|counter[2]~25\ : std_logic;
SIGNAL \servo0_ctrl|counter[3]~26_combout\ : std_logic;
SIGNAL \servo0_ctrl|counter[3]~27\ : std_logic;
SIGNAL \servo0_ctrl|counter[4]~28_combout\ : std_logic;
SIGNAL \servo0_ctrl|counter[4]~29\ : std_logic;
SIGNAL \servo0_ctrl|counter[5]~30_combout\ : std_logic;
SIGNAL \servo0_ctrl|counter[5]~31\ : std_logic;
SIGNAL \servo0_ctrl|counter[6]~32_combout\ : std_logic;
SIGNAL \servo0_ctrl|counter[6]~33\ : std_logic;
SIGNAL \servo0_ctrl|counter[7]~34_combout\ : std_logic;
SIGNAL \servo0_ctrl|counter[7]~35\ : std_logic;
SIGNAL \servo0_ctrl|counter[8]~36_combout\ : std_logic;
SIGNAL \servo0_ctrl|counter[8]~37\ : std_logic;
SIGNAL \servo0_ctrl|counter[9]~38_combout\ : std_logic;
SIGNAL \servo0_ctrl|counter[9]~39\ : std_logic;
SIGNAL \servo0_ctrl|counter[10]~40_combout\ : std_logic;
SIGNAL \servo0_ctrl|counter[10]~41\ : std_logic;
SIGNAL \servo0_ctrl|counter[11]~42_combout\ : std_logic;
SIGNAL \servo0_ctrl|counter[11]~43\ : std_logic;
SIGNAL \servo0_ctrl|counter[12]~44_combout\ : std_logic;
SIGNAL \servo0_ctrl|counter[12]~45\ : std_logic;
SIGNAL \servo0_ctrl|counter[13]~46_combout\ : std_logic;
SIGNAL \servo0_ctrl|counter[13]~47\ : std_logic;
SIGNAL \servo0_ctrl|counter[14]~48_combout\ : std_logic;
SIGNAL \servo0_ctrl|counter[14]~49\ : std_logic;
SIGNAL \servo0_ctrl|counter[15]~55_combout\ : std_logic;
SIGNAL \servo0_ctrl|counter[15]~56\ : std_logic;
SIGNAL \servo0_ctrl|counter[16]~57_combout\ : std_logic;
SIGNAL \servo0_ctrl|counter[16]~58\ : std_logic;
SIGNAL \servo0_ctrl|counter[17]~59_combout\ : std_logic;
SIGNAL \servo0_ctrl|servo_pwm~0_combout\ : std_logic;
SIGNAL \servo0_ctrl|Selector1~1_combout\ : std_logic;
SIGNAL \servo0_ctrl|LessThan2~4_combout\ : std_logic;
SIGNAL \servo0_ctrl|Selector2~0_combout\ : std_logic;
SIGNAL \servo0_ctrl|pulse_width[14]~feeder_combout\ : std_logic;
SIGNAL \servo0_ctrl|LessThan2~0_combout\ : std_logic;
SIGNAL \servo0_ctrl|LessThan2~1_combout\ : std_logic;
SIGNAL \servo0_ctrl|LessThan2~2_combout\ : std_logic;
SIGNAL \servo0_ctrl|LessThan2~3_combout\ : std_logic;
SIGNAL \servo0_ctrl|LessThan2~5_combout\ : std_logic;
SIGNAL \servo0_ctrl|LessThan2~7_combout\ : std_logic;
SIGNAL \servo0_ctrl|LessThan2~8_combout\ : std_logic;
SIGNAL \servo0_ctrl|LessThan2~6_combout\ : std_logic;
SIGNAL \servo0_ctrl|servo_pwm~combout\ : std_logic;
SIGNAL \servo9_ctrl|counter[0]~20_combout\ : std_logic;
SIGNAL \servo9_ctrl|counter[10]~53_combout\ : std_logic;
SIGNAL \servo9_ctrl|counter[10]~50_combout\ : std_logic;
SIGNAL \servo9_ctrl|counter[10]~51_combout\ : std_logic;
SIGNAL \servo9_ctrl|counter[10]~52_combout\ : std_logic;
SIGNAL \stocker|Selector10~0_combout\ : std_logic;
SIGNAL \stocker|Selector10~1_combout\ : std_logic;
SIGNAL \stocker|dispense9_reg~q\ : std_logic;
SIGNAL \servo9_ctrl|enable_prev~feeder_combout\ : std_logic;
SIGNAL \servo9_ctrl|enable_prev~q\ : std_logic;
SIGNAL \servo9_ctrl|Selector1~0_combout\ : std_logic;
SIGNAL \servo9_ctrl|hold_timer[0]~21_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~0_combout\ : std_logic;
SIGNAL \servo9_ctrl|hold_timer[0]~20_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~1\ : std_logic;
SIGNAL \servo9_ctrl|Add0~2_combout\ : std_logic;
SIGNAL \servo9_ctrl|hold_timer[1]~19_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~3\ : std_logic;
SIGNAL \servo9_ctrl|Add0~4_combout\ : std_logic;
SIGNAL \servo9_ctrl|hold_timer[2]~18_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~5\ : std_logic;
SIGNAL \servo9_ctrl|Add0~6_combout\ : std_logic;
SIGNAL \servo9_ctrl|hold_timer[3]~17_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~7\ : std_logic;
SIGNAL \servo9_ctrl|Add0~8_combout\ : std_logic;
SIGNAL \servo9_ctrl|hold_timer[4]~16_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~9\ : std_logic;
SIGNAL \servo9_ctrl|Add0~10_combout\ : std_logic;
SIGNAL \servo9_ctrl|hold_timer[5]~15_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~11\ : std_logic;
SIGNAL \servo9_ctrl|Add0~12_combout\ : std_logic;
SIGNAL \servo9_ctrl|hold_timer[6]~14_combout\ : std_logic;
SIGNAL \servo9_ctrl|LessThan0~6_combout\ : std_logic;
SIGNAL \servo9_ctrl|LessThan0~7_combout\ : std_logic;
SIGNAL \servo9_ctrl|hold_timer[19]~2_combout\ : std_logic;
SIGNAL \servo9_ctrl|Selector2~1_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~13\ : std_logic;
SIGNAL \servo9_ctrl|Add0~14_combout\ : std_logic;
SIGNAL \servo9_ctrl|Selector27~0_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~15\ : std_logic;
SIGNAL \servo9_ctrl|Add0~16_combout\ : std_logic;
SIGNAL \servo9_ctrl|Selector26~0_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~17\ : std_logic;
SIGNAL \servo9_ctrl|Add0~18_combout\ : std_logic;
SIGNAL \servo9_ctrl|hold_timer[9]~13_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~19\ : std_logic;
SIGNAL \servo9_ctrl|Add0~20_combout\ : std_logic;
SIGNAL \servo9_ctrl|hold_timer[10]~12_combout\ : std_logic;
SIGNAL \servo9_ctrl|LessThan0~5_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~21\ : std_logic;
SIGNAL \servo9_ctrl|Add0~22_combout\ : std_logic;
SIGNAL \servo9_ctrl|hold_timer[11]~11_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~23\ : std_logic;
SIGNAL \servo9_ctrl|Add0~24_combout\ : std_logic;
SIGNAL \servo9_ctrl|Selector22~0_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~25\ : std_logic;
SIGNAL \servo9_ctrl|Add0~26_combout\ : std_logic;
SIGNAL \servo9_ctrl|hold_timer[20]~3_combout\ : std_logic;
SIGNAL \servo9_ctrl|hold_timer[13]~10_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~27\ : std_logic;
SIGNAL \servo9_ctrl|Add0~28_combout\ : std_logic;
SIGNAL \servo9_ctrl|hold_timer[14]~9_combout\ : std_logic;
SIGNAL \servo9_ctrl|LessThan0~3_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~29\ : std_logic;
SIGNAL \servo9_ctrl|Add0~30_combout\ : std_logic;
SIGNAL \servo9_ctrl|hold_timer[15]~8_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~31\ : std_logic;
SIGNAL \servo9_ctrl|Add0~32_combout\ : std_logic;
SIGNAL \servo9_ctrl|Selector18~0_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~33\ : std_logic;
SIGNAL \servo9_ctrl|Add0~34_combout\ : std_logic;
SIGNAL \servo9_ctrl|Selector17~0_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~35\ : std_logic;
SIGNAL \servo9_ctrl|Add0~36_combout\ : std_logic;
SIGNAL \servo9_ctrl|Selector16~0_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~37\ : std_logic;
SIGNAL \servo9_ctrl|Add0~38_combout\ : std_logic;
SIGNAL \servo9_ctrl|Selector15~0_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~39\ : std_logic;
SIGNAL \servo9_ctrl|Add0~40_combout\ : std_logic;
SIGNAL \servo9_ctrl|hold_timer[20]~7_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~41\ : std_logic;
SIGNAL \servo9_ctrl|Add0~42_combout\ : std_logic;
SIGNAL \servo9_ctrl|hold_timer[21]~6_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~43\ : std_logic;
SIGNAL \servo9_ctrl|Add0~44_combout\ : std_logic;
SIGNAL \servo9_ctrl|hold_timer[22]~5_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~45\ : std_logic;
SIGNAL \servo9_ctrl|Add0~46_combout\ : std_logic;
SIGNAL \servo9_ctrl|hold_timer[23]~4_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~47\ : std_logic;
SIGNAL \servo9_ctrl|Add0~48_combout\ : std_logic;
SIGNAL \servo9_ctrl|Selector10~0_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~49\ : std_logic;
SIGNAL \servo9_ctrl|Add0~50_combout\ : std_logic;
SIGNAL \servo9_ctrl|Selector9~0_combout\ : std_logic;
SIGNAL \servo9_ctrl|Add0~51\ : std_logic;
SIGNAL \servo9_ctrl|Add0~52_combout\ : std_logic;
SIGNAL \servo9_ctrl|Selector8~0_combout\ : std_logic;
SIGNAL \servo9_ctrl|LessThan0~0_combout\ : std_logic;
SIGNAL \servo9_ctrl|LessThan0~2_combout\ : std_logic;
SIGNAL \servo9_ctrl|LessThan0~1_combout\ : std_logic;
SIGNAL \servo9_ctrl|LessThan0~4_combout\ : std_logic;
SIGNAL \servo9_ctrl|LessThan0~8_combout\ : std_logic;
SIGNAL \servo9_ctrl|Selector4~0_combout\ : std_logic;
SIGNAL \servo9_ctrl|servo_state.MOVING_TO_180~q\ : std_logic;
SIGNAL \servo9_ctrl|servo_state.HOLDING_180~q\ : std_logic;
SIGNAL \servo9_ctrl|servo_state.MOVING_TO_0~q\ : std_logic;
SIGNAL \servo9_ctrl|servo_state.HOLDING_0~feeder_combout\ : std_logic;
SIGNAL \servo9_ctrl|servo_state.HOLDING_0~q\ : std_logic;
SIGNAL \servo9_ctrl|Selector0~0_combout\ : std_logic;
SIGNAL \servo9_ctrl|Selector0~1_combout\ : std_logic;
SIGNAL \servo9_ctrl|pwm_active~q\ : std_logic;
SIGNAL \servo9_ctrl|counter[10]~54_combout\ : std_logic;
SIGNAL \servo9_ctrl|counter[0]~21\ : std_logic;
SIGNAL \servo9_ctrl|counter[1]~22_combout\ : std_logic;
SIGNAL \servo9_ctrl|counter[1]~23\ : std_logic;
SIGNAL \servo9_ctrl|counter[2]~24_combout\ : std_logic;
SIGNAL \servo9_ctrl|counter[2]~25\ : std_logic;
SIGNAL \servo9_ctrl|counter[3]~26_combout\ : std_logic;
SIGNAL \servo9_ctrl|counter[3]~27\ : std_logic;
SIGNAL \servo9_ctrl|counter[4]~28_combout\ : std_logic;
SIGNAL \servo9_ctrl|counter[4]~29\ : std_logic;
SIGNAL \servo9_ctrl|counter[5]~30_combout\ : std_logic;
SIGNAL \servo9_ctrl|counter[5]~31\ : std_logic;
SIGNAL \servo9_ctrl|counter[6]~32_combout\ : std_logic;
SIGNAL \servo9_ctrl|counter[6]~33\ : std_logic;
SIGNAL \servo9_ctrl|counter[7]~34_combout\ : std_logic;
SIGNAL \servo9_ctrl|counter[7]~35\ : std_logic;
SIGNAL \servo9_ctrl|counter[8]~36_combout\ : std_logic;
SIGNAL \servo9_ctrl|counter[8]~37\ : std_logic;
SIGNAL \servo9_ctrl|counter[9]~38_combout\ : std_logic;
SIGNAL \servo9_ctrl|counter[9]~39\ : std_logic;
SIGNAL \servo9_ctrl|counter[10]~40_combout\ : std_logic;
SIGNAL \servo9_ctrl|counter[10]~41\ : std_logic;
SIGNAL \servo9_ctrl|counter[11]~42_combout\ : std_logic;
SIGNAL \servo9_ctrl|counter[11]~43\ : std_logic;
SIGNAL \servo9_ctrl|counter[12]~44_combout\ : std_logic;
SIGNAL \servo9_ctrl|counter[12]~45\ : std_logic;
SIGNAL \servo9_ctrl|counter[13]~46_combout\ : std_logic;
SIGNAL \servo9_ctrl|counter[13]~47\ : std_logic;
SIGNAL \servo9_ctrl|counter[14]~48_combout\ : std_logic;
SIGNAL \servo9_ctrl|counter[14]~49\ : std_logic;
SIGNAL \servo9_ctrl|counter[15]~55_combout\ : std_logic;
SIGNAL \servo9_ctrl|counter[15]~56\ : std_logic;
SIGNAL \servo9_ctrl|counter[16]~57_combout\ : std_logic;
SIGNAL \servo9_ctrl|counter[16]~58\ : std_logic;
SIGNAL \servo9_ctrl|counter[17]~59_combout\ : std_logic;
SIGNAL \servo9_ctrl|counter[17]~60\ : std_logic;
SIGNAL \servo9_ctrl|counter[18]~61_combout\ : std_logic;
SIGNAL \servo9_ctrl|counter[18]~62\ : std_logic;
SIGNAL \servo9_ctrl|counter[19]~63_combout\ : std_logic;
SIGNAL \servo9_ctrl|servo_pwm~0_combout\ : std_logic;
SIGNAL \servo9_ctrl|pulse_width[14]~feeder_combout\ : std_logic;
SIGNAL \servo9_ctrl|Selector1~1_combout\ : std_logic;
SIGNAL \servo9_ctrl|LessThan2~4_combout\ : std_logic;
SIGNAL \servo9_ctrl|Selector2~0_combout\ : std_logic;
SIGNAL \servo9_ctrl|LessThan2~0_combout\ : std_logic;
SIGNAL \servo9_ctrl|LessThan2~1_combout\ : std_logic;
SIGNAL \servo9_ctrl|LessThan2~2_combout\ : std_logic;
SIGNAL \servo9_ctrl|LessThan2~3_combout\ : std_logic;
SIGNAL \servo9_ctrl|LessThan2~5_combout\ : std_logic;
SIGNAL \servo9_ctrl|LessThan2~7_combout\ : std_logic;
SIGNAL \servo9_ctrl|LessThan2~8_combout\ : std_logic;
SIGNAL \servo9_ctrl|LessThan2~6_combout\ : std_logic;
SIGNAL \servo9_ctrl|servo_pwm~combout\ : std_logic;
SIGNAL \servo9_ctrl|counter\ : std_logic_vector(19 DOWNTO 0);
SIGNAL \servo9_ctrl|pulse_width\ : std_logic_vector(16 DOWNTO 0);
SIGNAL \servo9_ctrl|hold_timer\ : std_logic_vector(26 DOWNTO 0);
SIGNAL key_sync : std_logic_vector(2 DOWNTO 0);
SIGNAL key_prev : std_logic_vector(2 DOWNTO 0);
SIGNAL \clkdiv|counter\ : std_logic_vector(25 DOWNTO 0);
SIGNAL \coins|saldo_reg\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \servo0_ctrl|hold_timer\ : std_logic_vector(26 DOWNTO 0);
SIGNAL \stocker|dispense_pulse_count\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \servo0_ctrl|counter\ : std_logic_vector(19 DOWNTO 0);
SIGNAL \stocker|stock_actual\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \servo0_ctrl|pulse_width\ : std_logic_vector(16 DOWNTO 0);
SIGNAL \stocker|cambio_reg\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \stocker|cambio_timer\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \stocker|timer_30s\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \ALT_INV_SW[9]~input_o\ : std_logic;
SIGNAL \servo9_ctrl|ALT_INV_LessThan0~8_combout\ : std_logic;
SIGNAL \servo0_ctrl|ALT_INV_LessThan0~8_combout\ : std_logic;
SIGNAL \coins|ALT_INV_saldo_reg[2]~0_combout\ : std_logic;
SIGNAL \stocker|ALT_INV_stock_actual\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \dec2|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \dec1|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \dec0|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_add_sub_3_result_int[4]~6_combout\ : std_logic;

BEGIN

ww_CLOCK_50 <= CLOCK_50;
ww_SW <= SW;
ww_KEY <= KEY;
HEX0 <= ww_HEX0;
HEX1 <= ww_HEX1;
HEX2 <= ww_HEX2;
HEX3 <= ww_HEX3;
LEDG <= ww_LEDG;
GPIO_0 <= ww_GPIO_0;
GPIO_1 <= ww_GPIO_1;
GPIO_2 <= ww_GPIO_2;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\CLOCK_50~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \CLOCK_50~input_o\);
\ALT_INV_SW[9]~input_o\ <= NOT \SW[9]~input_o\;
\servo9_ctrl|ALT_INV_LessThan0~8_combout\ <= NOT \servo9_ctrl|LessThan0~8_combout\;
\servo0_ctrl|ALT_INV_LessThan0~8_combout\ <= NOT \servo0_ctrl|LessThan0~8_combout\;
\coins|ALT_INV_saldo_reg[2]~0_combout\ <= NOT \coins|saldo_reg[2]~0_combout\;
\stocker|ALT_INV_stock_actual\(1) <= NOT \stocker|stock_actual\(1);
\stocker|ALT_INV_stock_actual\(0) <= NOT \stocker|stock_actual\(0);
\dec2|ALT_INV_Mux0~0_combout\ <= NOT \dec2|Mux0~0_combout\;
\dec1|ALT_INV_Mux0~0_combout\ <= NOT \dec1|Mux0~0_combout\;
\dec0|ALT_INV_Mux0~0_combout\ <= NOT \dec0|Mux0~0_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_add_sub_3_result_int[4]~6_combout\ <= NOT \Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\;

-- Location: IOOBUF_X21_Y29_N23
\HEX0[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \dec0|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[0]~output_o\);

-- Location: IOOBUF_X21_Y29_N30
\HEX0[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \dec0|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[1]~output_o\);

-- Location: IOOBUF_X26_Y29_N2
\HEX0[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \dec0|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[2]~output_o\);

-- Location: IOOBUF_X28_Y29_N30
\HEX0[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \dec0|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[3]~output_o\);

-- Location: IOOBUF_X26_Y29_N9
\HEX0[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \dec0|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[4]~output_o\);

-- Location: IOOBUF_X28_Y29_N23
\HEX0[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \dec0|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[5]~output_o\);

-- Location: IOOBUF_X26_Y29_N16
\HEX0[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \dec0|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[6]~output_o\);

-- Location: IOOBUF_X21_Y29_N2
\HEX1[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \dec1|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[0]~output_o\);

-- Location: IOOBUF_X21_Y29_N9
\HEX1[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \dec1|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[1]~output_o\);

-- Location: IOOBUF_X23_Y29_N2
\HEX1[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \dec1|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[2]~output_o\);

-- Location: IOOBUF_X23_Y29_N23
\HEX1[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \dec1|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[3]~output_o\);

-- Location: IOOBUF_X23_Y29_N30
\HEX1[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \dec1|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[4]~output_o\);

-- Location: IOOBUF_X28_Y29_N16
\HEX1[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \dec1|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[5]~output_o\);

-- Location: IOOBUF_X26_Y29_N23
\HEX1[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \dec1|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[6]~output_o\);

-- Location: IOOBUF_X32_Y29_N30
\HEX2[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \dec2|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[0]~output_o\);

-- Location: IOOBUF_X30_Y29_N30
\HEX2[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \dec2|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[1]~output_o\);

-- Location: IOOBUF_X28_Y29_N2
\HEX2[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \dec2|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[2]~output_o\);

-- Location: IOOBUF_X30_Y29_N2
\HEX2[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \dec2|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[3]~output_o\);

-- Location: IOOBUF_X30_Y29_N16
\HEX2[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \dec2|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[4]~output_o\);

-- Location: IOOBUF_X30_Y29_N23
\HEX2[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \dec2|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[5]~output_o\);

-- Location: IOOBUF_X37_Y29_N2
\HEX2[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \dec2|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[6]~output_o\);

-- Location: IOOBUF_X32_Y29_N23
\HEX3[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_3_result_int[4]~6_combout\,
	devoe => ww_devoe,
	o => \HEX3[0]~output_o\);

-- Location: IOOBUF_X39_Y29_N16
\HEX3[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \HEX3[1]~output_o\);

-- Location: IOOBUF_X32_Y29_N9
\HEX3[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \HEX3[2]~output_o\);

-- Location: IOOBUF_X32_Y29_N2
\HEX3[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_3_result_int[4]~6_combout\,
	devoe => ww_devoe,
	o => \HEX3[3]~output_o\);

-- Location: IOOBUF_X37_Y29_N23
\HEX3[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_3_result_int[4]~6_combout\,
	devoe => ww_devoe,
	o => \HEX3[4]~output_o\);

-- Location: IOOBUF_X37_Y29_N30
\HEX3[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_3_result_int[4]~6_combout\,
	devoe => ww_devoe,
	o => \HEX3[5]~output_o\);

-- Location: IOOBUF_X39_Y29_N30
\HEX3[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \HEX3[6]~output_o\);

-- Location: IOOBUF_X0_Y20_N9
\LEDG[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \stocker|buzzer_reg~q\,
	devoe => ww_devoe,
	o => \LEDG[0]~output_o\);

-- Location: IOOBUF_X0_Y20_N2
\LEDG[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \stocker|disp_active~q\,
	devoe => ww_devoe,
	o => \LEDG[1]~output_o\);

-- Location: IOOBUF_X0_Y21_N23
\LEDG[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \stocker|ready_reg~q\,
	devoe => ww_devoe,
	o => \LEDG[2]~output_o\);

-- Location: IOOBUF_X0_Y21_N16
\LEDG[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \clkdiv|tick_reg~q\,
	devoe => ww_devoe,
	o => \LEDG[3]~output_o\);

-- Location: IOOBUF_X0_Y24_N23
\LEDG[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \stocker|show_cambio_reg~q\,
	devoe => ww_devoe,
	o => \LEDG[4]~output_o\);

-- Location: IOOBUF_X0_Y24_N16
\LEDG[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \buy_pulse~combout\,
	devoe => ww_devoe,
	o => \LEDG[5]~output_o\);

-- Location: IOOBUF_X0_Y26_N23
\LEDG[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \stocker|ALT_INV_stock_actual\(0),
	devoe => ww_devoe,
	o => \LEDG[6]~output_o\);

-- Location: IOOBUF_X0_Y26_N16
\LEDG[7]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \stocker|ALT_INV_stock_actual\(1),
	devoe => ww_devoe,
	o => \LEDG[7]~output_o\);

-- Location: IOOBUF_X0_Y27_N9
\LEDG[8]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \stocker|stock_actual\(2),
	devoe => ww_devoe,
	o => \LEDG[8]~output_o\);

-- Location: IOOBUF_X0_Y27_N16
\LEDG[9]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \stocker|stock_actual\(3),
	devoe => ww_devoe,
	o => \LEDG[9]~output_o\);

-- Location: IOOBUF_X28_Y0_N16
\GPIO_0~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \stocker|buzzer_reg~q\,
	devoe => ww_devoe,
	o => \GPIO_0~output_o\);

-- Location: IOOBUF_X3_Y0_N23
\GPIO_1~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \servo0_ctrl|servo_pwm~combout\,
	devoe => ww_devoe,
	o => \GPIO_1~output_o\);

-- Location: IOOBUF_X7_Y0_N23
\GPIO_2~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \servo9_ctrl|servo_pwm~combout\,
	devoe => ww_devoe,
	o => \GPIO_2~output_o\);

-- Location: IOIBUF_X41_Y15_N1
\CLOCK_50~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_CLOCK_50,
	o => \CLOCK_50~input_o\);

-- Location: CLKCTRL_G9
\CLOCK_50~inputclkctrl\ : cycloneiii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \CLOCK_50~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \CLOCK_50~inputclkctrl_outclk\);

-- Location: LCCOMB_X5_Y2_N6
\clkdiv|Add0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~0_combout\ = \clkdiv|counter\(0) $ (VCC)
-- \clkdiv|Add0~1\ = CARRY(\clkdiv|counter\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|counter\(0),
	datad => VCC,
	combout => \clkdiv|Add0~0_combout\,
	cout => \clkdiv|Add0~1\);

-- Location: IOIBUF_X0_Y25_N1
\SW[9]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(9),
	o => \SW[9]~input_o\);

-- Location: FF_X5_Y2_N7
\clkdiv|counter[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|Add0~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(0));

-- Location: LCCOMB_X5_Y2_N8
\clkdiv|Add0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~2_combout\ = (\clkdiv|counter\(1) & (!\clkdiv|Add0~1\)) # (!\clkdiv|counter\(1) & ((\clkdiv|Add0~1\) # (GND)))
-- \clkdiv|Add0~3\ = CARRY((!\clkdiv|Add0~1\) # (!\clkdiv|counter\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \clkdiv|counter\(1),
	datad => VCC,
	cin => \clkdiv|Add0~1\,
	combout => \clkdiv|Add0~2_combout\,
	cout => \clkdiv|Add0~3\);

-- Location: FF_X5_Y2_N9
\clkdiv|counter[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|Add0~2_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(1));

-- Location: LCCOMB_X5_Y2_N10
\clkdiv|Add0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~4_combout\ = (\clkdiv|counter\(2) & (\clkdiv|Add0~3\ $ (GND))) # (!\clkdiv|counter\(2) & (!\clkdiv|Add0~3\ & VCC))
-- \clkdiv|Add0~5\ = CARRY((\clkdiv|counter\(2) & !\clkdiv|Add0~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|counter\(2),
	datad => VCC,
	cin => \clkdiv|Add0~3\,
	combout => \clkdiv|Add0~4_combout\,
	cout => \clkdiv|Add0~5\);

-- Location: FF_X5_Y2_N11
\clkdiv|counter[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|Add0~4_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(2));

-- Location: LCCOMB_X5_Y2_N12
\clkdiv|Add0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~6_combout\ = (\clkdiv|counter\(3) & (!\clkdiv|Add0~5\)) # (!\clkdiv|counter\(3) & ((\clkdiv|Add0~5\) # (GND)))
-- \clkdiv|Add0~7\ = CARRY((!\clkdiv|Add0~5\) # (!\clkdiv|counter\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|counter\(3),
	datad => VCC,
	cin => \clkdiv|Add0~5\,
	combout => \clkdiv|Add0~6_combout\,
	cout => \clkdiv|Add0~7\);

-- Location: FF_X5_Y2_N13
\clkdiv|counter[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|Add0~6_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(3));

-- Location: LCCOMB_X5_Y2_N14
\clkdiv|Add0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~8_combout\ = (\clkdiv|counter\(4) & (\clkdiv|Add0~7\ $ (GND))) # (!\clkdiv|counter\(4) & (!\clkdiv|Add0~7\ & VCC))
-- \clkdiv|Add0~9\ = CARRY((\clkdiv|counter\(4) & !\clkdiv|Add0~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \clkdiv|counter\(4),
	datad => VCC,
	cin => \clkdiv|Add0~7\,
	combout => \clkdiv|Add0~8_combout\,
	cout => \clkdiv|Add0~9\);

-- Location: FF_X5_Y2_N15
\clkdiv|counter[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|Add0~8_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(4));

-- Location: LCCOMB_X5_Y2_N16
\clkdiv|Add0~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~10_combout\ = (\clkdiv|counter\(5) & (!\clkdiv|Add0~9\)) # (!\clkdiv|counter\(5) & ((\clkdiv|Add0~9\) # (GND)))
-- \clkdiv|Add0~11\ = CARRY((!\clkdiv|Add0~9\) # (!\clkdiv|counter\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \clkdiv|counter\(5),
	datad => VCC,
	cin => \clkdiv|Add0~9\,
	combout => \clkdiv|Add0~10_combout\,
	cout => \clkdiv|Add0~11\);

-- Location: FF_X5_Y2_N17
\clkdiv|counter[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|Add0~10_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(5));

-- Location: LCCOMB_X5_Y2_N18
\clkdiv|Add0~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~12_combout\ = (\clkdiv|counter\(6) & (\clkdiv|Add0~11\ $ (GND))) # (!\clkdiv|counter\(6) & (!\clkdiv|Add0~11\ & VCC))
-- \clkdiv|Add0~13\ = CARRY((\clkdiv|counter\(6) & !\clkdiv|Add0~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \clkdiv|counter\(6),
	datad => VCC,
	cin => \clkdiv|Add0~11\,
	combout => \clkdiv|Add0~12_combout\,
	cout => \clkdiv|Add0~13\);

-- Location: FF_X5_Y2_N19
\clkdiv|counter[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|Add0~12_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(6));

-- Location: LCCOMB_X5_Y2_N20
\clkdiv|Add0~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~14_combout\ = (\clkdiv|counter\(7) & (!\clkdiv|Add0~13\)) # (!\clkdiv|counter\(7) & ((\clkdiv|Add0~13\) # (GND)))
-- \clkdiv|Add0~15\ = CARRY((!\clkdiv|Add0~13\) # (!\clkdiv|counter\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \clkdiv|counter\(7),
	datad => VCC,
	cin => \clkdiv|Add0~13\,
	combout => \clkdiv|Add0~14_combout\,
	cout => \clkdiv|Add0~15\);

-- Location: LCCOMB_X5_Y2_N0
\clkdiv|counter~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|counter~11_combout\ = (!\clkdiv|Equal0~8_combout\ & \clkdiv|Add0~14_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \clkdiv|Equal0~8_combout\,
	datad => \clkdiv|Add0~14_combout\,
	combout => \clkdiv|counter~11_combout\);

-- Location: FF_X5_Y2_N1
\clkdiv|counter[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|counter~11_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(7));

-- Location: LCCOMB_X5_Y2_N22
\clkdiv|Add0~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~16_combout\ = (\clkdiv|counter\(8) & (\clkdiv|Add0~15\ $ (GND))) # (!\clkdiv|counter\(8) & (!\clkdiv|Add0~15\ & VCC))
-- \clkdiv|Add0~17\ = CARRY((\clkdiv|counter\(8) & !\clkdiv|Add0~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|counter\(8),
	datad => VCC,
	cin => \clkdiv|Add0~15\,
	combout => \clkdiv|Add0~16_combout\,
	cout => \clkdiv|Add0~17\);

-- Location: FF_X5_Y2_N23
\clkdiv|counter[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|Add0~16_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(8));

-- Location: LCCOMB_X5_Y2_N24
\clkdiv|Add0~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~18_combout\ = (\clkdiv|counter\(9) & (!\clkdiv|Add0~17\)) # (!\clkdiv|counter\(9) & ((\clkdiv|Add0~17\) # (GND)))
-- \clkdiv|Add0~19\ = CARRY((!\clkdiv|Add0~17\) # (!\clkdiv|counter\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \clkdiv|counter\(9),
	datad => VCC,
	cin => \clkdiv|Add0~17\,
	combout => \clkdiv|Add0~18_combout\,
	cout => \clkdiv|Add0~19\);

-- Location: FF_X5_Y2_N25
\clkdiv|counter[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|Add0~18_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(9));

-- Location: LCCOMB_X5_Y2_N2
\clkdiv|Equal0~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Equal0~5_combout\ = (\clkdiv|counter\(6) & (!\clkdiv|counter\(7) & (!\clkdiv|counter\(8) & !\clkdiv|counter\(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|counter\(6),
	datab => \clkdiv|counter\(7),
	datac => \clkdiv|counter\(8),
	datad => \clkdiv|counter\(9),
	combout => \clkdiv|Equal0~5_combout\);

-- Location: LCCOMB_X6_Y2_N0
\clkdiv|Equal0~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Equal0~7_combout\ = (\clkdiv|counter\(0) & \clkdiv|counter\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \clkdiv|counter\(0),
	datad => \clkdiv|counter\(1),
	combout => \clkdiv|Equal0~7_combout\);

-- Location: LCCOMB_X5_Y2_N4
\clkdiv|Equal0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Equal0~6_combout\ = (\clkdiv|counter\(3) & (\clkdiv|counter\(5) & (\clkdiv|counter\(4) & \clkdiv|counter\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|counter\(3),
	datab => \clkdiv|counter\(5),
	datac => \clkdiv|counter\(4),
	datad => \clkdiv|counter\(2),
	combout => \clkdiv|Equal0~6_combout\);

-- Location: LCCOMB_X5_Y2_N26
\clkdiv|Add0~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~20_combout\ = (\clkdiv|counter\(10) & (\clkdiv|Add0~19\ $ (GND))) # (!\clkdiv|counter\(10) & (!\clkdiv|Add0~19\ & VCC))
-- \clkdiv|Add0~21\ = CARRY((\clkdiv|counter\(10) & !\clkdiv|Add0~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|counter\(10),
	datad => VCC,
	cin => \clkdiv|Add0~19\,
	combout => \clkdiv|Add0~20_combout\,
	cout => \clkdiv|Add0~21\);

-- Location: FF_X5_Y2_N27
\clkdiv|counter[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|Add0~20_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(10));

-- Location: LCCOMB_X5_Y2_N28
\clkdiv|Add0~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~22_combout\ = (\clkdiv|counter\(11) & (!\clkdiv|Add0~21\)) # (!\clkdiv|counter\(11) & ((\clkdiv|Add0~21\) # (GND)))
-- \clkdiv|Add0~23\ = CARRY((!\clkdiv|Add0~21\) # (!\clkdiv|counter\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \clkdiv|counter\(11),
	datad => VCC,
	cin => \clkdiv|Add0~21\,
	combout => \clkdiv|Add0~22_combout\,
	cout => \clkdiv|Add0~23\);

-- Location: FF_X5_Y2_N29
\clkdiv|counter[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|Add0~22_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(11));

-- Location: LCCOMB_X5_Y2_N30
\clkdiv|Add0~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~24_combout\ = (\clkdiv|counter\(12) & (\clkdiv|Add0~23\ $ (GND))) # (!\clkdiv|counter\(12) & (!\clkdiv|Add0~23\ & VCC))
-- \clkdiv|Add0~25\ = CARRY((\clkdiv|counter\(12) & !\clkdiv|Add0~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|counter\(12),
	datad => VCC,
	cin => \clkdiv|Add0~23\,
	combout => \clkdiv|Add0~24_combout\,
	cout => \clkdiv|Add0~25\);

-- Location: LCCOMB_X6_Y1_N12
\clkdiv|counter~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|counter~10_combout\ = (!\clkdiv|Equal0~8_combout\ & \clkdiv|Add0~24_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \clkdiv|Equal0~8_combout\,
	datad => \clkdiv|Add0~24_combout\,
	combout => \clkdiv|counter~10_combout\);

-- Location: FF_X6_Y1_N13
\clkdiv|counter[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|counter~10_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(12));

-- Location: LCCOMB_X5_Y1_N0
\clkdiv|Add0~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~26_combout\ = (\clkdiv|counter\(13) & (!\clkdiv|Add0~25\)) # (!\clkdiv|counter\(13) & ((\clkdiv|Add0~25\) # (GND)))
-- \clkdiv|Add0~27\ = CARRY((!\clkdiv|Add0~25\) # (!\clkdiv|counter\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \clkdiv|counter\(13),
	datad => VCC,
	cin => \clkdiv|Add0~25\,
	combout => \clkdiv|Add0~26_combout\,
	cout => \clkdiv|Add0~27\);

-- Location: LCCOMB_X6_Y1_N18
\clkdiv|counter~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|counter~9_combout\ = (!\clkdiv|Equal0~8_combout\ & \clkdiv|Add0~26_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \clkdiv|Equal0~8_combout\,
	datad => \clkdiv|Add0~26_combout\,
	combout => \clkdiv|counter~9_combout\);

-- Location: FF_X6_Y1_N19
\clkdiv|counter[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|counter~9_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(13));

-- Location: LCCOMB_X6_Y1_N10
\clkdiv|Equal0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Equal0~3_combout\ = (!\clkdiv|counter\(11) & (\clkdiv|counter\(13) & (!\clkdiv|counter\(10) & \clkdiv|counter\(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|counter\(11),
	datab => \clkdiv|counter\(13),
	datac => \clkdiv|counter\(10),
	datad => \clkdiv|counter\(12),
	combout => \clkdiv|Equal0~3_combout\);

-- Location: LCCOMB_X5_Y1_N2
\clkdiv|Add0~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~28_combout\ = (\clkdiv|counter\(14) & (\clkdiv|Add0~27\ $ (GND))) # (!\clkdiv|counter\(14) & (!\clkdiv|Add0~27\ & VCC))
-- \clkdiv|Add0~29\ = CARRY((\clkdiv|counter\(14) & !\clkdiv|Add0~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|counter\(14),
	datad => VCC,
	cin => \clkdiv|Add0~27\,
	combout => \clkdiv|Add0~28_combout\,
	cout => \clkdiv|Add0~29\);

-- Location: LCCOMB_X6_Y1_N6
\clkdiv|counter~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|counter~8_combout\ = (!\clkdiv|Equal0~8_combout\ & \clkdiv|Add0~28_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \clkdiv|Equal0~8_combout\,
	datad => \clkdiv|Add0~28_combout\,
	combout => \clkdiv|counter~8_combout\);

-- Location: FF_X6_Y1_N7
\clkdiv|counter[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|counter~8_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(14));

-- Location: LCCOMB_X5_Y1_N4
\clkdiv|Add0~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~30_combout\ = (\clkdiv|counter\(15) & (!\clkdiv|Add0~29\)) # (!\clkdiv|counter\(15) & ((\clkdiv|Add0~29\) # (GND)))
-- \clkdiv|Add0~31\ = CARRY((!\clkdiv|Add0~29\) # (!\clkdiv|counter\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|counter\(15),
	datad => VCC,
	cin => \clkdiv|Add0~29\,
	combout => \clkdiv|Add0~30_combout\,
	cout => \clkdiv|Add0~31\);

-- Location: LCCOMB_X6_Y1_N4
\clkdiv|counter~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|counter~7_combout\ = (!\clkdiv|Equal0~8_combout\ & \clkdiv|Add0~30_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|Equal0~8_combout\,
	datac => \clkdiv|Add0~30_combout\,
	combout => \clkdiv|counter~7_combout\);

-- Location: FF_X6_Y1_N5
\clkdiv|counter[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|counter~7_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(15));

-- Location: LCCOMB_X5_Y1_N6
\clkdiv|Add0~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~32_combout\ = (\clkdiv|counter\(16) & (\clkdiv|Add0~31\ $ (GND))) # (!\clkdiv|counter\(16) & (!\clkdiv|Add0~31\ & VCC))
-- \clkdiv|Add0~33\ = CARRY((\clkdiv|counter\(16) & !\clkdiv|Add0~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|counter\(16),
	datad => VCC,
	cin => \clkdiv|Add0~31\,
	combout => \clkdiv|Add0~32_combout\,
	cout => \clkdiv|Add0~33\);

-- Location: FF_X5_Y1_N7
\clkdiv|counter[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|Add0~32_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(16));

-- Location: LCCOMB_X5_Y1_N8
\clkdiv|Add0~34\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~34_combout\ = (\clkdiv|counter\(17) & (!\clkdiv|Add0~33\)) # (!\clkdiv|counter\(17) & ((\clkdiv|Add0~33\) # (GND)))
-- \clkdiv|Add0~35\ = CARRY((!\clkdiv|Add0~33\) # (!\clkdiv|counter\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|counter\(17),
	datad => VCC,
	cin => \clkdiv|Add0~33\,
	combout => \clkdiv|Add0~34_combout\,
	cout => \clkdiv|Add0~35\);

-- Location: LCCOMB_X6_Y1_N30
\clkdiv|counter~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|counter~6_combout\ = (!\clkdiv|Equal0~8_combout\ & \clkdiv|Add0~34_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \clkdiv|Equal0~8_combout\,
	datad => \clkdiv|Add0~34_combout\,
	combout => \clkdiv|counter~6_combout\);

-- Location: FF_X6_Y1_N31
\clkdiv|counter[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|counter~6_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(17));

-- Location: LCCOMB_X6_Y1_N24
\clkdiv|Equal0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Equal0~2_combout\ = (\clkdiv|counter\(17) & (\clkdiv|counter\(15) & (!\clkdiv|counter\(16) & \clkdiv|counter\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|counter\(17),
	datab => \clkdiv|counter\(15),
	datac => \clkdiv|counter\(16),
	datad => \clkdiv|counter\(14),
	combout => \clkdiv|Equal0~2_combout\);

-- Location: LCCOMB_X5_Y1_N10
\clkdiv|Add0~36\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~36_combout\ = (\clkdiv|counter\(18) & (\clkdiv|Add0~35\ $ (GND))) # (!\clkdiv|counter\(18) & (!\clkdiv|Add0~35\ & VCC))
-- \clkdiv|Add0~37\ = CARRY((\clkdiv|counter\(18) & !\clkdiv|Add0~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|counter\(18),
	datad => VCC,
	cin => \clkdiv|Add0~35\,
	combout => \clkdiv|Add0~36_combout\,
	cout => \clkdiv|Add0~37\);

-- Location: FF_X5_Y1_N11
\clkdiv|counter[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|Add0~36_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(18));

-- Location: LCCOMB_X5_Y1_N12
\clkdiv|Add0~38\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~38_combout\ = (\clkdiv|counter\(19) & (!\clkdiv|Add0~37\)) # (!\clkdiv|counter\(19) & ((\clkdiv|Add0~37\) # (GND)))
-- \clkdiv|Add0~39\ = CARRY((!\clkdiv|Add0~37\) # (!\clkdiv|counter\(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|counter\(19),
	datad => VCC,
	cin => \clkdiv|Add0~37\,
	combout => \clkdiv|Add0~38_combout\,
	cout => \clkdiv|Add0~39\);

-- Location: LCCOMB_X5_Y1_N26
\clkdiv|counter~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|counter~5_combout\ = (!\clkdiv|Equal0~8_combout\ & \clkdiv|Add0~38_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \clkdiv|Equal0~8_combout\,
	datad => \clkdiv|Add0~38_combout\,
	combout => \clkdiv|counter~5_combout\);

-- Location: FF_X5_Y1_N27
\clkdiv|counter[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|counter~5_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(19));

-- Location: LCCOMB_X5_Y1_N14
\clkdiv|Add0~40\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~40_combout\ = (\clkdiv|counter\(20) & (\clkdiv|Add0~39\ $ (GND))) # (!\clkdiv|counter\(20) & (!\clkdiv|Add0~39\ & VCC))
-- \clkdiv|Add0~41\ = CARRY((\clkdiv|counter\(20) & !\clkdiv|Add0~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|counter\(20),
	datad => VCC,
	cin => \clkdiv|Add0~39\,
	combout => \clkdiv|Add0~40_combout\,
	cout => \clkdiv|Add0~41\);

-- Location: LCCOMB_X6_Y1_N2
\clkdiv|counter~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|counter~4_combout\ = (!\clkdiv|Equal0~8_combout\ & \clkdiv|Add0~40_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \clkdiv|Equal0~8_combout\,
	datad => \clkdiv|Add0~40_combout\,
	combout => \clkdiv|counter~4_combout\);

-- Location: FF_X6_Y1_N3
\clkdiv|counter[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|counter~4_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(20));

-- Location: LCCOMB_X5_Y1_N16
\clkdiv|Add0~42\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~42_combout\ = (\clkdiv|counter\(21) & (!\clkdiv|Add0~41\)) # (!\clkdiv|counter\(21) & ((\clkdiv|Add0~41\) # (GND)))
-- \clkdiv|Add0~43\ = CARRY((!\clkdiv|Add0~41\) # (!\clkdiv|counter\(21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|counter\(21),
	datad => VCC,
	cin => \clkdiv|Add0~41\,
	combout => \clkdiv|Add0~42_combout\,
	cout => \clkdiv|Add0~43\);

-- Location: LCCOMB_X6_Y1_N20
\clkdiv|counter~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|counter~3_combout\ = (!\clkdiv|Equal0~8_combout\ & \clkdiv|Add0~42_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|Equal0~8_combout\,
	datac => \clkdiv|Add0~42_combout\,
	combout => \clkdiv|counter~3_combout\);

-- Location: FF_X6_Y1_N21
\clkdiv|counter[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|counter~3_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(21));

-- Location: LCCOMB_X5_Y1_N18
\clkdiv|Add0~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~44_combout\ = (\clkdiv|counter\(22) & (\clkdiv|Add0~43\ $ (GND))) # (!\clkdiv|counter\(22) & (!\clkdiv|Add0~43\ & VCC))
-- \clkdiv|Add0~45\ = CARRY((\clkdiv|counter\(22) & !\clkdiv|Add0~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \clkdiv|counter\(22),
	datad => VCC,
	cin => \clkdiv|Add0~43\,
	combout => \clkdiv|Add0~44_combout\,
	cout => \clkdiv|Add0~45\);

-- Location: LCCOMB_X5_Y1_N28
\clkdiv|counter~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|counter~2_combout\ = (!\clkdiv|Equal0~8_combout\ & \clkdiv|Add0~44_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \clkdiv|Equal0~8_combout\,
	datad => \clkdiv|Add0~44_combout\,
	combout => \clkdiv|counter~2_combout\);

-- Location: FF_X5_Y1_N29
\clkdiv|counter[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|counter~2_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(22));

-- Location: LCCOMB_X5_Y1_N20
\clkdiv|Add0~46\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~46_combout\ = (\clkdiv|counter\(23) & (!\clkdiv|Add0~45\)) # (!\clkdiv|counter\(23) & ((\clkdiv|Add0~45\) # (GND)))
-- \clkdiv|Add0~47\ = CARRY((!\clkdiv|Add0~45\) # (!\clkdiv|counter\(23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \clkdiv|counter\(23),
	datad => VCC,
	cin => \clkdiv|Add0~45\,
	combout => \clkdiv|Add0~46_combout\,
	cout => \clkdiv|Add0~47\);

-- Location: LCCOMB_X6_Y1_N8
\clkdiv|counter~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|counter~1_combout\ = (!\clkdiv|Equal0~8_combout\ & \clkdiv|Add0~46_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \clkdiv|Equal0~8_combout\,
	datad => \clkdiv|Add0~46_combout\,
	combout => \clkdiv|counter~1_combout\);

-- Location: FF_X6_Y1_N9
\clkdiv|counter[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|counter~1_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(23));

-- Location: LCCOMB_X5_Y1_N22
\clkdiv|Add0~48\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~48_combout\ = (\clkdiv|counter\(24) & (\clkdiv|Add0~47\ $ (GND))) # (!\clkdiv|counter\(24) & (!\clkdiv|Add0~47\ & VCC))
-- \clkdiv|Add0~49\ = CARRY((\clkdiv|counter\(24) & !\clkdiv|Add0~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|counter\(24),
	datad => VCC,
	cin => \clkdiv|Add0~47\,
	combout => \clkdiv|Add0~48_combout\,
	cout => \clkdiv|Add0~49\);

-- Location: FF_X5_Y1_N23
\clkdiv|counter[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|Add0~48_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(24));

-- Location: LCCOMB_X5_Y1_N24
\clkdiv|Add0~50\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Add0~50_combout\ = \clkdiv|counter\(25) $ (\clkdiv|Add0~49\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|counter\(25),
	cin => \clkdiv|Add0~49\,
	combout => \clkdiv|Add0~50_combout\);

-- Location: LCCOMB_X5_Y1_N30
\clkdiv|counter~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|counter~0_combout\ = (!\clkdiv|Equal0~8_combout\ & \clkdiv|Add0~50_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \clkdiv|Equal0~8_combout\,
	datad => \clkdiv|Add0~50_combout\,
	combout => \clkdiv|counter~0_combout\);

-- Location: FF_X5_Y1_N31
\clkdiv|counter[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clkdiv|counter~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|counter\(25));

-- Location: LCCOMB_X6_Y1_N22
\clkdiv|Equal0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Equal0~0_combout\ = (\clkdiv|counter\(25) & (\clkdiv|counter\(22) & (\clkdiv|counter\(23) & !\clkdiv|counter\(24))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|counter\(25),
	datab => \clkdiv|counter\(22),
	datac => \clkdiv|counter\(23),
	datad => \clkdiv|counter\(24),
	combout => \clkdiv|Equal0~0_combout\);

-- Location: LCCOMB_X6_Y1_N28
\clkdiv|Equal0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Equal0~1_combout\ = (!\clkdiv|counter\(18) & (\clkdiv|counter\(21) & (\clkdiv|counter\(19) & \clkdiv|counter\(20))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|counter\(18),
	datab => \clkdiv|counter\(21),
	datac => \clkdiv|counter\(19),
	datad => \clkdiv|counter\(20),
	combout => \clkdiv|Equal0~1_combout\);

-- Location: LCCOMB_X6_Y1_N0
\clkdiv|Equal0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Equal0~4_combout\ = (\clkdiv|Equal0~3_combout\ & (\clkdiv|Equal0~2_combout\ & (\clkdiv|Equal0~0_combout\ & \clkdiv|Equal0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|Equal0~3_combout\,
	datab => \clkdiv|Equal0~2_combout\,
	datac => \clkdiv|Equal0~0_combout\,
	datad => \clkdiv|Equal0~1_combout\,
	combout => \clkdiv|Equal0~4_combout\);

-- Location: LCCOMB_X6_Y2_N30
\clkdiv|Equal0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clkdiv|Equal0~8_combout\ = (\clkdiv|Equal0~5_combout\ & (\clkdiv|Equal0~7_combout\ & (\clkdiv|Equal0~6_combout\ & \clkdiv|Equal0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clkdiv|Equal0~5_combout\,
	datab => \clkdiv|Equal0~7_combout\,
	datac => \clkdiv|Equal0~6_combout\,
	datad => \clkdiv|Equal0~4_combout\,
	combout => \clkdiv|Equal0~8_combout\);

-- Location: FF_X5_Y2_N21
\clkdiv|tick_reg\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \clkdiv|Equal0~8_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clkdiv|tick_reg~q\);

-- Location: IOIBUF_X0_Y25_N22
\SW[2]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(2),
	o => \SW[2]~input_o\);

-- Location: IOIBUF_X0_Y23_N8
\SW[3]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(3),
	o => \SW[3]~input_o\);

-- Location: LCCOMB_X9_Y22_N14
\selector|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \selector|Mux0~0_combout\ = (\SW[2]~input_o\ & \SW[3]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \SW[2]~input_o\,
	datad => \SW[3]~input_o\,
	combout => \selector|Mux0~0_combout\);

-- Location: IOIBUF_X0_Y21_N8
\KEY[0]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY(0),
	o => \KEY[0]~input_o\);

-- Location: LCCOMB_X8_Y21_N12
\key_sync[0]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_sync[0]~2_combout\ = !\KEY[0]~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \KEY[0]~input_o\,
	combout => \key_sync[0]~2_combout\);

-- Location: FF_X8_Y21_N13
\key_sync[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \key_sync[0]~2_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_sync(0));

-- Location: LCCOMB_X7_Y23_N26
\coins|Add1~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|Add1~8_combout\ = (\coins|saldo_reg\(5) & (\coins|Add1~7\ $ (GND))) # (!\coins|saldo_reg\(5) & (!\coins|Add1~7\ & VCC))
-- \coins|Add1~9\ = CARRY((\coins|saldo_reg\(5) & !\coins|Add1~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \coins|saldo_reg\(5),
	datad => VCC,
	cin => \coins|Add1~7\,
	combout => \coins|Add1~8_combout\,
	cout => \coins|Add1~9\);

-- Location: LCCOMB_X7_Y23_N28
\coins|Add1~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|Add1~10_combout\ = (\coins|saldo_reg\(6) & (!\coins|Add1~9\)) # (!\coins|saldo_reg\(6) & ((\coins|Add1~9\) # (GND)))
-- \coins|Add1~11\ = CARRY((!\coins|Add1~9\) # (!\coins|saldo_reg\(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \coins|saldo_reg\(6),
	datad => VCC,
	cin => \coins|Add1~9\,
	combout => \coins|Add1~10_combout\,
	cout => \coins|Add1~11\);

-- Location: LCCOMB_X7_Y23_N30
\coins|Add1~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|Add1~12_combout\ = \coins|Add1~11\ $ (!\coins|saldo_reg\(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \coins|saldo_reg\(7),
	cin => \coins|Add1~11\,
	combout => \coins|Add1~12_combout\);

-- Location: LCCOMB_X7_Y23_N18
\coins|Add1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|Add1~0_combout\ = \coins|saldo_reg\(1) $ (VCC)
-- \coins|Add1~1\ = CARRY(\coins|saldo_reg\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \coins|saldo_reg\(1),
	datad => VCC,
	combout => \coins|Add1~0_combout\,
	cout => \coins|Add1~1\);

-- Location: LCCOMB_X7_Y23_N20
\coins|Add1~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|Add1~2_combout\ = (\coins|saldo_reg\(2) & (!\coins|Add1~1\)) # (!\coins|saldo_reg\(2) & ((\coins|Add1~1\) # (GND)))
-- \coins|Add1~3\ = CARRY((!\coins|Add1~1\) # (!\coins|saldo_reg\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \coins|saldo_reg\(2),
	datad => VCC,
	cin => \coins|Add1~1\,
	combout => \coins|Add1~2_combout\,
	cout => \coins|Add1~3\);

-- Location: LCCOMB_X7_Y23_N22
\coins|Add1~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|Add1~4_combout\ = (\coins|saldo_reg\(3) & ((GND) # (!\coins|Add1~3\))) # (!\coins|saldo_reg\(3) & (\coins|Add1~3\ $ (GND)))
-- \coins|Add1~5\ = CARRY((\coins|saldo_reg\(3)) # (!\coins|Add1~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \coins|saldo_reg\(3),
	datad => VCC,
	cin => \coins|Add1~3\,
	combout => \coins|Add1~4_combout\,
	cout => \coins|Add1~5\);

-- Location: LCCOMB_X7_Y23_N6
\coins|Add0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|Add0~4_combout\ = (\coins|saldo_reg\(2) & ((GND) # (!\coins|Add0~3\))) # (!\coins|saldo_reg\(2) & (\coins|Add0~3\ $ (GND)))
-- \coins|Add0~5\ = CARRY((\coins|saldo_reg\(2)) # (!\coins|Add0~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \coins|saldo_reg\(2),
	datad => VCC,
	cin => \coins|Add0~3\,
	combout => \coins|Add0~4_combout\,
	cout => \coins|Add0~5\);

-- Location: LCCOMB_X7_Y23_N8
\coins|Add0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|Add0~6_combout\ = (\coins|saldo_reg\(3) & (!\coins|Add0~5\)) # (!\coins|saldo_reg\(3) & ((\coins|Add0~5\) # (GND)))
-- \coins|Add0~7\ = CARRY((!\coins|Add0~5\) # (!\coins|saldo_reg\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \coins|saldo_reg\(3),
	datad => VCC,
	cin => \coins|Add0~5\,
	combout => \coins|Add0~6_combout\,
	cout => \coins|Add0~7\);

-- Location: LCCOMB_X8_Y23_N28
\coins|saldo_reg~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|saldo_reg~8_combout\ = (!\coins|process_0~6_combout\ & ((\coins|process_0~5_combout\ & ((\coins|Add0~6_combout\))) # (!\coins|process_0~5_combout\ & (\coins|Add1~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \coins|process_0~6_combout\,
	datab => \coins|Add1~4_combout\,
	datac => \coins|process_0~5_combout\,
	datad => \coins|Add0~6_combout\,
	combout => \coins|saldo_reg~8_combout\);

-- Location: FF_X8_Y23_N29
\coins|saldo_reg[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \coins|saldo_reg~8_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \coins|ALT_INV_saldo_reg[2]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \coins|saldo_reg\(3));

-- Location: LCCOMB_X7_Y23_N10
\coins|Add0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|Add0~8_combout\ = (\coins|saldo_reg\(4) & (\coins|Add0~7\ $ (GND))) # (!\coins|saldo_reg\(4) & (!\coins|Add0~7\ & VCC))
-- \coins|Add0~9\ = CARRY((\coins|saldo_reg\(4) & !\coins|Add0~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \coins|saldo_reg\(4),
	datad => VCC,
	cin => \coins|Add0~7\,
	combout => \coins|Add0~8_combout\,
	cout => \coins|Add0~9\);

-- Location: LCCOMB_X7_Y23_N12
\coins|Add0~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|Add0~10_combout\ = (\coins|saldo_reg\(5) & (!\coins|Add0~9\)) # (!\coins|saldo_reg\(5) & ((\coins|Add0~9\) # (GND)))
-- \coins|Add0~11\ = CARRY((!\coins|Add0~9\) # (!\coins|saldo_reg\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \coins|saldo_reg\(5),
	datad => VCC,
	cin => \coins|Add0~9\,
	combout => \coins|Add0~10_combout\,
	cout => \coins|Add0~11\);

-- Location: LCCOMB_X7_Y23_N14
\coins|Add0~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|Add0~12_combout\ = (\coins|saldo_reg\(6) & (\coins|Add0~11\ $ (GND))) # (!\coins|saldo_reg\(6) & (!\coins|Add0~11\ & VCC))
-- \coins|Add0~13\ = CARRY((\coins|saldo_reg\(6) & !\coins|Add0~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \coins|saldo_reg\(6),
	datad => VCC,
	cin => \coins|Add0~11\,
	combout => \coins|Add0~12_combout\,
	cout => \coins|Add0~13\);

-- Location: LCCOMB_X7_Y23_N16
\coins|Add0~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|Add0~14_combout\ = \coins|Add0~13\ $ (\coins|saldo_reg\(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \coins|saldo_reg\(7),
	cin => \coins|Add0~13\,
	combout => \coins|Add0~14_combout\);

-- Location: LCCOMB_X8_Y21_N6
\coins|saldo_reg[7]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|saldo_reg[7]~1_combout\ = (\coins|process_0~5_combout\ & ((\coins|Add0~14_combout\))) # (!\coins|process_0~5_combout\ & (\coins|Add1~12_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \coins|Add1~12_combout\,
	datac => \coins|Add0~14_combout\,
	datad => \coins|process_0~5_combout\,
	combout => \coins|saldo_reg[7]~1_combout\);

-- Location: LCCOMB_X8_Y21_N24
\coins|saldo_reg[7]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|saldo_reg[7]~2_combout\ = (\coins|saldo_reg[2]~0_combout\ & (((\coins|saldo_reg\(7))))) # (!\coins|saldo_reg[2]~0_combout\ & (\coins|saldo_reg[7]~1_combout\ & (!\coins|process_0~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \coins|saldo_reg[7]~1_combout\,
	datab => \coins|process_0~6_combout\,
	datac => \coins|saldo_reg\(7),
	datad => \coins|saldo_reg[2]~0_combout\,
	combout => \coins|saldo_reg[7]~2_combout\);

-- Location: FF_X8_Y21_N25
\coins|saldo_reg[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \coins|saldo_reg[7]~2_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \coins|saldo_reg\(7));

-- Location: FF_X8_Y21_N11
\key_prev[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => key_sync(0),
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_prev(0));

-- Location: LCCOMB_X9_Y23_N28
\coins|process_0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|process_0~3_combout\ = ((!\coins|saldo_reg\(2) & ((!\coins|saldo_reg\(0)) # (!\coins|saldo_reg\(1))))) # (!\coins|saldo_reg\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111101111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \coins|saldo_reg\(1),
	datab => \coins|saldo_reg\(0),
	datac => \coins|saldo_reg\(4),
	datad => \coins|saldo_reg\(2),
	combout => \coins|process_0~3_combout\);

-- Location: LCCOMB_X9_Y23_N22
\coins|process_0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|process_0~4_combout\ = ((!\coins|saldo_reg\(5) & ((\coins|process_0~3_combout\) # (!\coins|saldo_reg\(3))))) # (!\coins|saldo_reg\(6))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \coins|saldo_reg\(5),
	datab => \coins|saldo_reg\(3),
	datac => \coins|saldo_reg\(6),
	datad => \coins|process_0~3_combout\,
	combout => \coins|process_0~4_combout\);

-- Location: LCCOMB_X8_Y21_N10
\coins|process_0~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|process_0~5_combout\ = (key_sync(0) & (!\coins|saldo_reg\(7) & (!key_prev(0) & \coins|process_0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_sync(0),
	datab => \coins|saldo_reg\(7),
	datac => key_prev(0),
	datad => \coins|process_0~4_combout\,
	combout => \coins|process_0~5_combout\);

-- Location: LCCOMB_X7_Y23_N2
\coins|Add0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|Add0~0_combout\ = \coins|saldo_reg\(0) $ (VCC)
-- \coins|Add0~1\ = CARRY(\coins|saldo_reg\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \coins|saldo_reg\(0),
	datad => VCC,
	combout => \coins|Add0~0_combout\,
	cout => \coins|Add0~1\);

-- Location: LCCOMB_X8_Y23_N4
\coins|saldo_reg~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|saldo_reg~6_combout\ = (!\coins|process_0~6_combout\ & ((\coins|process_0~5_combout\ & ((\coins|Add0~0_combout\))) # (!\coins|process_0~5_combout\ & (\coins|saldo_reg\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \coins|process_0~6_combout\,
	datab => \coins|process_0~5_combout\,
	datac => \coins|saldo_reg\(0),
	datad => \coins|Add0~0_combout\,
	combout => \coins|saldo_reg~6_combout\);

-- Location: FF_X8_Y23_N5
\coins|saldo_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \coins|saldo_reg~6_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \coins|saldo_reg\(0));

-- Location: LCCOMB_X7_Y23_N4
\coins|Add0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|Add0~2_combout\ = (\coins|saldo_reg\(1) & (!\coins|Add0~1\)) # (!\coins|saldo_reg\(1) & ((\coins|Add0~1\) # (GND)))
-- \coins|Add0~3\ = CARRY((!\coins|Add0~1\) # (!\coins|saldo_reg\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \coins|saldo_reg\(1),
	datad => VCC,
	cin => \coins|Add0~1\,
	combout => \coins|Add0~2_combout\,
	cout => \coins|Add0~3\);

-- Location: LCCOMB_X8_Y23_N12
\coins|saldo_reg~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|saldo_reg~10_combout\ = (!\coins|process_0~6_combout\ & ((\coins|process_0~5_combout\ & (\coins|Add0~2_combout\)) # (!\coins|process_0~5_combout\ & ((\coins|Add1~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \coins|process_0~6_combout\,
	datab => \coins|Add0~2_combout\,
	datac => \coins|process_0~5_combout\,
	datad => \coins|Add1~0_combout\,
	combout => \coins|saldo_reg~10_combout\);

-- Location: FF_X8_Y23_N13
\coins|saldo_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \coins|saldo_reg~10_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \coins|ALT_INV_saldo_reg[2]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \coins|saldo_reg\(1));

-- Location: LCCOMB_X8_Y23_N2
\coins|saldo_reg~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|saldo_reg~9_combout\ = (!\coins|process_0~6_combout\ & ((\coins|process_0~5_combout\ & (\coins|Add0~4_combout\)) # (!\coins|process_0~5_combout\ & ((\coins|Add1~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \coins|process_0~6_combout\,
	datab => \coins|Add0~4_combout\,
	datac => \coins|process_0~5_combout\,
	datad => \coins|Add1~2_combout\,
	combout => \coins|saldo_reg~9_combout\);

-- Location: FF_X8_Y23_N3
\coins|saldo_reg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \coins|saldo_reg~9_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \coins|ALT_INV_saldo_reg[2]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \coins|saldo_reg\(2));

-- Location: LCCOMB_X9_Y23_N24
\coins|process_0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|process_0~0_combout\ = (\coins|saldo_reg\(4) & ((\coins|saldo_reg\(3)) # ((\coins|saldo_reg\(2) & \coins|saldo_reg\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \coins|saldo_reg\(2),
	datab => \coins|saldo_reg\(3),
	datac => \coins|saldo_reg\(4),
	datad => \coins|saldo_reg\(1),
	combout => \coins|process_0~0_combout\);

-- Location: LCCOMB_X9_Y23_N26
\coins|process_0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|process_0~1_combout\ = (\coins|saldo_reg\(6) & ((\coins|saldo_reg\(5)) # (\coins|process_0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \coins|saldo_reg\(5),
	datac => \coins|saldo_reg\(6),
	datad => \coins|process_0~0_combout\,
	combout => \coins|process_0~1_combout\);

-- Location: IOIBUF_X0_Y23_N15
\KEY[1]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY(1),
	o => \KEY[1]~input_o\);

-- Location: LCCOMB_X10_Y23_N26
\key_sync[1]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_sync[1]~1_combout\ = !\KEY[1]~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \KEY[1]~input_o\,
	combout => \key_sync[1]~1_combout\);

-- Location: FF_X10_Y23_N27
\key_sync[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \key_sync[1]~1_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_sync(1));

-- Location: FF_X10_Y23_N29
\key_prev[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => key_sync(1),
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_prev(1));

-- Location: LCCOMB_X10_Y23_N28
\coins|process_0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|process_0~2_combout\ = ((key_prev(1)) # (\coins|saldo_reg\(7))) # (!key_sync(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => key_sync(1),
	datac => key_prev(1),
	datad => \coins|saldo_reg\(7),
	combout => \coins|process_0~2_combout\);

-- Location: LCCOMB_X8_Y23_N8
\coins|saldo_reg[2]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|saldo_reg[2]~0_combout\ = (!\coins|process_0~6_combout\ & (!\coins|process_0~5_combout\ & ((\coins|process_0~1_combout\) # (\coins|process_0~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010100000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \coins|process_0~6_combout\,
	datab => \coins|process_0~1_combout\,
	datac => \coins|process_0~5_combout\,
	datad => \coins|process_0~2_combout\,
	combout => \coins|saldo_reg[2]~0_combout\);

-- Location: LCCOMB_X8_Y23_N10
\coins|saldo_reg[6]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|saldo_reg[6]~3_combout\ = (\coins|process_0~5_combout\ & ((\coins|Add0~12_combout\))) # (!\coins|process_0~5_combout\ & (\coins|Add1~10_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \coins|Add1~10_combout\,
	datac => \coins|process_0~5_combout\,
	datad => \coins|Add0~12_combout\,
	combout => \coins|saldo_reg[6]~3_combout\);

-- Location: LCCOMB_X8_Y23_N0
\coins|saldo_reg[6]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|saldo_reg[6]~4_combout\ = (\coins|saldo_reg[2]~0_combout\ & (((\coins|saldo_reg\(6))))) # (!\coins|saldo_reg[2]~0_combout\ & (!\coins|process_0~6_combout\ & ((\coins|saldo_reg[6]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \coins|process_0~6_combout\,
	datab => \coins|saldo_reg[2]~0_combout\,
	datac => \coins|saldo_reg\(6),
	datad => \coins|saldo_reg[6]~3_combout\,
	combout => \coins|saldo_reg[6]~4_combout\);

-- Location: FF_X8_Y23_N1
\coins|saldo_reg[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \coins|saldo_reg[6]~4_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \coins|saldo_reg\(6));

-- Location: IOIBUF_X0_Y27_N1
\SW[1]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(1),
	o => \SW[1]~input_o\);

-- Location: LCCOMB_X9_Y22_N24
\selector|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \selector|Mux1~0_combout\ = (\SW[2]~input_o\ & (\SW[1]~input_o\ & !\SW[3]~input_o\)) # (!\SW[2]~input_o\ & ((\SW[3]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datab => \SW[2]~input_o\,
	datad => \SW[3]~input_o\,
	combout => \selector|Mux1~0_combout\);

-- Location: IOIBUF_X0_Y24_N1
\SW[0]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(0),
	o => \SW[0]~input_o\);

-- Location: LCCOMB_X9_Y20_N16
\selector|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \selector|Mux2~0_combout\ = (\SW[2]~input_o\ & ((\SW[1]~input_o\ & (\SW[0]~input_o\ & \SW[3]~input_o\)) # (!\SW[1]~input_o\ & ((!\SW[3]~input_o\))))) # (!\SW[2]~input_o\ & ((\SW[0]~input_o\ & ((\SW[1]~input_o\) # (\SW[3]~input_o\))) # (!\SW[0]~input_o\ & 
-- (\SW[1]~input_o\ & \SW[3]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010001001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \SW[0]~input_o\,
	datac => \SW[1]~input_o\,
	datad => \SW[3]~input_o\,
	combout => \selector|Mux2~0_combout\);

-- Location: LCCOMB_X8_Y22_N16
\selector|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \selector|Mux3~0_combout\ = \SW[3]~input_o\ $ (((\SW[1]~input_o\ & (\SW[0]~input_o\ $ (!\SW[2]~input_o\))) # (!\SW[1]~input_o\ & ((\SW[0]~input_o\) # (\SW[2]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010110110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datab => \SW[0]~input_o\,
	datac => \SW[3]~input_o\,
	datad => \SW[2]~input_o\,
	combout => \selector|Mux3~0_combout\);

-- Location: LCCOMB_X8_Y20_N20
\selector|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \selector|Mux4~0_combout\ = \SW[2]~input_o\ $ (((!\SW[1]~input_o\ & \SW[0]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datab => \SW[0]~input_o\,
	datad => \SW[2]~input_o\,
	combout => \selector|Mux4~0_combout\);

-- Location: LCCOMB_X9_Y20_N10
\selector|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \selector|Mux5~0_combout\ = \SW[1]~input_o\ $ (\SW[0]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SW[1]~input_o\,
	datad => \SW[0]~input_o\,
	combout => \selector|Mux5~0_combout\);

-- Location: LCCOMB_X8_Y23_N14
\stocker|LessThan1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|LessThan1~1_cout\ = CARRY((!\SW[0]~input_o\ & !\coins|saldo_reg\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \SW[0]~input_o\,
	datab => \coins|saldo_reg\(0),
	datad => VCC,
	cout => \stocker|LessThan1~1_cout\);

-- Location: LCCOMB_X8_Y23_N16
\stocker|LessThan1~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|LessThan1~3_cout\ = CARRY((\coins|saldo_reg\(1) & ((!\stocker|LessThan1~1_cout\) # (!\selector|Mux5~0_combout\))) # (!\coins|saldo_reg\(1) & (!\selector|Mux5~0_combout\ & !\stocker|LessThan1~1_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \coins|saldo_reg\(1),
	datab => \selector|Mux5~0_combout\,
	datad => VCC,
	cin => \stocker|LessThan1~1_cout\,
	cout => \stocker|LessThan1~3_cout\);

-- Location: LCCOMB_X8_Y23_N18
\stocker|LessThan1~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|LessThan1~5_cout\ = CARRY((\selector|Mux4~0_combout\ & (!\coins|saldo_reg\(2) & !\stocker|LessThan1~3_cout\)) # (!\selector|Mux4~0_combout\ & ((!\stocker|LessThan1~3_cout\) # (!\coins|saldo_reg\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \selector|Mux4~0_combout\,
	datab => \coins|saldo_reg\(2),
	datad => VCC,
	cin => \stocker|LessThan1~3_cout\,
	cout => \stocker|LessThan1~5_cout\);

-- Location: LCCOMB_X8_Y23_N20
\stocker|LessThan1~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|LessThan1~7_cout\ = CARRY((\selector|Mux3~0_combout\ & (\coins|saldo_reg\(3) & !\stocker|LessThan1~5_cout\)) # (!\selector|Mux3~0_combout\ & ((\coins|saldo_reg\(3)) # (!\stocker|LessThan1~5_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \selector|Mux3~0_combout\,
	datab => \coins|saldo_reg\(3),
	datad => VCC,
	cin => \stocker|LessThan1~5_cout\,
	cout => \stocker|LessThan1~7_cout\);

-- Location: LCCOMB_X8_Y23_N22
\stocker|LessThan1~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|LessThan1~9_cout\ = CARRY((\coins|saldo_reg\(4) & (\selector|Mux2~0_combout\ & !\stocker|LessThan1~7_cout\)) # (!\coins|saldo_reg\(4) & ((\selector|Mux2~0_combout\) # (!\stocker|LessThan1~7_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \coins|saldo_reg\(4),
	datab => \selector|Mux2~0_combout\,
	datad => VCC,
	cin => \stocker|LessThan1~7_cout\,
	cout => \stocker|LessThan1~9_cout\);

-- Location: LCCOMB_X8_Y23_N24
\stocker|LessThan1~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|LessThan1~11_cout\ = CARRY((\coins|saldo_reg\(5) & ((!\stocker|LessThan1~9_cout\) # (!\selector|Mux1~0_combout\))) # (!\coins|saldo_reg\(5) & (!\selector|Mux1~0_combout\ & !\stocker|LessThan1~9_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \coins|saldo_reg\(5),
	datab => \selector|Mux1~0_combout\,
	datad => VCC,
	cin => \stocker|LessThan1~9_cout\,
	cout => \stocker|LessThan1~11_cout\);

-- Location: LCCOMB_X8_Y23_N26
\stocker|LessThan1~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|LessThan1~12_combout\ = (\selector|Mux0~0_combout\ & ((!\coins|saldo_reg\(6)) # (!\stocker|LessThan1~11_cout\))) # (!\selector|Mux0~0_combout\ & (!\stocker|LessThan1~11_cout\ & !\coins|saldo_reg\(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \selector|Mux0~0_combout\,
	datad => \coins|saldo_reg\(6),
	cin => \stocker|LessThan1~11_cout\,
	combout => \stocker|LessThan1~12_combout\);

-- Location: IOIBUF_X0_Y23_N1
\KEY[2]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY(2),
	o => \KEY[2]~input_o\);

-- Location: LCCOMB_X10_Y23_N12
\key_sync[2]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \key_sync[2]~0_combout\ = !\KEY[2]~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \KEY[2]~input_o\,
	combout => \key_sync[2]~0_combout\);

-- Location: FF_X10_Y23_N13
\key_sync[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \key_sync[2]~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_sync(2));

-- Location: FF_X10_Y23_N21
\key_prev[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => key_sync(2),
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => key_prev(2));

-- Location: LCCOMB_X10_Y23_N30
buy_pulse : cycloneiii_lcell_comb
-- Equation(s):
-- \buy_pulse~combout\ = (!key_prev(2) & key_sync(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => key_prev(2),
	datad => key_sync(2),
	combout => \buy_pulse~combout\);

-- Location: LCCOMB_X11_Y22_N18
\stocker|stock_ram[15][0]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[15][0]~feeder_combout\ = \stocker|Mux3~9_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \stocker|Mux3~9_combout\,
	combout => \stocker|stock_ram[15][0]~feeder_combout\);

-- Location: LCCOMB_X8_Y22_N10
\stocker|Decoder0~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~16_combout\ = (\SW[1]~input_o\ & (\SW[2]~input_o\ & (\SW[0]~input_o\ & \stocker|process_0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datab => \SW[2]~input_o\,
	datac => \SW[0]~input_o\,
	datad => \stocker|process_0~0_combout\,
	combout => \stocker|Decoder0~16_combout\);

-- Location: LCCOMB_X11_Y22_N26
\stocker|Decoder0~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~25_combout\ = (\SW[3]~input_o\ & \stocker|Decoder0~16_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SW[3]~input_o\,
	datad => \stocker|Decoder0~16_combout\,
	combout => \stocker|Decoder0~25_combout\);

-- Location: FF_X11_Y22_N19
\stocker|stock_ram[15][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[15][0]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~25_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[15][0]~q\);

-- Location: LCCOMB_X9_Y22_N2
\stocker|Decoder0~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~12_combout\ = (!\SW[1]~input_o\ & (\SW[0]~input_o\ & (\SW[2]~input_o\ & \stocker|process_0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datab => \SW[0]~input_o\,
	datac => \SW[2]~input_o\,
	datad => \stocker|process_0~0_combout\,
	combout => \stocker|Decoder0~12_combout\);

-- Location: LCCOMB_X10_Y22_N2
\stocker|Decoder0~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~22_combout\ = (\SW[3]~input_o\ & \stocker|Decoder0~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[3]~input_o\,
	datad => \stocker|Decoder0~12_combout\,
	combout => \stocker|Decoder0~22_combout\);

-- Location: FF_X10_Y22_N13
\stocker|stock_ram[13][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Mux3~9_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[13][0]~q\);

-- Location: LCCOMB_X7_Y22_N28
\stocker|Decoder0~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~14_combout\ = (!\SW[1]~input_o\ & (\SW[2]~input_o\ & (\stocker|process_0~0_combout\ & !\SW[0]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datab => \SW[2]~input_o\,
	datac => \stocker|process_0~0_combout\,
	datad => \SW[0]~input_o\,
	combout => \stocker|Decoder0~14_combout\);

-- Location: LCCOMB_X6_Y22_N4
\stocker|Decoder0~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~24_combout\ = (\SW[3]~input_o\ & \stocker|Decoder0~14_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \SW[3]~input_o\,
	datad => \stocker|Decoder0~14_combout\,
	combout => \stocker|Decoder0~24_combout\);

-- Location: FF_X6_Y22_N7
\stocker|stock_ram[12][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Mux3~9_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[12][0]~q\);

-- Location: LCCOMB_X6_Y22_N20
\stocker|stock_ram[14][0]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[14][0]~feeder_combout\ = \stocker|Mux3~9_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \stocker|Mux3~9_combout\,
	combout => \stocker|stock_ram[14][0]~feeder_combout\);

-- Location: LCCOMB_X7_Y22_N0
\stocker|Decoder0~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~9_combout\ = (\SW[1]~input_o\ & (\SW[2]~input_o\ & (\buy_pulse~combout\ & !\SW[0]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datab => \SW[2]~input_o\,
	datac => \buy_pulse~combout\,
	datad => \SW[0]~input_o\,
	combout => \stocker|Decoder0~9_combout\);

-- Location: LCCOMB_X6_Y22_N12
\stocker|Decoder0~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~10_combout\ = (\stocker|Decoder0~9_combout\ & (!\stocker|LessThan2~0_combout\ & ((\coins|saldo_reg\(7)) # (!\stocker|LessThan1~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \coins|saldo_reg\(7),
	datab => \stocker|LessThan1~12_combout\,
	datac => \stocker|Decoder0~9_combout\,
	datad => \stocker|LessThan2~0_combout\,
	combout => \stocker|Decoder0~10_combout\);

-- Location: LCCOMB_X6_Y22_N2
\stocker|Decoder0~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~23_combout\ = (\SW[3]~input_o\ & \stocker|Decoder0~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \SW[3]~input_o\,
	datad => \stocker|Decoder0~10_combout\,
	combout => \stocker|Decoder0~23_combout\);

-- Location: FF_X6_Y22_N21
\stocker|stock_ram[14][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[14][0]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~23_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[14][0]~q\);

-- Location: LCCOMB_X6_Y22_N6
\stocker|Mux3~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux3~7_combout\ = (\SW[1]~input_o\ & ((\SW[0]~input_o\) # ((!\stocker|stock_ram[14][0]~q\)))) # (!\SW[1]~input_o\ & (!\SW[0]~input_o\ & (!\stocker|stock_ram[12][0]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100110101011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datab => \SW[0]~input_o\,
	datac => \stocker|stock_ram[12][0]~q\,
	datad => \stocker|stock_ram[14][0]~q\,
	combout => \stocker|Mux3~7_combout\);

-- Location: LCCOMB_X10_Y22_N12
\stocker|Mux3~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux3~8_combout\ = (\SW[0]~input_o\ & ((\stocker|Mux3~7_combout\ & (!\stocker|stock_ram[15][0]~q\)) # (!\stocker|Mux3~7_combout\ & ((!\stocker|stock_ram[13][0]~q\))))) # (!\SW[0]~input_o\ & (((\stocker|Mux3~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[0]~input_o\,
	datab => \stocker|stock_ram[15][0]~q\,
	datac => \stocker|stock_ram[13][0]~q\,
	datad => \stocker|Mux3~7_combout\,
	combout => \stocker|Mux3~8_combout\);

-- Location: LCCOMB_X12_Y22_N10
\stocker|stock_ram[11][0]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[11][0]~feeder_combout\ = \stocker|Mux3~9_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \stocker|Mux3~9_combout\,
	combout => \stocker|stock_ram[11][0]~feeder_combout\);

-- Location: LCCOMB_X10_Y22_N26
\stocker|Decoder0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~6_combout\ = (\SW[0]~input_o\ & (\SW[1]~input_o\ & (\buy_pulse~combout\ & !\SW[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[0]~input_o\,
	datab => \SW[1]~input_o\,
	datac => \buy_pulse~combout\,
	datad => \SW[2]~input_o\,
	combout => \stocker|Decoder0~6_combout\);

-- Location: LCCOMB_X9_Y22_N4
\stocker|Decoder0~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~7_combout\ = (\stocker|Decoder0~6_combout\ & (!\stocker|LessThan2~0_combout\ & ((\coins|saldo_reg\(7)) # (!\stocker|LessThan1~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|LessThan1~12_combout\,
	datab => \stocker|Decoder0~6_combout\,
	datac => \coins|saldo_reg\(7),
	datad => \stocker|LessThan2~0_combout\,
	combout => \stocker|Decoder0~7_combout\);

-- Location: LCCOMB_X12_Y22_N14
\stocker|Decoder0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~8_combout\ = (\SW[3]~input_o\ & \stocker|Decoder0~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[3]~input_o\,
	datac => \stocker|Decoder0~7_combout\,
	combout => \stocker|Decoder0~8_combout\);

-- Location: FF_X12_Y22_N11
\stocker|stock_ram[11][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[11][0]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[11][0]~q\);

-- Location: LCCOMB_X9_Y22_N18
\stocker|Decoder0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~0_combout\ = (\SW[1]~input_o\ & (!\SW[0]~input_o\ & (!\SW[2]~input_o\ & \stocker|process_0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datab => \SW[0]~input_o\,
	datac => \SW[2]~input_o\,
	datad => \stocker|process_0~0_combout\,
	combout => \stocker|Decoder0~0_combout\);

-- Location: LCCOMB_X11_Y22_N0
\stocker|Decoder0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~1_combout\ = (\SW[3]~input_o\ & \stocker|Decoder0~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SW[3]~input_o\,
	datad => \stocker|Decoder0~0_combout\,
	combout => \stocker|Decoder0~1_combout\);

-- Location: FF_X11_Y22_N5
\stocker|stock_ram[10][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Mux3~9_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[10][0]~q\);

-- Location: LCCOMB_X10_Y22_N8
\stocker|Decoder0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~4_combout\ = (!\SW[2]~input_o\ & (!\SW[1]~input_o\ & (!\SW[0]~input_o\ & \stocker|process_0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \SW[1]~input_o\,
	datac => \SW[0]~input_o\,
	datad => \stocker|process_0~0_combout\,
	combout => \stocker|Decoder0~4_combout\);

-- Location: LCCOMB_X12_Y22_N4
\stocker|Decoder0~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~5_combout\ = (\SW[3]~input_o\ & \stocker|Decoder0~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \SW[3]~input_o\,
	datad => \stocker|Decoder0~4_combout\,
	combout => \stocker|Decoder0~5_combout\);

-- Location: FF_X12_Y22_N17
\stocker|stock_ram[8][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Mux3~9_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[8][0]~q\);

-- Location: LCCOMB_X10_Y22_N22
\stocker|stock_ram[9][0]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[9][0]~feeder_combout\ = \stocker|Mux3~9_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \stocker|Mux3~9_combout\,
	combout => \stocker|stock_ram[9][0]~feeder_combout\);

-- Location: LCCOMB_X9_Y20_N2
\stocker|Decoder0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~2_combout\ = (!\SW[2]~input_o\ & (!\SW[1]~input_o\ & (\SW[0]~input_o\ & \stocker|process_0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \SW[1]~input_o\,
	datac => \SW[0]~input_o\,
	datad => \stocker|process_0~0_combout\,
	combout => \stocker|Decoder0~2_combout\);

-- Location: LCCOMB_X10_Y22_N6
\stocker|Decoder0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~3_combout\ = (\SW[3]~input_o\ & \stocker|Decoder0~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \SW[3]~input_o\,
	datad => \stocker|Decoder0~2_combout\,
	combout => \stocker|Decoder0~3_combout\);

-- Location: FF_X10_Y22_N23
\stocker|stock_ram[9][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[9][0]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[9][0]~q\);

-- Location: LCCOMB_X12_Y22_N16
\stocker|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux3~0_combout\ = (\SW[1]~input_o\ & (\SW[0]~input_o\)) # (!\SW[1]~input_o\ & ((\SW[0]~input_o\ & ((!\stocker|stock_ram[9][0]~q\))) # (!\SW[0]~input_o\ & (!\stocker|stock_ram[8][0]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100111001101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datab => \SW[0]~input_o\,
	datac => \stocker|stock_ram[8][0]~q\,
	datad => \stocker|stock_ram[9][0]~q\,
	combout => \stocker|Mux3~0_combout\);

-- Location: LCCOMB_X11_Y22_N4
\stocker|Mux3~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux3~1_combout\ = (\SW[1]~input_o\ & ((\stocker|Mux3~0_combout\ & (!\stocker|stock_ram[11][0]~q\)) # (!\stocker|Mux3~0_combout\ & ((!\stocker|stock_ram[10][0]~q\))))) # (!\SW[1]~input_o\ & (((\stocker|Mux3~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datab => \stocker|stock_ram[11][0]~q\,
	datac => \stocker|stock_ram[10][0]~q\,
	datad => \stocker|Mux3~0_combout\,
	combout => \stocker|Mux3~1_combout\);

-- Location: LCCOMB_X8_Y22_N30
\stocker|stock_ram[5][0]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[5][0]~feeder_combout\ = \stocker|Mux3~9_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \stocker|Mux3~9_combout\,
	combout => \stocker|stock_ram[5][0]~feeder_combout\);

-- Location: LCCOMB_X8_Y22_N12
\stocker|Decoder0~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~13_combout\ = (!\SW[3]~input_o\ & \stocker|Decoder0~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \SW[3]~input_o\,
	datad => \stocker|Decoder0~12_combout\,
	combout => \stocker|Decoder0~13_combout\);

-- Location: FF_X8_Y22_N31
\stocker|stock_ram[5][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[5][0]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[5][0]~q\);

-- Location: LCCOMB_X8_Y22_N28
\stocker|Decoder0~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~17_combout\ = (!\SW[3]~input_o\ & \stocker|Decoder0~16_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \SW[3]~input_o\,
	datad => \stocker|Decoder0~16_combout\,
	combout => \stocker|Decoder0~17_combout\);

-- Location: FF_X8_Y22_N5
\stocker|stock_ram[7][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Mux3~9_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[7][0]~q\);

-- Location: LCCOMB_X7_Y22_N10
\stocker|Decoder0~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~15_combout\ = (!\SW[3]~input_o\ & \stocker|Decoder0~14_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SW[3]~input_o\,
	datad => \stocker|Decoder0~14_combout\,
	combout => \stocker|Decoder0~15_combout\);

-- Location: FF_X7_Y22_N19
\stocker|stock_ram[4][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Mux3~9_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[4][0]~q\);

-- Location: LCCOMB_X7_Y22_N12
\stocker|stock_ram[6][0]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[6][0]~feeder_combout\ = \stocker|Mux3~9_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \stocker|Mux3~9_combout\,
	combout => \stocker|stock_ram[6][0]~feeder_combout\);

-- Location: LCCOMB_X7_Y22_N2
\stocker|Decoder0~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~11_combout\ = (!\SW[3]~input_o\ & \stocker|Decoder0~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SW[3]~input_o\,
	datad => \stocker|Decoder0~10_combout\,
	combout => \stocker|Decoder0~11_combout\);

-- Location: FF_X7_Y22_N13
\stocker|stock_ram[6][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[6][0]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[6][0]~q\);

-- Location: LCCOMB_X7_Y22_N18
\stocker|Mux3~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux3~2_combout\ = (\SW[1]~input_o\ & ((\SW[0]~input_o\) # ((!\stocker|stock_ram[6][0]~q\)))) # (!\SW[1]~input_o\ & (!\SW[0]~input_o\ & (!\stocker|stock_ram[4][0]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100110101011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datab => \SW[0]~input_o\,
	datac => \stocker|stock_ram[4][0]~q\,
	datad => \stocker|stock_ram[6][0]~q\,
	combout => \stocker|Mux3~2_combout\);

-- Location: LCCOMB_X8_Y22_N4
\stocker|Mux3~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux3~3_combout\ = (\SW[0]~input_o\ & ((\stocker|Mux3~2_combout\ & ((!\stocker|stock_ram[7][0]~q\))) # (!\stocker|Mux3~2_combout\ & (!\stocker|stock_ram[5][0]~q\)))) # (!\SW[0]~input_o\ & (((\stocker|Mux3~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|stock_ram[5][0]~q\,
	datab => \SW[0]~input_o\,
	datac => \stocker|stock_ram[7][0]~q\,
	datad => \stocker|Mux3~2_combout\,
	combout => \stocker|Mux3~3_combout\);

-- Location: LCCOMB_X8_Y20_N16
\stocker|stock_ram[2][0]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[2][0]~feeder_combout\ = \stocker|Mux3~9_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \stocker|Mux3~9_combout\,
	combout => \stocker|stock_ram[2][0]~feeder_combout\);

-- Location: LCCOMB_X9_Y22_N10
\stocker|Decoder0~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~18_combout\ = (!\SW[3]~input_o\ & \stocker|Decoder0~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SW[3]~input_o\,
	datad => \stocker|Decoder0~0_combout\,
	combout => \stocker|Decoder0~18_combout\);

-- Location: FF_X8_Y20_N17
\stocker|stock_ram[2][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[2][0]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[2][0]~q\);

-- Location: LCCOMB_X8_Y20_N24
\stocker|Decoder0~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~21_combout\ = (!\SW[3]~input_o\ & \stocker|Decoder0~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \SW[3]~input_o\,
	datad => \stocker|Decoder0~7_combout\,
	combout => \stocker|Decoder0~21_combout\);

-- Location: FF_X8_Y20_N7
\stocker|stock_ram[3][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Mux3~9_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[3][0]~q\);

-- Location: LCCOMB_X9_Y20_N26
\stocker|Decoder0~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~20_combout\ = (!\SW[3]~input_o\ & \stocker|Decoder0~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SW[3]~input_o\,
	datad => \stocker|Decoder0~4_combout\,
	combout => \stocker|Decoder0~20_combout\);

-- Location: FF_X9_Y20_N5
\stocker|stock_ram[0][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Mux3~9_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[0][0]~q\);

-- Location: LCCOMB_X9_Y20_N6
\stocker|stock_ram[1][0]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[1][0]~feeder_combout\ = \stocker|Mux3~9_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \stocker|Mux3~9_combout\,
	combout => \stocker|stock_ram[1][0]~feeder_combout\);

-- Location: LCCOMB_X9_Y20_N12
\stocker|Decoder0~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Decoder0~19_combout\ = (!\SW[3]~input_o\ & \stocker|Decoder0~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SW[3]~input_o\,
	datad => \stocker|Decoder0~2_combout\,
	combout => \stocker|Decoder0~19_combout\);

-- Location: FF_X9_Y20_N7
\stocker|stock_ram[1][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[1][0]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[1][0]~q\);

-- Location: LCCOMB_X9_Y20_N4
\stocker|Mux3~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux3~4_combout\ = (\SW[0]~input_o\ & ((\SW[1]~input_o\) # ((!\stocker|stock_ram[1][0]~q\)))) # (!\SW[0]~input_o\ & (!\SW[1]~input_o\ & (!\stocker|stock_ram[0][0]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100110101011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[0]~input_o\,
	datab => \SW[1]~input_o\,
	datac => \stocker|stock_ram[0][0]~q\,
	datad => \stocker|stock_ram[1][0]~q\,
	combout => \stocker|Mux3~4_combout\);

-- Location: LCCOMB_X8_Y20_N6
\stocker|Mux3~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux3~5_combout\ = (\SW[1]~input_o\ & ((\stocker|Mux3~4_combout\ & ((!\stocker|stock_ram[3][0]~q\))) # (!\stocker|Mux3~4_combout\ & (!\stocker|stock_ram[2][0]~q\)))) # (!\SW[1]~input_o\ & (((\stocker|Mux3~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datab => \stocker|stock_ram[2][0]~q\,
	datac => \stocker|stock_ram[3][0]~q\,
	datad => \stocker|Mux3~4_combout\,
	combout => \stocker|Mux3~5_combout\);

-- Location: LCCOMB_X8_Y22_N2
\stocker|Mux3~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux3~6_combout\ = (\SW[3]~input_o\ & (\SW[2]~input_o\)) # (!\SW[3]~input_o\ & ((\SW[2]~input_o\ & (\stocker|Mux3~3_combout\)) # (!\SW[2]~input_o\ & ((\stocker|Mux3~5_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[3]~input_o\,
	datab => \SW[2]~input_o\,
	datac => \stocker|Mux3~3_combout\,
	datad => \stocker|Mux3~5_combout\,
	combout => \stocker|Mux3~6_combout\);

-- Location: LCCOMB_X11_Y22_N8
\stocker|Mux3~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux3~9_combout\ = (\SW[3]~input_o\ & ((\stocker|Mux3~6_combout\ & (\stocker|Mux3~8_combout\)) # (!\stocker|Mux3~6_combout\ & ((\stocker|Mux3~1_combout\))))) # (!\SW[3]~input_o\ & (((\stocker|Mux3~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|Mux3~8_combout\,
	datab => \SW[3]~input_o\,
	datac => \stocker|Mux3~1_combout\,
	datad => \stocker|Mux3~6_combout\,
	combout => \stocker|Mux3~9_combout\);

-- Location: LCCOMB_X11_Y22_N2
\stocker|Add1~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Add1~2_combout\ = \stocker|Mux3~9_combout\ $ (!\stocker|Mux2~9_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \stocker|Mux3~9_combout\,
	datad => \stocker|Mux2~9_combout\,
	combout => \stocker|Add1~2_combout\);

-- Location: LCCOMB_X6_Y22_N10
\stocker|stock_ram[14][1]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[14][1]~feeder_combout\ = \stocker|Add1~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \stocker|Add1~2_combout\,
	combout => \stocker|stock_ram[14][1]~feeder_combout\);

-- Location: FF_X6_Y22_N11
\stocker|stock_ram[14][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[14][1]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~23_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[14][1]~q\);

-- Location: FF_X12_Y22_N13
\stocker|stock_ram[8][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~2_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[8][1]~q\);

-- Location: LCCOMB_X11_Y22_N30
\stocker|stock_ram[10][1]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[10][1]~feeder_combout\ = \stocker|Add1~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \stocker|Add1~2_combout\,
	combout => \stocker|stock_ram[10][1]~feeder_combout\);

-- Location: FF_X11_Y22_N31
\stocker|stock_ram[10][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[10][1]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[10][1]~q\);

-- Location: LCCOMB_X12_Y22_N12
\stocker|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux2~0_combout\ = (\SW[2]~input_o\ & (\SW[1]~input_o\)) # (!\SW[2]~input_o\ & ((\SW[1]~input_o\ & ((!\stocker|stock_ram[10][1]~q\))) # (!\SW[1]~input_o\ & (!\stocker|stock_ram[8][1]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100111001101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \SW[1]~input_o\,
	datac => \stocker|stock_ram[8][1]~q\,
	datad => \stocker|stock_ram[10][1]~q\,
	combout => \stocker|Mux2~0_combout\);

-- Location: LCCOMB_X6_Y22_N24
\stocker|stock_ram[12][1]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[12][1]~feeder_combout\ = \stocker|Add1~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \stocker|Add1~2_combout\,
	combout => \stocker|stock_ram[12][1]~feeder_combout\);

-- Location: FF_X6_Y22_N25
\stocker|stock_ram[12][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[12][1]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[12][1]~q\);

-- Location: LCCOMB_X9_Y22_N12
\stocker|Mux2~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux2~1_combout\ = (\SW[2]~input_o\ & ((\stocker|Mux2~0_combout\ & (!\stocker|stock_ram[14][1]~q\)) # (!\stocker|Mux2~0_combout\ & ((!\stocker|stock_ram[12][1]~q\))))) # (!\SW[2]~input_o\ & (((\stocker|Mux2~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111000001111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|stock_ram[14][1]~q\,
	datab => \SW[2]~input_o\,
	datac => \stocker|Mux2~0_combout\,
	datad => \stocker|stock_ram[12][1]~q\,
	combout => \stocker|Mux2~1_combout\);

-- Location: LCCOMB_X11_Y22_N24
\stocker|stock_ram[15][1]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[15][1]~feeder_combout\ = \stocker|Add1~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \stocker|Add1~2_combout\,
	combout => \stocker|stock_ram[15][1]~feeder_combout\);

-- Location: FF_X11_Y22_N25
\stocker|stock_ram[15][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[15][1]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~25_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[15][1]~q\);

-- Location: FF_X10_Y22_N11
\stocker|stock_ram[13][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~2_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[13][1]~q\);

-- Location: FF_X10_Y22_N25
\stocker|stock_ram[9][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~2_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[9][1]~q\);

-- Location: LCCOMB_X12_Y22_N26
\stocker|stock_ram[11][1]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[11][1]~feeder_combout\ = \stocker|Add1~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \stocker|Add1~2_combout\,
	combout => \stocker|stock_ram[11][1]~feeder_combout\);

-- Location: FF_X12_Y22_N27
\stocker|stock_ram[11][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[11][1]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[11][1]~q\);

-- Location: LCCOMB_X10_Y22_N24
\stocker|Mux2~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux2~7_combout\ = (\SW[2]~input_o\ & (\SW[1]~input_o\)) # (!\SW[2]~input_o\ & ((\SW[1]~input_o\ & ((!\stocker|stock_ram[11][1]~q\))) # (!\SW[1]~input_o\ & (!\stocker|stock_ram[9][1]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100111001101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \SW[1]~input_o\,
	datac => \stocker|stock_ram[9][1]~q\,
	datad => \stocker|stock_ram[11][1]~q\,
	combout => \stocker|Mux2~7_combout\);

-- Location: LCCOMB_X10_Y22_N10
\stocker|Mux2~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux2~8_combout\ = (\SW[2]~input_o\ & ((\stocker|Mux2~7_combout\ & (!\stocker|stock_ram[15][1]~q\)) # (!\stocker|Mux2~7_combout\ & ((!\stocker|stock_ram[13][1]~q\))))) # (!\SW[2]~input_o\ & (((\stocker|Mux2~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \stocker|stock_ram[15][1]~q\,
	datac => \stocker|stock_ram[13][1]~q\,
	datad => \stocker|Mux2~7_combout\,
	combout => \stocker|Mux2~8_combout\);

-- Location: LCCOMB_X8_Y22_N20
\stocker|stock_ram[5][1]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[5][1]~feeder_combout\ = \stocker|Add1~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \stocker|Add1~2_combout\,
	combout => \stocker|stock_ram[5][1]~feeder_combout\);

-- Location: FF_X8_Y22_N21
\stocker|stock_ram[5][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[5][1]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[5][1]~q\);

-- Location: FF_X8_Y22_N27
\stocker|stock_ram[7][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~2_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[7][1]~q\);

-- Location: FF_X9_Y20_N15
\stocker|stock_ram[1][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~2_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[1][1]~q\);

-- Location: LCCOMB_X8_Y20_N8
\stocker|stock_ram[3][1]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[3][1]~feeder_combout\ = \stocker|Add1~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \stocker|Add1~2_combout\,
	combout => \stocker|stock_ram[3][1]~feeder_combout\);

-- Location: FF_X8_Y20_N9
\stocker|stock_ram[3][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[3][1]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[3][1]~q\);

-- Location: LCCOMB_X9_Y20_N14
\stocker|Mux2~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux2~2_combout\ = (\SW[2]~input_o\ & (\SW[1]~input_o\)) # (!\SW[2]~input_o\ & ((\SW[1]~input_o\ & ((!\stocker|stock_ram[3][1]~q\))) # (!\SW[1]~input_o\ & (!\stocker|stock_ram[1][1]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100111001101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \SW[1]~input_o\,
	datac => \stocker|stock_ram[1][1]~q\,
	datad => \stocker|stock_ram[3][1]~q\,
	combout => \stocker|Mux2~2_combout\);

-- Location: LCCOMB_X8_Y22_N26
\stocker|Mux2~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux2~3_combout\ = (\SW[2]~input_o\ & ((\stocker|Mux2~2_combout\ & ((!\stocker|stock_ram[7][1]~q\))) # (!\stocker|Mux2~2_combout\ & (!\stocker|stock_ram[5][1]~q\)))) # (!\SW[2]~input_o\ & (((\stocker|Mux2~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \stocker|stock_ram[5][1]~q\,
	datac => \stocker|stock_ram[7][1]~q\,
	datad => \stocker|Mux2~2_combout\,
	combout => \stocker|Mux2~3_combout\);

-- Location: LCCOMB_X7_Y22_N16
\stocker|stock_ram[4][1]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[4][1]~feeder_combout\ = \stocker|Add1~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \stocker|Add1~2_combout\,
	combout => \stocker|stock_ram[4][1]~feeder_combout\);

-- Location: FF_X7_Y22_N17
\stocker|stock_ram[4][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[4][1]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[4][1]~q\);

-- Location: FF_X7_Y22_N15
\stocker|stock_ram[6][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~2_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[6][1]~q\);

-- Location: FF_X9_Y20_N21
\stocker|stock_ram[0][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~2_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[0][1]~q\);

-- Location: LCCOMB_X8_Y20_N14
\stocker|stock_ram[2][1]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[2][1]~feeder_combout\ = \stocker|Add1~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \stocker|Add1~2_combout\,
	combout => \stocker|stock_ram[2][1]~feeder_combout\);

-- Location: FF_X8_Y20_N15
\stocker|stock_ram[2][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[2][1]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[2][1]~q\);

-- Location: LCCOMB_X9_Y20_N20
\stocker|Mux2~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux2~4_combout\ = (\SW[2]~input_o\ & (\SW[1]~input_o\)) # (!\SW[2]~input_o\ & ((\SW[1]~input_o\ & ((!\stocker|stock_ram[2][1]~q\))) # (!\SW[1]~input_o\ & (!\stocker|stock_ram[0][1]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100111001101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \SW[1]~input_o\,
	datac => \stocker|stock_ram[0][1]~q\,
	datad => \stocker|stock_ram[2][1]~q\,
	combout => \stocker|Mux2~4_combout\);

-- Location: LCCOMB_X7_Y22_N14
\stocker|Mux2~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux2~5_combout\ = (\SW[2]~input_o\ & ((\stocker|Mux2~4_combout\ & ((!\stocker|stock_ram[6][1]~q\))) # (!\stocker|Mux2~4_combout\ & (!\stocker|stock_ram[4][1]~q\)))) # (!\SW[2]~input_o\ & (((\stocker|Mux2~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \stocker|stock_ram[4][1]~q\,
	datac => \stocker|stock_ram[6][1]~q\,
	datad => \stocker|Mux2~4_combout\,
	combout => \stocker|Mux2~5_combout\);

-- Location: LCCOMB_X9_Y22_N6
\stocker|Mux2~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux2~6_combout\ = (\SW[0]~input_o\ & ((\SW[3]~input_o\) # ((\stocker|Mux2~3_combout\)))) # (!\SW[0]~input_o\ & (!\SW[3]~input_o\ & ((\stocker|Mux2~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[0]~input_o\,
	datab => \SW[3]~input_o\,
	datac => \stocker|Mux2~3_combout\,
	datad => \stocker|Mux2~5_combout\,
	combout => \stocker|Mux2~6_combout\);

-- Location: LCCOMB_X9_Y22_N8
\stocker|Mux2~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux2~9_combout\ = (\SW[3]~input_o\ & ((\stocker|Mux2~6_combout\ & ((!\stocker|Mux2~8_combout\))) # (!\stocker|Mux2~6_combout\ & (!\stocker|Mux2~1_combout\)))) # (!\SW[3]~input_o\ & (((!\stocker|Mux2~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110001110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|Mux2~1_combout\,
	datab => \SW[3]~input_o\,
	datac => \stocker|Mux2~8_combout\,
	datad => \stocker|Mux2~6_combout\,
	combout => \stocker|Mux2~9_combout\);

-- Location: LCCOMB_X11_Y22_N16
\stocker|Add1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Add1~1_combout\ = \stocker|Mux1~9_combout\ $ (((!\stocker|Mux3~9_combout\ & \stocker|Mux2~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \stocker|Mux3~9_combout\,
	datac => \stocker|Mux1~9_combout\,
	datad => \stocker|Mux2~9_combout\,
	combout => \stocker|Add1~1_combout\);

-- Location: FF_X10_Y22_N3
\stocker|stock_ram[13][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~1_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[13][2]~q\);

-- Location: LCCOMB_X6_Y22_N0
\stocker|stock_ram[12][2]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[12][2]~feeder_combout\ = \stocker|Add1~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \stocker|Add1~1_combout\,
	combout => \stocker|stock_ram[12][2]~feeder_combout\);

-- Location: FF_X6_Y22_N1
\stocker|stock_ram[12][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[12][2]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[12][2]~q\);

-- Location: FF_X12_Y22_N21
\stocker|stock_ram[8][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~1_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[8][2]~q\);

-- Location: LCCOMB_X10_Y22_N28
\stocker|stock_ram[9][2]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[9][2]~feeder_combout\ = \stocker|Add1~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \stocker|Add1~1_combout\,
	combout => \stocker|stock_ram[9][2]~feeder_combout\);

-- Location: FF_X10_Y22_N29
\stocker|stock_ram[9][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[9][2]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[9][2]~q\);

-- Location: LCCOMB_X12_Y22_N20
\stocker|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux1~0_combout\ = (\SW[2]~input_o\ & (\SW[0]~input_o\)) # (!\SW[2]~input_o\ & ((\SW[0]~input_o\ & ((\stocker|stock_ram[9][2]~q\))) # (!\SW[0]~input_o\ & (\stocker|stock_ram[8][2]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \SW[0]~input_o\,
	datac => \stocker|stock_ram[8][2]~q\,
	datad => \stocker|stock_ram[9][2]~q\,
	combout => \stocker|Mux1~0_combout\);

-- Location: LCCOMB_X10_Y22_N4
\stocker|Mux1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux1~1_combout\ = (\SW[2]~input_o\ & ((\stocker|Mux1~0_combout\ & (\stocker|stock_ram[13][2]~q\)) # (!\stocker|Mux1~0_combout\ & ((\stocker|stock_ram[12][2]~q\))))) # (!\SW[2]~input_o\ & (((\stocker|Mux1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \stocker|stock_ram[13][2]~q\,
	datac => \stocker|stock_ram[12][2]~q\,
	datad => \stocker|Mux1~0_combout\,
	combout => \stocker|Mux1~1_combout\);

-- Location: LCCOMB_X11_Y22_N14
\stocker|stock_ram[15][2]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[15][2]~feeder_combout\ = \stocker|Add1~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \stocker|Add1~1_combout\,
	combout => \stocker|stock_ram[15][2]~feeder_combout\);

-- Location: FF_X11_Y22_N15
\stocker|stock_ram[15][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[15][2]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~25_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[15][2]~q\);

-- Location: FF_X12_Y22_N23
\stocker|stock_ram[11][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~1_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[11][2]~q\);

-- Location: FF_X11_Y22_N21
\stocker|stock_ram[10][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~1_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[10][2]~q\);

-- Location: LCCOMB_X6_Y22_N30
\stocker|stock_ram[14][2]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[14][2]~feeder_combout\ = \stocker|Add1~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \stocker|Add1~1_combout\,
	combout => \stocker|stock_ram[14][2]~feeder_combout\);

-- Location: FF_X6_Y22_N31
\stocker|stock_ram[14][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[14][2]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~23_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[14][2]~q\);

-- Location: LCCOMB_X11_Y22_N20
\stocker|Mux1~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux1~7_combout\ = (\SW[2]~input_o\ & ((\SW[0]~input_o\) # ((\stocker|stock_ram[14][2]~q\)))) # (!\SW[2]~input_o\ & (!\SW[0]~input_o\ & (\stocker|stock_ram[10][2]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \SW[0]~input_o\,
	datac => \stocker|stock_ram[10][2]~q\,
	datad => \stocker|stock_ram[14][2]~q\,
	combout => \stocker|Mux1~7_combout\);

-- Location: LCCOMB_X12_Y22_N22
\stocker|Mux1~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux1~8_combout\ = (\SW[0]~input_o\ & ((\stocker|Mux1~7_combout\ & (\stocker|stock_ram[15][2]~q\)) # (!\stocker|Mux1~7_combout\ & ((\stocker|stock_ram[11][2]~q\))))) # (!\SW[0]~input_o\ & (((\stocker|Mux1~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|stock_ram[15][2]~q\,
	datab => \SW[0]~input_o\,
	datac => \stocker|stock_ram[11][2]~q\,
	datad => \stocker|Mux1~7_combout\,
	combout => \stocker|Mux1~8_combout\);

-- Location: LCCOMB_X7_Y22_N30
\stocker|stock_ram[4][2]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[4][2]~feeder_combout\ = \stocker|Add1~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \stocker|Add1~1_combout\,
	combout => \stocker|stock_ram[4][2]~feeder_combout\);

-- Location: FF_X7_Y22_N31
\stocker|stock_ram[4][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[4][2]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[4][2]~q\);

-- Location: FF_X8_Y22_N1
\stocker|stock_ram[5][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~1_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[5][2]~q\);

-- Location: FF_X9_Y20_N29
\stocker|stock_ram[0][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~1_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[0][2]~q\);

-- Location: LCCOMB_X9_Y20_N18
\stocker|stock_ram[1][2]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[1][2]~feeder_combout\ = \stocker|Add1~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \stocker|Add1~1_combout\,
	combout => \stocker|stock_ram[1][2]~feeder_combout\);

-- Location: FF_X9_Y20_N19
\stocker|stock_ram[1][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[1][2]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[1][2]~q\);

-- Location: LCCOMB_X9_Y20_N28
\stocker|Mux1~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux1~4_combout\ = (\SW[2]~input_o\ & (\SW[0]~input_o\)) # (!\SW[2]~input_o\ & ((\SW[0]~input_o\ & ((\stocker|stock_ram[1][2]~q\))) # (!\SW[0]~input_o\ & (\stocker|stock_ram[0][2]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \SW[0]~input_o\,
	datac => \stocker|stock_ram[0][2]~q\,
	datad => \stocker|stock_ram[1][2]~q\,
	combout => \stocker|Mux1~4_combout\);

-- Location: LCCOMB_X8_Y22_N0
\stocker|Mux1~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux1~5_combout\ = (\SW[2]~input_o\ & ((\stocker|Mux1~4_combout\ & ((\stocker|stock_ram[5][2]~q\))) # (!\stocker|Mux1~4_combout\ & (\stocker|stock_ram[4][2]~q\)))) # (!\SW[2]~input_o\ & (((\stocker|Mux1~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \stocker|stock_ram[4][2]~q\,
	datac => \stocker|stock_ram[5][2]~q\,
	datad => \stocker|Mux1~4_combout\,
	combout => \stocker|Mux1~5_combout\);

-- Location: FF_X8_Y20_N21
\stocker|stock_ram[3][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~1_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[3][2]~q\);

-- Location: FF_X8_Y22_N19
\stocker|stock_ram[7][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~1_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[7][2]~q\);

-- Location: FF_X5_Y22_N13
\stocker|stock_ram[2][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~1_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[2][2]~q\);

-- Location: LCCOMB_X7_Y22_N20
\stocker|stock_ram[6][2]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[6][2]~feeder_combout\ = \stocker|Add1~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \stocker|Add1~1_combout\,
	combout => \stocker|stock_ram[6][2]~feeder_combout\);

-- Location: FF_X7_Y22_N21
\stocker|stock_ram[6][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[6][2]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[6][2]~q\);

-- Location: LCCOMB_X5_Y22_N12
\stocker|Mux1~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux1~2_combout\ = (\SW[0]~input_o\ & (\SW[2]~input_o\)) # (!\SW[0]~input_o\ & ((\SW[2]~input_o\ & ((\stocker|stock_ram[6][2]~q\))) # (!\SW[2]~input_o\ & (\stocker|stock_ram[2][2]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[0]~input_o\,
	datab => \SW[2]~input_o\,
	datac => \stocker|stock_ram[2][2]~q\,
	datad => \stocker|stock_ram[6][2]~q\,
	combout => \stocker|Mux1~2_combout\);

-- Location: LCCOMB_X8_Y22_N18
\stocker|Mux1~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux1~3_combout\ = (\SW[0]~input_o\ & ((\stocker|Mux1~2_combout\ & ((\stocker|stock_ram[7][2]~q\))) # (!\stocker|Mux1~2_combout\ & (\stocker|stock_ram[3][2]~q\)))) # (!\SW[0]~input_o\ & (((\stocker|Mux1~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|stock_ram[3][2]~q\,
	datab => \SW[0]~input_o\,
	datac => \stocker|stock_ram[7][2]~q\,
	datad => \stocker|Mux1~2_combout\,
	combout => \stocker|Mux1~3_combout\);

-- Location: LCCOMB_X9_Y22_N16
\stocker|Mux1~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux1~6_combout\ = (\SW[1]~input_o\ & ((\SW[3]~input_o\) # ((\stocker|Mux1~3_combout\)))) # (!\SW[1]~input_o\ & (!\SW[3]~input_o\ & (\stocker|Mux1~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datab => \SW[3]~input_o\,
	datac => \stocker|Mux1~5_combout\,
	datad => \stocker|Mux1~3_combout\,
	combout => \stocker|Mux1~6_combout\);

-- Location: LCCOMB_X9_Y22_N22
\stocker|Mux1~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux1~9_combout\ = (\SW[3]~input_o\ & ((\stocker|Mux1~6_combout\ & ((\stocker|Mux1~8_combout\))) # (!\stocker|Mux1~6_combout\ & (\stocker|Mux1~1_combout\)))) # (!\SW[3]~input_o\ & (((\stocker|Mux1~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|Mux1~1_combout\,
	datab => \SW[3]~input_o\,
	datac => \stocker|Mux1~8_combout\,
	datad => \stocker|Mux1~6_combout\,
	combout => \stocker|Mux1~9_combout\);

-- Location: LCCOMB_X11_Y22_N6
\stocker|Add1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Add1~0_combout\ = \stocker|Mux0~9_combout\ $ (((!\stocker|Mux1~9_combout\ & (!\stocker|Mux3~9_combout\ & \stocker|Mux2~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|Mux1~9_combout\,
	datab => \stocker|Mux3~9_combout\,
	datac => \stocker|Mux0~9_combout\,
	datad => \stocker|Mux2~9_combout\,
	combout => \stocker|Add1~0_combout\);

-- Location: LCCOMB_X11_Y22_N10
\stocker|stock_ram[15][3]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[15][3]~feeder_combout\ = \stocker|Add1~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \stocker|Add1~0_combout\,
	combout => \stocker|stock_ram[15][3]~feeder_combout\);

-- Location: FF_X11_Y22_N11
\stocker|stock_ram[15][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[15][3]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~25_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[15][3]~q\);

-- Location: FF_X10_Y22_N31
\stocker|stock_ram[13][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[13][3]~q\);

-- Location: FF_X6_Y22_N19
\stocker|stock_ram[12][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[12][3]~q\);

-- Location: LCCOMB_X6_Y22_N28
\stocker|stock_ram[14][3]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[14][3]~feeder_combout\ = \stocker|Add1~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \stocker|Add1~0_combout\,
	combout => \stocker|stock_ram[14][3]~feeder_combout\);

-- Location: FF_X6_Y22_N29
\stocker|stock_ram[14][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[14][3]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~23_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[14][3]~q\);

-- Location: LCCOMB_X6_Y22_N18
\stocker|Mux0~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux0~7_combout\ = (\SW[1]~input_o\ & ((\SW[0]~input_o\) # ((\stocker|stock_ram[14][3]~q\)))) # (!\SW[1]~input_o\ & (!\SW[0]~input_o\ & (\stocker|stock_ram[12][3]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datab => \SW[0]~input_o\,
	datac => \stocker|stock_ram[12][3]~q\,
	datad => \stocker|stock_ram[14][3]~q\,
	combout => \stocker|Mux0~7_combout\);

-- Location: LCCOMB_X10_Y22_N30
\stocker|Mux0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux0~8_combout\ = (\SW[0]~input_o\ & ((\stocker|Mux0~7_combout\ & (\stocker|stock_ram[15][3]~q\)) # (!\stocker|Mux0~7_combout\ & ((\stocker|stock_ram[13][3]~q\))))) # (!\SW[0]~input_o\ & (((\stocker|Mux0~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[0]~input_o\,
	datab => \stocker|stock_ram[15][3]~q\,
	datac => \stocker|stock_ram[13][3]~q\,
	datad => \stocker|Mux0~7_combout\,
	combout => \stocker|Mux0~8_combout\);

-- Location: FF_X9_Y22_N25
\stocker|stock_ram[2][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[2][3]~q\);

-- Location: FF_X8_Y20_N11
\stocker|stock_ram[3][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[3][3]~q\);

-- Location: FF_X9_Y20_N25
\stocker|stock_ram[0][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[0][3]~q\);

-- Location: FF_X9_Y20_N11
\stocker|stock_ram[1][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[1][3]~q\);

-- Location: LCCOMB_X9_Y20_N24
\stocker|Mux0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux0~4_combout\ = (\SW[0]~input_o\ & ((\SW[1]~input_o\) # ((\stocker|stock_ram[1][3]~q\)))) # (!\SW[0]~input_o\ & (!\SW[1]~input_o\ & (\stocker|stock_ram[0][3]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[0]~input_o\,
	datab => \SW[1]~input_o\,
	datac => \stocker|stock_ram[0][3]~q\,
	datad => \stocker|stock_ram[1][3]~q\,
	combout => \stocker|Mux0~4_combout\);

-- Location: LCCOMB_X8_Y20_N10
\stocker|Mux0~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux0~5_combout\ = (\SW[1]~input_o\ & ((\stocker|Mux0~4_combout\ & ((\stocker|stock_ram[3][3]~q\))) # (!\stocker|Mux0~4_combout\ & (\stocker|stock_ram[2][3]~q\)))) # (!\SW[1]~input_o\ & (((\stocker|Mux0~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datab => \stocker|stock_ram[2][3]~q\,
	datac => \stocker|stock_ram[3][3]~q\,
	datad => \stocker|Mux0~4_combout\,
	combout => \stocker|Mux0~5_combout\);

-- Location: LCCOMB_X7_Y22_N24
\stocker|stock_ram[6][3]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[6][3]~feeder_combout\ = \stocker|Add1~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \stocker|Add1~0_combout\,
	combout => \stocker|stock_ram[6][3]~feeder_combout\);

-- Location: FF_X7_Y22_N25
\stocker|stock_ram[6][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[6][3]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[6][3]~q\);

-- Location: FF_X8_Y22_N25
\stocker|stock_ram[7][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[7][3]~q\);

-- Location: FF_X7_Y22_N23
\stocker|stock_ram[4][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[4][3]~q\);

-- Location: LCCOMB_X8_Y22_N22
\stocker|stock_ram[5][3]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[5][3]~feeder_combout\ = \stocker|Add1~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \stocker|Add1~0_combout\,
	combout => \stocker|stock_ram[5][3]~feeder_combout\);

-- Location: FF_X8_Y22_N23
\stocker|stock_ram[5][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[5][3]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[5][3]~q\);

-- Location: LCCOMB_X7_Y22_N22
\stocker|Mux0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux0~2_combout\ = (\SW[1]~input_o\ & (\SW[0]~input_o\)) # (!\SW[1]~input_o\ & ((\SW[0]~input_o\ & ((\stocker|stock_ram[5][3]~q\))) # (!\SW[0]~input_o\ & (\stocker|stock_ram[4][3]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datab => \SW[0]~input_o\,
	datac => \stocker|stock_ram[4][3]~q\,
	datad => \stocker|stock_ram[5][3]~q\,
	combout => \stocker|Mux0~2_combout\);

-- Location: LCCOMB_X8_Y22_N24
\stocker|Mux0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux0~3_combout\ = (\SW[1]~input_o\ & ((\stocker|Mux0~2_combout\ & ((\stocker|stock_ram[7][3]~q\))) # (!\stocker|Mux0~2_combout\ & (\stocker|stock_ram[6][3]~q\)))) # (!\SW[1]~input_o\ & (((\stocker|Mux0~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datab => \stocker|stock_ram[6][3]~q\,
	datac => \stocker|stock_ram[7][3]~q\,
	datad => \stocker|Mux0~2_combout\,
	combout => \stocker|Mux0~3_combout\);

-- Location: LCCOMB_X9_Y22_N26
\stocker|Mux0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux0~6_combout\ = (\SW[2]~input_o\ & ((\SW[3]~input_o\) # ((\stocker|Mux0~3_combout\)))) # (!\SW[2]~input_o\ & (!\SW[3]~input_o\ & (\stocker|Mux0~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \SW[3]~input_o\,
	datac => \stocker|Mux0~5_combout\,
	datad => \stocker|Mux0~3_combout\,
	combout => \stocker|Mux0~6_combout\);

-- Location: LCCOMB_X12_Y22_N6
\stocker|stock_ram[11][3]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[11][3]~feeder_combout\ = \stocker|Add1~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \stocker|Add1~0_combout\,
	combout => \stocker|stock_ram[11][3]~feeder_combout\);

-- Location: FF_X12_Y22_N7
\stocker|stock_ram[11][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[11][3]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[11][3]~q\);

-- Location: FF_X11_Y22_N29
\stocker|stock_ram[10][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[10][3]~q\);

-- Location: FF_X12_Y22_N29
\stocker|stock_ram[8][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Add1~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \stocker|Decoder0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[8][3]~q\);

-- Location: LCCOMB_X10_Y22_N0
\stocker|stock_ram[9][3]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_ram[9][3]~feeder_combout\ = \stocker|Add1~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \stocker|Add1~0_combout\,
	combout => \stocker|stock_ram[9][3]~feeder_combout\);

-- Location: FF_X10_Y22_N1
\stocker|stock_ram[9][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_ram[9][3]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|Decoder0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_ram[9][3]~q\);

-- Location: LCCOMB_X12_Y22_N28
\stocker|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux0~0_combout\ = (\SW[1]~input_o\ & (\SW[0]~input_o\)) # (!\SW[1]~input_o\ & ((\SW[0]~input_o\ & ((\stocker|stock_ram[9][3]~q\))) # (!\SW[0]~input_o\ & (\stocker|stock_ram[8][3]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datab => \SW[0]~input_o\,
	datac => \stocker|stock_ram[8][3]~q\,
	datad => \stocker|stock_ram[9][3]~q\,
	combout => \stocker|Mux0~0_combout\);

-- Location: LCCOMB_X11_Y22_N28
\stocker|Mux0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux0~1_combout\ = (\SW[1]~input_o\ & ((\stocker|Mux0~0_combout\ & (\stocker|stock_ram[11][3]~q\)) # (!\stocker|Mux0~0_combout\ & ((\stocker|stock_ram[10][3]~q\))))) # (!\SW[1]~input_o\ & (((\stocker|Mux0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|stock_ram[11][3]~q\,
	datab => \SW[1]~input_o\,
	datac => \stocker|stock_ram[10][3]~q\,
	datad => \stocker|Mux0~0_combout\,
	combout => \stocker|Mux0~1_combout\);

-- Location: LCCOMB_X9_Y22_N0
\stocker|Mux0~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Mux0~9_combout\ = (\SW[3]~input_o\ & ((\stocker|Mux0~6_combout\ & (\stocker|Mux0~8_combout\)) # (!\stocker|Mux0~6_combout\ & ((\stocker|Mux0~1_combout\))))) # (!\SW[3]~input_o\ & (((\stocker|Mux0~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|Mux0~8_combout\,
	datab => \SW[3]~input_o\,
	datac => \stocker|Mux0~6_combout\,
	datad => \stocker|Mux0~1_combout\,
	combout => \stocker|Mux0~9_combout\);

-- Location: LCCOMB_X9_Y22_N20
\stocker|LessThan2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|LessThan2~0_combout\ = (!\stocker|Mux1~9_combout\ & (!\stocker|Mux0~9_combout\ & (\stocker|Mux2~9_combout\ & !\stocker|Mux3~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|Mux1~9_combout\,
	datab => \stocker|Mux0~9_combout\,
	datac => \stocker|Mux2~9_combout\,
	datad => \stocker|Mux3~9_combout\,
	combout => \stocker|LessThan2~0_combout\);

-- Location: LCCOMB_X9_Y22_N28
\stocker|process_0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|process_0~0_combout\ = (\buy_pulse~combout\ & (!\stocker|LessThan2~0_combout\ & ((\coins|saldo_reg\(7)) # (!\stocker|LessThan1~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|LessThan1~12_combout\,
	datab => \buy_pulse~combout\,
	datac => \coins|saldo_reg\(7),
	datad => \stocker|LessThan2~0_combout\,
	combout => \stocker|process_0~0_combout\);

-- Location: LCCOMB_X10_Y21_N2
\stocker|Add4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Add4~0_combout\ = \stocker|timer_30s\(0) $ (VCC)
-- \stocker|Add4~1\ = CARRY(\stocker|timer_30s\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|timer_30s\(0),
	datad => VCC,
	combout => \stocker|Add4~0_combout\,
	cout => \stocker|Add4~1\);

-- Location: LCCOMB_X9_Y21_N8
\stocker|timer_30s[0]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|timer_30s[0]~7_combout\ = (!\stocker|process_0~0_combout\ & (((\stocker|timer_30s[0]~6_combout\ & !\stocker|timer_30s\(0))) # (!\stocker|cambio_timer[0]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|timer_30s[0]~6_combout\,
	datab => \stocker|timer_30s\(0),
	datac => \stocker|cambio_timer[0]~0_combout\,
	datad => \stocker|process_0~0_combout\,
	combout => \stocker|timer_30s[0]~7_combout\);

-- Location: LCCOMB_X9_Y22_N30
\stocker|process_0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|process_0~1_combout\ = (!\stocker|LessThan2~0_combout\ & ((\coins|saldo_reg\(7)) # (!\stocker|LessThan1~12_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|LessThan1~12_combout\,
	datab => \coins|saldo_reg\(7),
	datad => \stocker|LessThan2~0_combout\,
	combout => \stocker|process_0~1_combout\);

-- Location: LCCOMB_X9_Y21_N18
\stocker|timer_30s[0]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|timer_30s[0]~9_combout\ = (!\stocker|timer_30s[0]~6_combout\ & (((key_prev(2)) # (!\stocker|process_0~1_combout\)) # (!key_sync(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|timer_30s[0]~6_combout\,
	datab => key_sync(2),
	datac => \stocker|process_0~1_combout\,
	datad => key_prev(2),
	combout => \stocker|timer_30s[0]~9_combout\);

-- Location: LCCOMB_X9_Y21_N16
\stocker|timer_30s[0]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|timer_30s[0]~8_combout\ = (\stocker|timer_30s[0]~7_combout\ & (((\stocker|timer_30s\(0))))) # (!\stocker|timer_30s[0]~7_combout\ & (\stocker|Add4~0_combout\ & ((\stocker|timer_30s[0]~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|Add4~0_combout\,
	datab => \stocker|timer_30s[0]~7_combout\,
	datac => \stocker|timer_30s\(0),
	datad => \stocker|timer_30s[0]~9_combout\,
	combout => \stocker|timer_30s[0]~8_combout\);

-- Location: FF_X9_Y21_N17
\stocker|timer_30s[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|timer_30s[0]~8_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|timer_30s\(0));

-- Location: LCCOMB_X10_Y21_N4
\stocker|Add4~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Add4~2_combout\ = (\stocker|timer_30s\(1) & (\stocker|Add4~1\ & VCC)) # (!\stocker|timer_30s\(1) & (!\stocker|Add4~1\))
-- \stocker|Add4~3\ = CARRY((!\stocker|timer_30s\(1) & !\stocker|Add4~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \stocker|timer_30s\(1),
	datad => VCC,
	cin => \stocker|Add4~1\,
	combout => \stocker|Add4~2_combout\,
	cout => \stocker|Add4~3\);

-- Location: LCCOMB_X9_Y21_N6
\stocker|timer_30s[1]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|timer_30s[1]~3_combout\ = (\stocker|timer_30s[0]~9_combout\ & (\stocker|Add4~2_combout\)) # (!\stocker|timer_30s[0]~9_combout\ & ((\stocker|process_0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|Add4~2_combout\,
	datab => \stocker|process_0~0_combout\,
	datad => \stocker|timer_30s[0]~9_combout\,
	combout => \stocker|timer_30s[1]~3_combout\);

-- Location: FF_X9_Y21_N7
\stocker|timer_30s[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|timer_30s[1]~3_combout\,
	asdata => \stocker|timer_30s\(1),
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => \stocker|timer_30s[0]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|timer_30s\(1));

-- Location: LCCOMB_X10_Y21_N6
\stocker|Add4~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Add4~4_combout\ = (\stocker|timer_30s\(2) & ((GND) # (!\stocker|Add4~3\))) # (!\stocker|timer_30s\(2) & (\stocker|Add4~3\ $ (GND)))
-- \stocker|Add4~5\ = CARRY((\stocker|timer_30s\(2)) # (!\stocker|Add4~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|timer_30s\(2),
	datad => VCC,
	cin => \stocker|Add4~3\,
	combout => \stocker|Add4~4_combout\,
	cout => \stocker|Add4~5\);

-- Location: LCCOMB_X9_Y21_N0
\stocker|timer_30s[2]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|timer_30s[2]~2_combout\ = (\stocker|timer_30s[0]~9_combout\ & (\stocker|Add4~4_combout\)) # (!\stocker|timer_30s[0]~9_combout\ & ((\stocker|process_0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|Add4~4_combout\,
	datab => \stocker|process_0~0_combout\,
	datad => \stocker|timer_30s[0]~9_combout\,
	combout => \stocker|timer_30s[2]~2_combout\);

-- Location: FF_X9_Y21_N1
\stocker|timer_30s[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|timer_30s[2]~2_combout\,
	asdata => \stocker|timer_30s\(2),
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => \stocker|timer_30s[0]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|timer_30s\(2));

-- Location: LCCOMB_X10_Y21_N8
\stocker|Add4~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Add4~6_combout\ = (\stocker|timer_30s\(3) & (\stocker|Add4~5\ & VCC)) # (!\stocker|timer_30s\(3) & (!\stocker|Add4~5\))
-- \stocker|Add4~7\ = CARRY((!\stocker|timer_30s\(3) & !\stocker|Add4~5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|timer_30s\(3),
	datad => VCC,
	cin => \stocker|Add4~5\,
	combout => \stocker|Add4~6_combout\,
	cout => \stocker|Add4~7\);

-- Location: LCCOMB_X9_Y21_N14
\stocker|timer_30s[3]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|timer_30s[3]~1_combout\ = (\stocker|timer_30s[0]~9_combout\ & (\stocker|Add4~6_combout\)) # (!\stocker|timer_30s[0]~9_combout\ & ((\stocker|process_0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|Add4~6_combout\,
	datab => \stocker|process_0~0_combout\,
	datad => \stocker|timer_30s[0]~9_combout\,
	combout => \stocker|timer_30s[3]~1_combout\);

-- Location: FF_X9_Y21_N15
\stocker|timer_30s[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|timer_30s[3]~1_combout\,
	asdata => \stocker|timer_30s\(3),
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => \stocker|timer_30s[0]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|timer_30s\(3));

-- Location: LCCOMB_X10_Y21_N10
\stocker|Add4~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Add4~8_combout\ = \stocker|Add4~7\ $ (\stocker|timer_30s\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \stocker|timer_30s\(4),
	cin => \stocker|Add4~7\,
	combout => \stocker|Add4~8_combout\);

-- Location: LCCOMB_X9_Y21_N24
\stocker|timer_30s[4]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|timer_30s[4]~0_combout\ = (\stocker|timer_30s[0]~9_combout\ & (\stocker|Add4~8_combout\)) # (!\stocker|timer_30s[0]~9_combout\ & ((\stocker|process_0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|Add4~8_combout\,
	datab => \stocker|process_0~0_combout\,
	datad => \stocker|timer_30s[0]~9_combout\,
	combout => \stocker|timer_30s[4]~0_combout\);

-- Location: FF_X9_Y21_N25
\stocker|timer_30s[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|timer_30s[4]~0_combout\,
	asdata => \stocker|timer_30s\(4),
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => \stocker|timer_30s[0]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|timer_30s\(4));

-- Location: LCCOMB_X9_Y21_N22
\stocker|timer_30s[0]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|timer_30s[0]~6_combout\ = (!\stocker|timer_30s\(1) & (!\stocker|timer_30s\(4) & (!\stocker|timer_30s\(3) & !\stocker|timer_30s\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|timer_30s\(1),
	datab => \stocker|timer_30s\(4),
	datac => \stocker|timer_30s\(3),
	datad => \stocker|timer_30s\(2),
	combout => \stocker|timer_30s[0]~6_combout\);

-- Location: LCCOMB_X9_Y21_N2
\stocker|Selector12~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Selector12~0_combout\ = (\stocker|state.WAITING~q\ & (((!\stocker|timer_30s\(0)) # (!\stocker|timer_30s[0]~6_combout\)) # (!\clkdiv|tick_reg~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|state.WAITING~q\,
	datab => \clkdiv|tick_reg~q\,
	datac => \stocker|timer_30s[0]~6_combout\,
	datad => \stocker|timer_30s\(0),
	combout => \stocker|Selector12~0_combout\);

-- Location: LCCOMB_X9_Y21_N12
\stocker|Selector12~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Selector12~1_combout\ = (\stocker|Selector12~0_combout\) # ((\stocker|process_0~0_combout\ & !\stocker|state.WAITING~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \stocker|process_0~0_combout\,
	datac => \stocker|state.WAITING~q\,
	datad => \stocker|Selector12~0_combout\,
	combout => \stocker|Selector12~1_combout\);

-- Location: FF_X9_Y21_N13
\stocker|state.WAITING\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|Selector12~1_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|state.WAITING~q\);

-- Location: LCCOMB_X9_Y21_N26
\stocker|cambio_timer[0]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|cambio_timer[0]~0_combout\ = (\clkdiv|tick_reg~q\ & \stocker|state.WAITING~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \clkdiv|tick_reg~q\,
	datad => \stocker|state.WAITING~q\,
	combout => \stocker|cambio_timer[0]~0_combout\);

-- Location: LCCOMB_X9_Y21_N28
\stocker|cambio_timer[1]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|cambio_timer[1]~1_combout\ = (\stocker|process_0~0_combout\) # ((\stocker|cambio_timer\(1) & ((\stocker|cambio_timer\(0)) # (!\stocker|cambio_timer[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|cambio_timer[0]~0_combout\,
	datab => \stocker|process_0~0_combout\,
	datac => \stocker|cambio_timer\(1),
	datad => \stocker|cambio_timer\(0),
	combout => \stocker|cambio_timer[1]~1_combout\);

-- Location: FF_X9_Y21_N29
\stocker|cambio_timer[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|cambio_timer[1]~1_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|cambio_timer\(1));

-- Location: LCCOMB_X9_Y21_N10
\stocker|cambio_timer[0]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|cambio_timer[0]~2_combout\ = (!\stocker|process_0~0_combout\ & ((\stocker|cambio_timer[0]~0_combout\ & (!\stocker|cambio_timer\(0) & \stocker|cambio_timer\(1))) # (!\stocker|cambio_timer[0]~0_combout\ & (\stocker|cambio_timer\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|cambio_timer[0]~0_combout\,
	datab => \stocker|process_0~0_combout\,
	datac => \stocker|cambio_timer\(0),
	datad => \stocker|cambio_timer\(1),
	combout => \stocker|cambio_timer[0]~2_combout\);

-- Location: FF_X9_Y21_N11
\stocker|cambio_timer[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|cambio_timer[0]~2_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|cambio_timer\(0));

-- Location: LCCOMB_X9_Y21_N4
\stocker|Selector0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Selector0~0_combout\ = ((\stocker|cambio_timer\(1)) # ((!\stocker|state.WAITING~q\) # (!\clkdiv|tick_reg~q\))) # (!\stocker|cambio_timer\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|cambio_timer\(0),
	datab => \stocker|cambio_timer\(1),
	datac => \clkdiv|tick_reg~q\,
	datad => \stocker|state.WAITING~q\,
	combout => \stocker|Selector0~0_combout\);

-- Location: LCCOMB_X8_Y21_N18
\stocker|Selector0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Selector0~1_combout\ = (\stocker|process_0~0_combout\) # ((\stocker|Selector0~0_combout\ & \stocker|show_cambio_reg~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|Selector0~0_combout\,
	datac => \stocker|show_cambio_reg~q\,
	datad => \stocker|process_0~0_combout\,
	combout => \stocker|Selector0~1_combout\);

-- Location: FF_X8_Y21_N19
\stocker|show_cambio_reg\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|Selector0~1_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|show_cambio_reg~q\);

-- Location: FF_X8_Y21_N5
\coins|clear_prev\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|show_cambio_reg~q\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \coins|clear_prev~q\);

-- Location: LCCOMB_X8_Y21_N4
\coins|process_0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|process_0~6_combout\ = (!\coins|clear_prev~q\ & \stocker|show_cambio_reg~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \coins|clear_prev~q\,
	datad => \stocker|show_cambio_reg~q\,
	combout => \coins|process_0~6_combout\);

-- Location: LCCOMB_X7_Y23_N24
\coins|Add1~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|Add1~6_combout\ = (\coins|saldo_reg\(4) & (!\coins|Add1~5\)) # (!\coins|saldo_reg\(4) & ((\coins|Add1~5\) # (GND)))
-- \coins|Add1~7\ = CARRY((!\coins|Add1~5\) # (!\coins|saldo_reg\(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \coins|saldo_reg\(4),
	datad => VCC,
	cin => \coins|Add1~5\,
	combout => \coins|Add1~6_combout\,
	cout => \coins|Add1~7\);

-- Location: LCCOMB_X8_Y23_N6
\coins|saldo_reg~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|saldo_reg~7_combout\ = (!\coins|process_0~6_combout\ & ((\coins|process_0~5_combout\ & ((\coins|Add0~8_combout\))) # (!\coins|process_0~5_combout\ & (\coins|Add1~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \coins|process_0~6_combout\,
	datab => \coins|Add1~6_combout\,
	datac => \coins|process_0~5_combout\,
	datad => \coins|Add0~8_combout\,
	combout => \coins|saldo_reg~7_combout\);

-- Location: FF_X8_Y23_N7
\coins|saldo_reg[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \coins|saldo_reg~7_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \coins|ALT_INV_saldo_reg[2]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \coins|saldo_reg\(4));

-- Location: LCCOMB_X8_Y23_N30
\coins|saldo_reg~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \coins|saldo_reg~5_combout\ = (!\coins|process_0~6_combout\ & ((\coins|process_0~5_combout\ & ((\coins|Add0~10_combout\))) # (!\coins|process_0~5_combout\ & (\coins|Add1~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \coins|Add1~8_combout\,
	datab => \coins|process_0~5_combout\,
	datac => \coins|process_0~6_combout\,
	datad => \coins|Add0~10_combout\,
	combout => \coins|saldo_reg~5_combout\);

-- Location: FF_X8_Y23_N31
\coins|saldo_reg[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \coins|saldo_reg~5_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \coins|ALT_INV_saldo_reg[2]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \coins|saldo_reg\(5));

-- Location: LCCOMB_X9_Y23_N4
\stocker|cambio_reg[0]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|cambio_reg[0]~8_combout\ = (\SW[0]~input_o\ & ((\coins|saldo_reg\(0)) # (GND))) # (!\SW[0]~input_o\ & (\coins|saldo_reg\(0) $ (VCC)))
-- \stocker|cambio_reg[0]~9\ = CARRY((\SW[0]~input_o\) # (\coins|saldo_reg\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[0]~input_o\,
	datab => \coins|saldo_reg\(0),
	datad => VCC,
	combout => \stocker|cambio_reg[0]~8_combout\,
	cout => \stocker|cambio_reg[0]~9\);

-- Location: LCCOMB_X9_Y23_N6
\stocker|cambio_reg[1]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|cambio_reg[1]~10_combout\ = (\coins|saldo_reg\(1) & ((\selector|Mux5~0_combout\ & (!\stocker|cambio_reg[0]~9\)) # (!\selector|Mux5~0_combout\ & (\stocker|cambio_reg[0]~9\ & VCC)))) # (!\coins|saldo_reg\(1) & ((\selector|Mux5~0_combout\ & 
-- ((\stocker|cambio_reg[0]~9\) # (GND))) # (!\selector|Mux5~0_combout\ & (!\stocker|cambio_reg[0]~9\))))
-- \stocker|cambio_reg[1]~11\ = CARRY((\coins|saldo_reg\(1) & (\selector|Mux5~0_combout\ & !\stocker|cambio_reg[0]~9\)) # (!\coins|saldo_reg\(1) & ((\selector|Mux5~0_combout\) # (!\stocker|cambio_reg[0]~9\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \coins|saldo_reg\(1),
	datab => \selector|Mux5~0_combout\,
	datad => VCC,
	cin => \stocker|cambio_reg[0]~9\,
	combout => \stocker|cambio_reg[1]~10_combout\,
	cout => \stocker|cambio_reg[1]~11\);

-- Location: LCCOMB_X9_Y23_N8
\stocker|cambio_reg[2]~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|cambio_reg[2]~12_combout\ = ((\coins|saldo_reg\(2) $ (\selector|Mux4~0_combout\ $ (!\stocker|cambio_reg[1]~11\)))) # (GND)
-- \stocker|cambio_reg[2]~13\ = CARRY((\coins|saldo_reg\(2) & ((\selector|Mux4~0_combout\) # (!\stocker|cambio_reg[1]~11\))) # (!\coins|saldo_reg\(2) & (\selector|Mux4~0_combout\ & !\stocker|cambio_reg[1]~11\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \coins|saldo_reg\(2),
	datab => \selector|Mux4~0_combout\,
	datad => VCC,
	cin => \stocker|cambio_reg[1]~11\,
	combout => \stocker|cambio_reg[2]~12_combout\,
	cout => \stocker|cambio_reg[2]~13\);

-- Location: LCCOMB_X9_Y23_N10
\stocker|cambio_reg[3]~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|cambio_reg[3]~14_combout\ = (\selector|Mux3~0_combout\ & ((\coins|saldo_reg\(3) & (!\stocker|cambio_reg[2]~13\)) # (!\coins|saldo_reg\(3) & ((\stocker|cambio_reg[2]~13\) # (GND))))) # (!\selector|Mux3~0_combout\ & ((\coins|saldo_reg\(3) & 
-- (\stocker|cambio_reg[2]~13\ & VCC)) # (!\coins|saldo_reg\(3) & (!\stocker|cambio_reg[2]~13\))))
-- \stocker|cambio_reg[3]~15\ = CARRY((\selector|Mux3~0_combout\ & ((!\stocker|cambio_reg[2]~13\) # (!\coins|saldo_reg\(3)))) # (!\selector|Mux3~0_combout\ & (!\coins|saldo_reg\(3) & !\stocker|cambio_reg[2]~13\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \selector|Mux3~0_combout\,
	datab => \coins|saldo_reg\(3),
	datad => VCC,
	cin => \stocker|cambio_reg[2]~13\,
	combout => \stocker|cambio_reg[3]~14_combout\,
	cout => \stocker|cambio_reg[3]~15\);

-- Location: LCCOMB_X9_Y23_N12
\stocker|cambio_reg[4]~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|cambio_reg[4]~16_combout\ = ((\selector|Mux2~0_combout\ $ (\coins|saldo_reg\(4) $ (\stocker|cambio_reg[3]~15\)))) # (GND)
-- \stocker|cambio_reg[4]~17\ = CARRY((\selector|Mux2~0_combout\ & (\coins|saldo_reg\(4) & !\stocker|cambio_reg[3]~15\)) # (!\selector|Mux2~0_combout\ & ((\coins|saldo_reg\(4)) # (!\stocker|cambio_reg[3]~15\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \selector|Mux2~0_combout\,
	datab => \coins|saldo_reg\(4),
	datad => VCC,
	cin => \stocker|cambio_reg[3]~15\,
	combout => \stocker|cambio_reg[4]~16_combout\,
	cout => \stocker|cambio_reg[4]~17\);

-- Location: LCCOMB_X9_Y23_N14
\stocker|cambio_reg[5]~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|cambio_reg[5]~18_combout\ = (\coins|saldo_reg\(5) & ((\selector|Mux1~0_combout\ & (!\stocker|cambio_reg[4]~17\)) # (!\selector|Mux1~0_combout\ & (\stocker|cambio_reg[4]~17\ & VCC)))) # (!\coins|saldo_reg\(5) & ((\selector|Mux1~0_combout\ & 
-- ((\stocker|cambio_reg[4]~17\) # (GND))) # (!\selector|Mux1~0_combout\ & (!\stocker|cambio_reg[4]~17\))))
-- \stocker|cambio_reg[5]~19\ = CARRY((\coins|saldo_reg\(5) & (\selector|Mux1~0_combout\ & !\stocker|cambio_reg[4]~17\)) # (!\coins|saldo_reg\(5) & ((\selector|Mux1~0_combout\) # (!\stocker|cambio_reg[4]~17\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \coins|saldo_reg\(5),
	datab => \selector|Mux1~0_combout\,
	datad => VCC,
	cin => \stocker|cambio_reg[4]~17\,
	combout => \stocker|cambio_reg[5]~18_combout\,
	cout => \stocker|cambio_reg[5]~19\);

-- Location: FF_X9_Y23_N15
\stocker|cambio_reg[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|cambio_reg[5]~18_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|process_0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|cambio_reg\(5));

-- Location: LCCOMB_X9_Y23_N16
\stocker|cambio_reg[6]~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|cambio_reg[6]~20_combout\ = ((\selector|Mux0~0_combout\ $ (\coins|saldo_reg\(6) $ (\stocker|cambio_reg[5]~19\)))) # (GND)
-- \stocker|cambio_reg[6]~21\ = CARRY((\selector|Mux0~0_combout\ & (\coins|saldo_reg\(6) & !\stocker|cambio_reg[5]~19\)) # (!\selector|Mux0~0_combout\ & ((\coins|saldo_reg\(6)) # (!\stocker|cambio_reg[5]~19\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \selector|Mux0~0_combout\,
	datab => \coins|saldo_reg\(6),
	datad => VCC,
	cin => \stocker|cambio_reg[5]~19\,
	combout => \stocker|cambio_reg[6]~20_combout\,
	cout => \stocker|cambio_reg[6]~21\);

-- Location: LCCOMB_X9_Y23_N18
\stocker|cambio_reg[7]~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|cambio_reg[7]~22_combout\ = \stocker|cambio_reg[6]~21\ $ (!\coins|saldo_reg\(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \coins|saldo_reg\(7),
	cin => \stocker|cambio_reg[6]~21\,
	combout => \stocker|cambio_reg[7]~22_combout\);

-- Location: FF_X9_Y23_N19
\stocker|cambio_reg[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|cambio_reg[7]~22_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|process_0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|cambio_reg\(7));

-- Location: FF_X9_Y23_N17
\stocker|cambio_reg[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|cambio_reg[6]~20_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|process_0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|cambio_reg\(6));

-- Location: IOIBUF_X0_Y26_N1
\SW[8]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(8),
	o => \SW[8]~input_o\);

-- Location: LCCOMB_X4_Y23_N28
\saldo_sel|mostrar_cambio~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|mostrar_cambio~0_combout\ = (!\SW[8]~input_o\ & \stocker|show_cambio_reg~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \SW[8]~input_o\,
	datad => \stocker|show_cambio_reg~q\,
	combout => \saldo_sel|mostrar_cambio~0_combout\);

-- Location: FF_X4_Y23_N29
\saldo_sel|mostrar_cambio\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \saldo_sel|mostrar_cambio~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \saldo_sel|mostrar_cambio~q\);

-- Location: LCCOMB_X10_Y23_N16
\saldo_sel|LessThan1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|LessThan1~0_combout\ = (\saldo_sel|mostrar_cambio~q\ & ((\stocker|cambio_reg\(7)) # ((\stocker|cambio_reg\(5) & \stocker|cambio_reg\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|cambio_reg\(5),
	datab => \stocker|cambio_reg\(7),
	datac => \stocker|cambio_reg\(6),
	datad => \saldo_sel|mostrar_cambio~q\,
	combout => \saldo_sel|LessThan1~0_combout\);

-- Location: LCCOMB_X10_Y23_N18
\saldo_sel|LessThan1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|LessThan1~1_combout\ = (!\saldo_sel|mostrar_cambio~q\ & ((\coins|saldo_reg\(7)) # ((\coins|saldo_reg\(5) & \coins|saldo_reg\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \coins|saldo_reg\(5),
	datab => \coins|saldo_reg\(7),
	datac => \coins|saldo_reg\(6),
	datad => \saldo_sel|mostrar_cambio~q\,
	combout => \saldo_sel|LessThan1~1_combout\);

-- Location: FF_X9_Y23_N11
\stocker|cambio_reg[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|cambio_reg[3]~14_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|process_0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|cambio_reg\(3));

-- Location: LCCOMB_X9_Y23_N30
\saldo_sel|v[3]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|v[3]~7_combout\ = (\saldo_sel|mostrar_cambio~q\ & ((\stocker|cambio_reg\(3)))) # (!\saldo_sel|mostrar_cambio~q\ & (\coins|saldo_reg\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \coins|saldo_reg\(3),
	datac => \saldo_sel|mostrar_cambio~q\,
	datad => \stocker|cambio_reg\(3),
	combout => \saldo_sel|v[3]~7_combout\);

-- Location: LCCOMB_X10_Y23_N20
\saldo_sel|v[6]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|v[6]~1_combout\ = (\saldo_sel|mostrar_cambio~q\ & ((\stocker|cambio_reg\(6)) # (\stocker|cambio_reg\(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|cambio_reg\(6),
	datab => \saldo_sel|mostrar_cambio~q\,
	datad => \stocker|cambio_reg\(7),
	combout => \saldo_sel|v[6]~1_combout\);

-- Location: LCCOMB_X10_Y23_N22
\saldo_sel|v[6]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|v[6]~2_combout\ = (\saldo_sel|v[6]~1_combout\) # ((!\saldo_sel|mostrar_cambio~q\ & ((\coins|saldo_reg\(7)) # (\coins|saldo_reg\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|v[6]~1_combout\,
	datab => \coins|saldo_reg\(7),
	datac => \coins|saldo_reg\(6),
	datad => \saldo_sel|mostrar_cambio~q\,
	combout => \saldo_sel|v[6]~2_combout\);

-- Location: LCCOMB_X10_Y23_N24
\saldo_sel|v[5]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|v[5]~3_combout\ = (\saldo_sel|mostrar_cambio~q\ & ((\stocker|cambio_reg\(5)))) # (!\saldo_sel|mostrar_cambio~q\ & (\coins|saldo_reg\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \coins|saldo_reg\(5),
	datab => \saldo_sel|mostrar_cambio~q\,
	datad => \stocker|cambio_reg\(5),
	combout => \saldo_sel|v[5]~3_combout\);

-- Location: LCCOMB_X10_Y23_N14
\saldo_sel|v[5]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|v[5]~4_combout\ = (!\saldo_sel|LessThan1~1_combout\ & (!\saldo_sel|LessThan1~0_combout\ & \saldo_sel|v[5]~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|LessThan1~1_combout\,
	datab => \saldo_sel|LessThan1~0_combout\,
	datad => \saldo_sel|v[5]~3_combout\,
	combout => \saldo_sel|v[5]~4_combout\);

-- Location: FF_X9_Y23_N13
\stocker|cambio_reg[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|cambio_reg[4]~16_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|process_0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|cambio_reg\(4));

-- Location: LCCOMB_X10_Y23_N8
\saldo_sel|v[4]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|v[4]~5_combout\ = (\saldo_sel|mostrar_cambio~q\ & (\stocker|cambio_reg\(4))) # (!\saldo_sel|mostrar_cambio~q\ & ((\coins|saldo_reg\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|cambio_reg\(4),
	datab => \coins|saldo_reg\(4),
	datad => \saldo_sel|mostrar_cambio~q\,
	combout => \saldo_sel|v[4]~5_combout\);

-- Location: LCCOMB_X10_Y23_N6
\saldo_sel|v[4]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|v[4]~6_combout\ = (\saldo_sel|LessThan1~1_combout\) # ((\saldo_sel|v[4]~5_combout\) # (\saldo_sel|LessThan1~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|LessThan1~1_combout\,
	datac => \saldo_sel|v[4]~5_combout\,
	datad => \saldo_sel|LessThan1~0_combout\,
	combout => \saldo_sel|v[4]~6_combout\);

-- Location: LCCOMB_X10_Y24_N16
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ = \saldo_sel|v[4]~6_combout\ $ (VCC)
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ = CARRY(\saldo_sel|v[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \saldo_sel|v[4]~6_combout\,
	datad => VCC,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	cout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\);

-- Location: LCCOMB_X10_Y24_N18
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ = (\saldo_sel|v[5]~4_combout\ & (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ & VCC)) # (!\saldo_sel|v[5]~4_combout\ & 
-- (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\))
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ = CARRY((!\saldo_sel|v[5]~4_combout\ & !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|v[5]~4_combout\,
	datad => VCC,
	cin => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	cout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\);

-- Location: LCCOMB_X10_Y24_N20
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ = (\saldo_sel|v[6]~2_combout\ & (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ $ (GND))) # (!\saldo_sel|v[6]~2_combout\ & 
-- (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & VCC))
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ = CARRY((\saldo_sel|v[6]~2_combout\ & !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \saldo_sel|v[6]~2_combout\,
	datad => VCC,
	cin => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	cout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\);

-- Location: LCCOMB_X10_Y24_N22
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\ = !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\ = CARRY(!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => VCC,
	cin => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\,
	cout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\);

-- Location: LCCOMB_X10_Y24_N24
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ = \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\);

-- Location: LCCOMB_X9_Y24_N6
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[32]~63\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[32]~63_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\saldo_sel|LessThan1~0_combout\) # ((\saldo_sel|LessThan1~1_combout\) # 
-- (\saldo_sel|v[3]~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|LessThan1~0_combout\,
	datab => \saldo_sel|LessThan1~1_combout\,
	datac => \saldo_sel|v[3]~7_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[32]~63_combout\);

-- Location: LCCOMB_X11_Y24_N24
\saldo_sel|LessThan1~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|LessThan1~2_combout\ = (\saldo_sel|LessThan1~1_combout\) # (\saldo_sel|LessThan1~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|LessThan1~1_combout\,
	datad => \saldo_sel|LessThan1~0_combout\,
	combout => \saldo_sel|LessThan1~2_combout\);

-- Location: LCCOMB_X9_Y24_N0
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[0]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ = (\saldo_sel|v[3]~7_combout\) # (\saldo_sel|LessThan1~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|v[3]~7_combout\,
	datad => \saldo_sel|LessThan1~2_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\);

-- Location: LCCOMB_X9_Y24_N4
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[32]~43\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[32]~43_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ & !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[32]~43_combout\);

-- Location: LCCOMB_X9_Y24_N18
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ = (((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[32]~63_combout\) # (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[32]~43_combout\)))
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ = CARRY((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[32]~63_combout\) # (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[32]~43_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[32]~63_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[32]~43_combout\,
	datad => VCC,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	cout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\);

-- Location: LCCOMB_X9_Y24_N8
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[36]~38\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[36]~38_combout\ = (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[36]~38_combout\);

-- Location: LCCOMB_X9_Y24_N30
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[35]~40\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[35]~40_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ & !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[35]~40_combout\);

-- Location: LCCOMB_X10_Y24_N28
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[35]~39\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[35]~39_combout\ = (\saldo_sel|v[6]~2_combout\ & \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|v[6]~2_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[35]~39_combout\);

-- Location: LCCOMB_X9_Y24_N12
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[34]~41\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[34]~41_combout\ = (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[34]~41_combout\);

-- Location: LCCOMB_X9_Y24_N14
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[34]~61\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[34]~61_combout\ = (!\saldo_sel|LessThan1~0_combout\ & (\saldo_sel|v[5]~3_combout\ & (!\saldo_sel|LessThan1~1_combout\ & 
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|LessThan1~0_combout\,
	datab => \saldo_sel|v[5]~3_combout\,
	datac => \saldo_sel|LessThan1~1_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[34]~61_combout\);

-- Location: LCCOMB_X9_Y24_N10
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[33]~42\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[33]~42_combout\ = (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[33]~42_combout\);

-- Location: LCCOMB_X9_Y24_N16
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[33]~62\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[33]~62_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\saldo_sel|LessThan1~0_combout\) # ((\saldo_sel|LessThan1~1_combout\) # 
-- (\saldo_sel|v[4]~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|LessThan1~0_combout\,
	datab => \saldo_sel|LessThan1~1_combout\,
	datac => \saldo_sel|v[4]~5_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[33]~62_combout\);

-- Location: LCCOMB_X9_Y24_N20
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[33]~42_combout\) # 
-- (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[33]~62_combout\)))) # (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[33]~42_combout\ & 
-- (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[33]~62_combout\)))
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ = CARRY((!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[33]~42_combout\ & (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[33]~62_combout\ & 
-- !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[33]~42_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[33]~62_combout\,
	datad => VCC,
	cin => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	cout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\);

-- Location: LCCOMB_X9_Y24_N22
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & (((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[34]~41_combout\) # 
-- (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[34]~61_combout\)))) # (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[34]~41_combout\) # 
-- (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[34]~61_combout\)))))
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ = CARRY((!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[34]~41_combout\) # 
-- (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[34]~61_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[34]~41_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[34]~61_combout\,
	datad => VCC,
	cin => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	cout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\);

-- Location: LCCOMB_X9_Y24_N24
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ & (((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[35]~40_combout\) # 
-- (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[35]~39_combout\)))) # (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ & (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[35]~40_combout\ & 
-- (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[35]~39_combout\)))
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ = CARRY((!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[35]~40_combout\ & (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[35]~39_combout\ & 
-- !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[35]~40_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[35]~39_combout\,
	datad => VCC,
	cin => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6_combout\,
	cout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\);

-- Location: LCCOMB_X9_Y24_N26
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[36]~38_combout\ & ((GND) # (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\))) # 
-- (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[36]~38_combout\ & (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ $ (GND)))
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9\ = CARRY((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[36]~38_combout\) # (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[36]~38_combout\,
	datad => VCC,
	cin => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	cout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9\);

-- Location: LCCOMB_X9_Y24_N28
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ = !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\);

-- Location: LCCOMB_X10_Y24_N0
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[41]~67\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[41]~67_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[32]~63_combout\) # 
-- ((\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ & !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[32]~63_combout\,
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[41]~67_combout\);

-- Location: LCCOMB_X10_Y24_N14
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[45]~64\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[45]~64_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\ & 
-- !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[45]~64_combout\);

-- Location: LCCOMB_X14_Y24_N18
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[45]~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[45]~44_combout\ = (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[45]~44_combout\);

-- Location: LCCOMB_X14_Y24_N20
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[44]~45\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[44]~45_combout\ = (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[44]~45_combout\);

-- Location: LCCOMB_X10_Y24_N30
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[44]~76\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[44]~76_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & ((\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- (\saldo_sel|v[6]~2_combout\)) # (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \saldo_sel|v[6]~2_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[44]~76_combout\);

-- Location: LCCOMB_X14_Y24_N22
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[43]~46\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[43]~46_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ & !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[43]~46_combout\);

-- Location: LCCOMB_X10_Y24_N26
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[43]~65\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[43]~65_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[34]~61_combout\) # 
-- ((!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[34]~61_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[43]~65_combout\);

-- Location: LCCOMB_X12_Y24_N6
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[42]~47\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[42]~47_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ & !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[42]~47_combout\);

-- Location: LCCOMB_X10_Y24_N2
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[42]~66\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[42]~66_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[33]~62_combout\) # 
-- ((!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[33]~62_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[42]~66_combout\);

-- Location: LCCOMB_X14_Y24_N28
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[41]~48\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[41]~48_combout\ = (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[41]~48_combout\);

-- Location: FF_X9_Y23_N9
\stocker|cambio_reg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|cambio_reg[2]~12_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|process_0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|cambio_reg\(2));

-- Location: LCCOMB_X9_Y23_N0
\saldo_sel|v[2]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|v[2]~8_combout\ = (\saldo_sel|mostrar_cambio~q\ & (\stocker|cambio_reg\(2))) # (!\saldo_sel|mostrar_cambio~q\ & ((\coins|saldo_reg\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|mostrar_cambio~q\,
	datac => \stocker|cambio_reg\(2),
	datad => \coins|saldo_reg\(2),
	combout => \saldo_sel|v[2]~8_combout\);

-- Location: LCCOMB_X11_Y24_N26
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[40]~68\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[40]~68_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & ((\saldo_sel|LessThan1~1_combout\) # ((\saldo_sel|v[2]~8_combout\) # 
-- (\saldo_sel|LessThan1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datab => \saldo_sel|LessThan1~1_combout\,
	datac => \saldo_sel|v[2]~8_combout\,
	datad => \saldo_sel|LessThan1~0_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[40]~68_combout\);

-- Location: LCCOMB_X11_Y24_N28
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[0]~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[0]~12_combout\ = (\saldo_sel|v[2]~8_combout\) # (\saldo_sel|LessThan1~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|v[2]~8_combout\,
	datad => \saldo_sel|LessThan1~2_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[0]~12_combout\);

-- Location: LCCOMB_X11_Y24_N22
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[40]~49\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[40]~49_combout\ = (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[0]~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[0]~12_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[40]~49_combout\);

-- Location: LCCOMB_X14_Y24_N0
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ = (((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[40]~68_combout\) # (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[40]~49_combout\)))
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ = CARRY((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[40]~68_combout\) # (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[40]~49_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[40]~68_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[40]~49_combout\,
	datad => VCC,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\,
	cout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\);

-- Location: LCCOMB_X14_Y24_N2
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ & (((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[41]~67_combout\) # 
-- (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[41]~48_combout\)))) # (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ & (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[41]~67_combout\ & 
-- (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[41]~48_combout\)))
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ = CARRY((!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[41]~67_combout\ & (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[41]~48_combout\ & 
-- !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[41]~67_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[41]~48_combout\,
	datad => VCC,
	cin => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\,
	cout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\);

-- Location: LCCOMB_X14_Y24_N4
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & (((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[42]~47_combout\) # 
-- (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[42]~66_combout\)))) # (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & ((((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[42]~47_combout\) # 
-- (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[42]~66_combout\)))))
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ = CARRY((!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[42]~47_combout\) # 
-- (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[42]~66_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[42]~47_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[42]~66_combout\,
	datad => VCC,
	cin => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\,
	cout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\);

-- Location: LCCOMB_X14_Y24_N6
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~6_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ & (((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[43]~46_combout\) # 
-- (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[43]~65_combout\)))) # (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ & (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[43]~46_combout\ & 
-- (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[43]~65_combout\)))
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~7\ = CARRY((!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[43]~46_combout\ & (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[43]~65_combout\ & 
-- !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[43]~46_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[43]~65_combout\,
	datad => VCC,
	cin => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~6_combout\,
	cout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~7\);

-- Location: LCCOMB_X14_Y24_N8
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~7\ & ((((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[44]~45_combout\) # 
-- (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[44]~76_combout\))))) # (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~7\ & ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[44]~45_combout\) # 
-- ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[44]~76_combout\) # (GND))))
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~9\ = CARRY((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[44]~45_combout\) # ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[44]~76_combout\) # 
-- (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~7\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111011101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[44]~45_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[44]~76_combout\,
	datad => VCC,
	cin => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~7\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	cout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~9\);

-- Location: LCCOMB_X14_Y24_N10
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~10_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~9\ & (((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[45]~64_combout\) # 
-- (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[45]~44_combout\)))) # (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~9\ & (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[45]~64_combout\ & 
-- (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[45]~44_combout\)))
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~11\ = CARRY((!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[45]~64_combout\ & (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[45]~44_combout\ & 
-- !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~9\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[45]~64_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[45]~44_combout\,
	datad => VCC,
	cin => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~9\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~10_combout\,
	cout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~11\);

-- Location: LCCOMB_X14_Y24_N12
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ = \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~11\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~11\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\);

-- Location: LCCOMB_X14_Y24_N14
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[50]~73\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[50]~73_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[41]~67_combout\) # 
-- ((\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ & !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[41]~67_combout\,
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[50]~73_combout\);

-- Location: LCCOMB_X15_Y24_N2
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[50]~54\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[50]~54_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ & !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[50]~54_combout\);

-- Location: LCCOMB_X11_Y24_N16
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[49]~74\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[49]~74_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[40]~68_combout\) # 
-- ((!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[0]~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000101010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[40]~68_combout\,
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[0]~12_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[49]~74_combout\);

-- Location: LCCOMB_X15_Y24_N0
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[49]~55\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[49]~55_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ & !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[49]~55_combout\);

-- Location: FF_X9_Y23_N7
\stocker|cambio_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|cambio_reg[1]~10_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|process_0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|cambio_reg\(1));

-- Location: LCCOMB_X9_Y23_N2
\saldo_sel|v[1]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|v[1]~9_combout\ = (\saldo_sel|mostrar_cambio~q\ & ((\stocker|cambio_reg\(1)))) # (!\saldo_sel|mostrar_cambio~q\ & (\coins|saldo_reg\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \coins|saldo_reg\(1),
	datac => \saldo_sel|mostrar_cambio~q\,
	datad => \stocker|cambio_reg\(1),
	combout => \saldo_sel|v[1]~9_combout\);

-- Location: LCCOMB_X11_Y24_N30
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[48]~75\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[48]~75_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & ((\saldo_sel|LessThan1~0_combout\) # ((\saldo_sel|LessThan1~1_combout\) # 
-- (\saldo_sel|v[1]~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|LessThan1~0_combout\,
	datab => \saldo_sel|LessThan1~1_combout\,
	datac => \saldo_sel|v[1]~9_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[48]~75_combout\);

-- Location: LCCOMB_X11_Y24_N14
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[0]~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[0]~14_combout\ = (\saldo_sel|v[1]~9_combout\) # (\saldo_sel|LessThan1~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|v[1]~9_combout\,
	datad => \saldo_sel|LessThan1~2_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[0]~14_combout\);

-- Location: LCCOMB_X11_Y24_N20
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[48]~56\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[48]~56_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[0]~14_combout\ & !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[0]~14_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[48]~56_combout\);

-- Location: LCCOMB_X15_Y24_N4
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~2_combout\ = (((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[48]~75_combout\) # (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[48]~56_combout\)))
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~3\ = CARRY((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[48]~75_combout\) # (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[48]~56_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[48]~75_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[48]~56_combout\,
	datad => VCC,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~2_combout\,
	cout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~3\);

-- Location: LCCOMB_X15_Y24_N6
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~4_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~3\ & (((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[49]~74_combout\) # 
-- (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[49]~55_combout\)))) # (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~3\ & (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[49]~74_combout\ & 
-- (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[49]~55_combout\)))
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~5\ = CARRY((!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[49]~74_combout\ & (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[49]~55_combout\ & 
-- !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[49]~74_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[49]~55_combout\,
	datad => VCC,
	cin => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~3\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~4_combout\,
	cout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~5\);

-- Location: LCCOMB_X15_Y24_N8
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~6_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~5\ & (((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[50]~73_combout\) # 
-- (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[50]~54_combout\)))) # (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~5\ & ((((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[50]~73_combout\) # 
-- (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[50]~54_combout\)))))
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~7\ = CARRY((!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~5\ & ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[50]~73_combout\) # 
-- (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[50]~54_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[50]~73_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[50]~54_combout\,
	datad => VCC,
	cin => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~5\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~6_combout\,
	cout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~7\);

-- Location: LCCOMB_X14_Y24_N16
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[54]~69\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[54]~69_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[45]~64_combout\) # 
-- ((\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[45]~64_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[54]~69_combout\);

-- Location: LCCOMB_X15_Y24_N24
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[54]~50\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[54]~50_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~10_combout\ & !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~10_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[54]~50_combout\);

-- Location: LCCOMB_X14_Y24_N26
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[53]~70\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[53]~70_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[44]~76_combout\) # 
-- ((\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6_combout\ & !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6_combout\,
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[44]~76_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[53]~70_combout\);

-- Location: LCCOMB_X14_Y24_N30
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[53]~51\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[53]~51_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[53]~51_combout\);

-- Location: LCCOMB_X15_Y24_N30
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[52]~52\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[52]~52_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~6_combout\ & !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~6_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[52]~52_combout\);

-- Location: LCCOMB_X14_Y24_N24
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[52]~71\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[52]~71_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[43]~65_combout\) # 
-- ((\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ & !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[43]~65_combout\,
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[52]~71_combout\);

-- Location: LCCOMB_X12_Y24_N10
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[51]~72\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[51]~72_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[42]~66_combout\) # 
-- ((\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ & !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[42]~66_combout\,
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[51]~72_combout\);

-- Location: LCCOMB_X15_Y24_N28
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[51]~53\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[51]~53_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ & !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[51]~53_combout\);

-- Location: LCCOMB_X15_Y24_N10
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~9_cout\ = CARRY((!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[51]~72_combout\ & (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[51]~53_combout\ & 
-- !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~7\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[51]~72_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[51]~53_combout\,
	datad => VCC,
	cin => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~7\,
	cout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~9_cout\);

-- Location: LCCOMB_X15_Y24_N12
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~11_cout\ = CARRY((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[52]~52_combout\) # ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[52]~71_combout\) # 
-- (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~9_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[52]~52_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[52]~71_combout\,
	datad => VCC,
	cin => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~9_cout\,
	cout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~11_cout\);

-- Location: LCCOMB_X15_Y24_N14
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~13_cout\ = CARRY((!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[53]~70_combout\ & (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[53]~51_combout\ & 
-- !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~11_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[53]~70_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[53]~51_combout\,
	datad => VCC,
	cin => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~11_cout\,
	cout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~13_cout\);

-- Location: LCCOMB_X15_Y24_N16
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[7]~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[7]~15_cout\ = CARRY((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[54]~69_combout\) # ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[54]~50_combout\) # 
-- (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~13_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[54]~69_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[54]~50_combout\,
	datad => VCC,
	cin => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~13_cout\,
	cout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[7]~15_cout\);

-- Location: LCCOMB_X15_Y24_N18
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\ = !\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[7]~15_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[7]~15_cout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\);

-- Location: LCCOMB_X15_Y24_N26
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[59]~60\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[59]~60_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\ & ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[50]~73_combout\) # 
-- ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[50]~54_combout\)))) # (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\ & (((\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[50]~73_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~6_combout\,
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[50]~54_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[59]~60_combout\);

-- Location: LCCOMB_X15_Y24_N22
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[57]~58\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[57]~58_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\ & ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[48]~75_combout\) # 
-- ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[48]~56_combout\)))) # (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\ & (((\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[48]~75_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~2_combout\,
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[48]~56_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[57]~58_combout\);

-- Location: FF_X9_Y23_N5
\stocker|cambio_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|cambio_reg[0]~8_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \stocker|process_0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|cambio_reg\(0));

-- Location: LCCOMB_X9_Y23_N20
\saldo_sel|v[0]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|v[0]~0_combout\ = (\saldo_sel|mostrar_cambio~q\ & ((\stocker|cambio_reg\(0)))) # (!\saldo_sel|mostrar_cambio~q\ & (\coins|saldo_reg\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|mostrar_cambio~q\,
	datab => \coins|saldo_reg\(0),
	datac => \stocker|cambio_reg\(0),
	combout => \saldo_sel|v[0]~0_combout\);

-- Location: LCCOMB_X12_Y24_N4
\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[0]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[0]~0_combout\ = (\saldo_sel|v[0]~0_combout\) # (\saldo_sel|LessThan1~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|v[0]~0_combout\,
	datad => \saldo_sel|LessThan1~2_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[0]~0_combout\);

-- Location: LCCOMB_X12_Y24_N12
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[56]~57\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[56]~57_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\ & ((\saldo_sel|v[0]~0_combout\) # ((\saldo_sel|LessThan1~2_combout\)))) # 
-- (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\ & (((\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|v[0]~0_combout\,
	datab => \saldo_sel|LessThan1~2_combout\,
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[0]~0_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[56]~57_combout\);

-- Location: LCCOMB_X15_Y24_N20
\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[58]~59\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[58]~59_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\ & (((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[49]~74_combout\) # 
-- (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[49]~55_combout\)))) # (!\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\ & (\saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~4_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~4_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[49]~74_combout\,
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[49]~55_combout\,
	combout => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[58]~59_combout\);

-- Location: LCCOMB_X23_Y28_N4
\dec0|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \dec0|Mux6~0_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[57]~58_combout\ & (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[59]~60_combout\)) # (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[57]~58_combout\ & 
-- (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[58]~59_combout\ $ (((!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[59]~60_combout\ & \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[56]~57_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101110011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[59]~60_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[57]~58_combout\,
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[56]~57_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[58]~59_combout\,
	combout => \dec0|Mux6~0_combout\);

-- Location: LCCOMB_X23_Y28_N10
\dec0|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \dec0|Mux5~0_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[59]~60_combout\ & ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[57]~58_combout\) # ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[58]~59_combout\)))) # 
-- (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[59]~60_combout\ & (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[58]~59_combout\ & (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[57]~58_combout\ $ 
-- (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[56]~57_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[59]~60_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[57]~58_combout\,
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[56]~57_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[58]~59_combout\,
	combout => \dec0|Mux5~0_combout\);

-- Location: LCCOMB_X23_Y28_N0
\dec0|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \dec0|Mux4~0_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[58]~59_combout\ & (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[59]~60_combout\)) # (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[58]~59_combout\ & 
-- (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[57]~58_combout\ & ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[59]~60_combout\) # (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[56]~57_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[59]~60_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[57]~58_combout\,
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[56]~57_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[58]~59_combout\,
	combout => \dec0|Mux4~0_combout\);

-- Location: LCCOMB_X23_Y28_N14
\dec0|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \dec0|Mux3~0_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[57]~58_combout\ & ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[59]~60_combout\) # ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[56]~57_combout\ & 
-- \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[58]~59_combout\)))) # (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[57]~58_combout\ & (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[58]~59_combout\ $ 
-- (((!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[59]~60_combout\ & \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[56]~57_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101110011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[59]~60_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[57]~58_combout\,
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[56]~57_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[58]~59_combout\,
	combout => \dec0|Mux3~0_combout\);

-- Location: LCCOMB_X23_Y28_N16
\dec0|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \dec0|Mux2~0_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[56]~57_combout\) # ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[57]~58_combout\ & (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[59]~60_combout\)) # 
-- (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[57]~58_combout\ & ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[58]~59_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[59]~60_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[57]~58_combout\,
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[56]~57_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[58]~59_combout\,
	combout => \dec0|Mux2~0_combout\);

-- Location: LCCOMB_X23_Y28_N22
\dec0|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \dec0|Mux1~0_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[56]~57_combout\ & ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[57]~58_combout\) # (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[59]~60_combout\ $ 
-- (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[58]~59_combout\)))) # (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[56]~57_combout\ & ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[58]~59_combout\ & 
-- (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[59]~60_combout\)) # (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[58]~59_combout\ & ((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[57]~58_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[59]~60_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[57]~58_combout\,
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[56]~57_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[58]~59_combout\,
	combout => \dec0|Mux1~0_combout\);

-- Location: LCCOMB_X23_Y28_N12
\dec0|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \dec0|Mux0~0_combout\ = (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[57]~58_combout\ & (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[59]~60_combout\ & ((!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[58]~59_combout\) # 
-- (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[56]~57_combout\)))) # (!\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[57]~58_combout\ & (\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[59]~60_combout\ $ 
-- (((\saldo_sel|Mod0|auto_generated|divider|divider|StageOut[58]~59_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010101100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[59]~60_combout\,
	datab => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[57]~58_combout\,
	datac => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[56]~57_combout\,
	datad => \saldo_sel|Mod0|auto_generated|divider|divider|StageOut[58]~59_combout\,
	combout => \dec0|Mux0~0_combout\);

-- Location: LCCOMB_X10_Y24_N4
\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ = \saldo_sel|v[4]~6_combout\ $ (VCC)
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ = CARRY(\saldo_sel|v[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \saldo_sel|v[4]~6_combout\,
	datad => VCC,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	cout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\);

-- Location: LCCOMB_X10_Y24_N6
\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ = (\saldo_sel|v[5]~4_combout\ & (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ & VCC)) # (!\saldo_sel|v[5]~4_combout\ & 
-- (!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\))
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ = CARRY((!\saldo_sel|v[5]~4_combout\ & !\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|v[5]~4_combout\,
	datad => VCC,
	cin => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	cout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\);

-- Location: LCCOMB_X10_Y24_N8
\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ = (\saldo_sel|v[6]~2_combout\ & (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ $ (GND))) # (!\saldo_sel|v[6]~2_combout\ & 
-- (!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & VCC))
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ = CARRY((\saldo_sel|v[6]~2_combout\ & !\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \saldo_sel|v[6]~2_combout\,
	datad => VCC,
	cin => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	cout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\);

-- Location: LCCOMB_X10_Y24_N10
\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\ = CARRY(!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => VCC,
	cin => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\,
	cout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\);

-- Location: LCCOMB_X10_Y24_N12
\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ = \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\);

-- Location: LCCOMB_X10_Y25_N22
\saldo_sel|Div0|auto_generated|divider|divider|StageOut[23]~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|StageOut[23]~23_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ & !\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	datad => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[23]~23_combout\);

-- Location: LCCOMB_X10_Y25_N28
\saldo_sel|Div0|auto_generated|divider|divider|StageOut[23]~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|StageOut[23]~22_combout\ = (\saldo_sel|v[6]~2_combout\ & \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|v[6]~2_combout\,
	datad => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[23]~22_combout\);

-- Location: LCCOMB_X10_Y25_N0
\saldo_sel|Div0|auto_generated|divider|divider|StageOut[22]~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|StageOut[22]~24_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ & !\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	datad => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[22]~24_combout\);

-- Location: LCCOMB_X11_Y25_N22
\saldo_sel|Div0|auto_generated|divider|divider|StageOut[22]~35\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|StageOut[22]~35_combout\ = (!\saldo_sel|LessThan1~1_combout\ & (!\saldo_sel|LessThan1~0_combout\ & (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- \saldo_sel|v[5]~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|LessThan1~1_combout\,
	datab => \saldo_sel|LessThan1~0_combout\,
	datac => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \saldo_sel|v[5]~3_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[22]~35_combout\);

-- Location: LCCOMB_X10_Y25_N26
\saldo_sel|Div0|auto_generated|divider|divider|StageOut[21]~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|StageOut[21]~25_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ & !\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	datad => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[21]~25_combout\);

-- Location: LCCOMB_X10_Y25_N2
\saldo_sel|Div0|auto_generated|divider|divider|StageOut[21]~36\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|StageOut[21]~36_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\saldo_sel|v[4]~5_combout\) # ((\saldo_sel|LessThan1~1_combout\) # 
-- (\saldo_sel|LessThan1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|v[4]~5_combout\,
	datab => \saldo_sel|LessThan1~1_combout\,
	datac => \saldo_sel|LessThan1~0_combout\,
	datad => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[21]~36_combout\);

-- Location: LCCOMB_X11_Y25_N4
\saldo_sel|Div0|auto_generated|divider|divider|StageOut[20]~37\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|StageOut[20]~37_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\saldo_sel|v[3]~7_combout\) # ((\saldo_sel|LessThan1~0_combout\) # 
-- (\saldo_sel|LessThan1~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|v[3]~7_combout\,
	datab => \saldo_sel|LessThan1~0_combout\,
	datac => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \saldo_sel|LessThan1~1_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[20]~37_combout\);

-- Location: LCCOMB_X9_Y24_N2
\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ = (\saldo_sel|v[3]~7_combout\) # (\saldo_sel|LessThan1~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|v[3]~7_combout\,
	datad => \saldo_sel|LessThan1~2_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\);

-- Location: LCCOMB_X10_Y25_N8
\saldo_sel|Div0|auto_generated|divider|divider|StageOut[20]~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|StageOut[20]~26_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ & !\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\,
	datad => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[20]~26_combout\);

-- Location: LCCOMB_X10_Y25_N12
\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ = (((\saldo_sel|Div0|auto_generated|divider|divider|StageOut[20]~37_combout\) # (\saldo_sel|Div0|auto_generated|divider|divider|StageOut[20]~26_combout\)))
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ = CARRY((\saldo_sel|Div0|auto_generated|divider|divider|StageOut[20]~37_combout\) # (\saldo_sel|Div0|auto_generated|divider|divider|StageOut[20]~26_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[20]~37_combout\,
	datab => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[20]~26_combout\,
	datad => VCC,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	cout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\);

-- Location: LCCOMB_X10_Y25_N14
\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (((\saldo_sel|Div0|auto_generated|divider|divider|StageOut[21]~25_combout\) # 
-- (\saldo_sel|Div0|auto_generated|divider|divider|StageOut[21]~36_combout\)))) # (!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (!\saldo_sel|Div0|auto_generated|divider|divider|StageOut[21]~25_combout\ & 
-- (!\saldo_sel|Div0|auto_generated|divider|divider|StageOut[21]~36_combout\)))
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ = CARRY((!\saldo_sel|Div0|auto_generated|divider|divider|StageOut[21]~25_combout\ & (!\saldo_sel|Div0|auto_generated|divider|divider|StageOut[21]~36_combout\ & 
-- !\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[21]~25_combout\,
	datab => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[21]~36_combout\,
	datad => VCC,
	cin => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	cout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\);

-- Location: LCCOMB_X10_Y25_N16
\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & (((\saldo_sel|Div0|auto_generated|divider|divider|StageOut[22]~24_combout\) # 
-- (\saldo_sel|Div0|auto_generated|divider|divider|StageOut[22]~35_combout\)))) # (!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((((\saldo_sel|Div0|auto_generated|divider|divider|StageOut[22]~24_combout\) # 
-- (\saldo_sel|Div0|auto_generated|divider|divider|StageOut[22]~35_combout\)))))
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ = CARRY((!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((\saldo_sel|Div0|auto_generated|divider|divider|StageOut[22]~24_combout\) # 
-- (\saldo_sel|Div0|auto_generated|divider|divider|StageOut[22]~35_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[22]~24_combout\,
	datab => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[22]~35_combout\,
	datad => VCC,
	cin => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	cout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\);

-- Location: LCCOMB_X10_Y25_N18
\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\ = CARRY((!\saldo_sel|Div0|auto_generated|divider|divider|StageOut[23]~23_combout\ & (!\saldo_sel|Div0|auto_generated|divider|divider|StageOut[23]~22_combout\ & 
-- !\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[23]~23_combout\,
	datab => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[23]~22_combout\,
	datad => VCC,
	cin => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\,
	cout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\);

-- Location: LCCOMB_X10_Y25_N20
\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ = \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\);

-- Location: LCCOMB_X10_Y25_N4
\saldo_sel|Div0|auto_generated|divider|divider|StageOut[28]~38\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|StageOut[28]~38_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\saldo_sel|Div0|auto_generated|divider|divider|StageOut[22]~35_combout\) # 
-- ((!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datab => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	datac => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[22]~35_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[28]~38_combout\);

-- Location: LCCOMB_X9_Y25_N4
\saldo_sel|Div0|auto_generated|divider|divider|StageOut[28]~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|StageOut[28]~27_combout\ = (!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[28]~27_combout\);

-- Location: LCCOMB_X10_Y25_N6
\saldo_sel|Div0|auto_generated|divider|divider|StageOut[27]~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|StageOut[27]~28_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ & !\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	datad => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[27]~28_combout\);

-- Location: LCCOMB_X10_Y25_N10
\saldo_sel|Div0|auto_generated|divider|divider|StageOut[27]~39\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|StageOut[27]~39_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\saldo_sel|Div0|auto_generated|divider|divider|StageOut[21]~36_combout\) # 
-- ((!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datab => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[21]~36_combout\,
	datac => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	datad => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[27]~39_combout\);

-- Location: LCCOMB_X9_Y25_N30
\saldo_sel|Div0|auto_generated|divider|divider|StageOut[26]~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|StageOut[26]~29_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ & !\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	datad => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[26]~29_combout\);

-- Location: LCCOMB_X10_Y25_N24
\saldo_sel|Div0|auto_generated|divider|divider|StageOut[26]~40\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|StageOut[26]~40_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\saldo_sel|Div0|auto_generated|divider|divider|StageOut[20]~37_combout\) # 
-- ((!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datab => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\,
	datad => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[20]~37_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[26]~40_combout\);

-- Location: LCCOMB_X11_Y24_N0
\saldo_sel|Div0|auto_generated|divider|divider|StageOut[25]~41\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|StageOut[25]~41_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\saldo_sel|v[2]~8_combout\) # ((\saldo_sel|LessThan1~1_combout\) # 
-- (\saldo_sel|LessThan1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|v[2]~8_combout\,
	datab => \saldo_sel|LessThan1~1_combout\,
	datac => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \saldo_sel|LessThan1~0_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[25]~41_combout\);

-- Location: LCCOMB_X11_Y24_N4
\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\ = (\saldo_sel|v[2]~8_combout\) # (\saldo_sel|LessThan1~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|v[2]~8_combout\,
	datad => \saldo_sel|LessThan1~2_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\);

-- Location: LCCOMB_X11_Y24_N2
\saldo_sel|Div0|auto_generated|divider|divider|StageOut[25]~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|StageOut[25]~30_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\ & !\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\,
	datac => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[25]~30_combout\);

-- Location: LCCOMB_X9_Y25_N20
\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ = (((\saldo_sel|Div0|auto_generated|divider|divider|StageOut[25]~41_combout\) # (\saldo_sel|Div0|auto_generated|divider|divider|StageOut[25]~30_combout\)))
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ = CARRY((\saldo_sel|Div0|auto_generated|divider|divider|StageOut[25]~41_combout\) # (\saldo_sel|Div0|auto_generated|divider|divider|StageOut[25]~30_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[25]~41_combout\,
	datab => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[25]~30_combout\,
	datad => VCC,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\,
	cout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\);

-- Location: LCCOMB_X9_Y25_N22
\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ & (((\saldo_sel|Div0|auto_generated|divider|divider|StageOut[26]~29_combout\) # 
-- (\saldo_sel|Div0|auto_generated|divider|divider|StageOut[26]~40_combout\)))) # (!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ & (!\saldo_sel|Div0|auto_generated|divider|divider|StageOut[26]~29_combout\ & 
-- (!\saldo_sel|Div0|auto_generated|divider|divider|StageOut[26]~40_combout\)))
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ = CARRY((!\saldo_sel|Div0|auto_generated|divider|divider|StageOut[26]~29_combout\ & (!\saldo_sel|Div0|auto_generated|divider|divider|StageOut[26]~40_combout\ & 
-- !\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[26]~29_combout\,
	datab => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[26]~40_combout\,
	datad => VCC,
	cin => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\,
	cout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\);

-- Location: LCCOMB_X9_Y25_N24
\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & (((\saldo_sel|Div0|auto_generated|divider|divider|StageOut[27]~28_combout\) # 
-- (\saldo_sel|Div0|auto_generated|divider|divider|StageOut[27]~39_combout\)))) # (!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & ((((\saldo_sel|Div0|auto_generated|divider|divider|StageOut[27]~28_combout\) # 
-- (\saldo_sel|Div0|auto_generated|divider|divider|StageOut[27]~39_combout\)))))
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ = CARRY((!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & ((\saldo_sel|Div0|auto_generated|divider|divider|StageOut[27]~28_combout\) # 
-- (\saldo_sel|Div0|auto_generated|divider|divider|StageOut[27]~39_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[27]~28_combout\,
	datab => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[27]~39_combout\,
	datad => VCC,
	cin => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\,
	cout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\);

-- Location: LCCOMB_X9_Y25_N26
\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\ = CARRY((!\saldo_sel|Div0|auto_generated|divider|divider|StageOut[28]~38_combout\ & (!\saldo_sel|Div0|auto_generated|divider|divider|StageOut[28]~27_combout\ & 
-- !\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[28]~38_combout\,
	datab => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[28]~27_combout\,
	datad => VCC,
	cin => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\,
	cout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\);

-- Location: LCCOMB_X9_Y25_N28
\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ = \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\);

-- Location: LCCOMB_X11_Y25_N6
\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~2_combout\ = \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ $ (GND)
-- \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~3\ = CARRY(!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => VCC,
	combout => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~2_combout\,
	cout => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~3\);

-- Location: LCCOMB_X11_Y25_N8
\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~4_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & (!\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~3\)) # 
-- (!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & (\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~3\ & VCC))
-- \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~5\ = CARRY((\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & !\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => VCC,
	cin => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~3\,
	combout => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~4_combout\,
	cout => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~5\);

-- Location: LCCOMB_X11_Y25_N10
\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~6_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & (!\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~5\ & VCC)) # 
-- (!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & (\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~5\ $ (GND)))
-- \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~7\ = CARRY((!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & !\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => VCC,
	cin => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~5\,
	combout => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~6_combout\,
	cout => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~7\);

-- Location: LCCOMB_X11_Y25_N12
\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[4]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[4]~9_cout\ = CARRY(!\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~7\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => VCC,
	cin => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~7\,
	cout => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[4]~9_cout\);

-- Location: LCCOMB_X11_Y25_N14
\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~11_cout\ = CARRY(!\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[4]~9_cout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => VCC,
	cin => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[4]~9_cout\,
	cout => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~11_cout\);

-- Location: LCCOMB_X11_Y25_N16
\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[6]~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[6]~13_cout\ = CARRY(!\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~11_cout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => VCC,
	cin => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~11_cout\,
	cout => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[6]~13_cout\);

-- Location: LCCOMB_X11_Y25_N18
\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[7]~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[7]~15_cout\ = CARRY(!\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[6]~13_cout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => VCC,
	cin => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[6]~13_cout\,
	cout => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[7]~15_cout\);

-- Location: LCCOMB_X11_Y25_N20
\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[8]~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\ = !\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[7]~15_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[7]~15_cout\,
	combout => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\);

-- Location: LCCOMB_X11_Y25_N24
\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[59]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[59]~3_combout\ = (\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\ & ((!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))) # 
-- (!\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\ & (\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~6_combout\,
	datac => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\,
	combout => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[59]~3_combout\);

-- Location: LCCOMB_X11_Y25_N26
\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[58]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[58]~2_combout\ = (\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\ & (!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)) # 
-- (!\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\ & ((\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~4_combout\,
	datad => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\,
	combout => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[58]~2_combout\);

-- Location: LCCOMB_X11_Y25_N28
\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[57]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[57]~1_combout\ = (\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\ & ((!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\))) # 
-- (!\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\ & (\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~2_combout\,
	datac => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\,
	combout => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[57]~1_combout\);

-- Location: LCCOMB_X10_Y25_N30
\saldo_sel|Div0|auto_generated|divider|divider|StageOut[33]~42\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|StageOut[33]~42_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((\saldo_sel|Div0|auto_generated|divider|divider|StageOut[27]~39_combout\) # 
-- ((!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datab => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	datad => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[27]~39_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[33]~42_combout\);

-- Location: LCCOMB_X9_Y25_N0
\saldo_sel|Div0|auto_generated|divider|divider|StageOut[33]~31\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|StageOut[33]~31_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ & !\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\,
	datad => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[33]~31_combout\);

-- Location: LCCOMB_X9_Y25_N6
\saldo_sel|Div0|auto_generated|divider|divider|StageOut[32]~43\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|StageOut[32]~43_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((\saldo_sel|Div0|auto_generated|divider|divider|StageOut[26]~40_combout\) # 
-- ((!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datab => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	datad => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[26]~40_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[32]~43_combout\);

-- Location: LCCOMB_X9_Y25_N2
\saldo_sel|Div0|auto_generated|divider|divider|StageOut[32]~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|StageOut[32]~32_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ & !\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\,
	datad => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[32]~32_combout\);

-- Location: LCCOMB_X11_Y24_N18
\saldo_sel|Div0|auto_generated|divider|divider|StageOut[31]~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|StageOut[31]~44_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((\saldo_sel|Div0|auto_generated|divider|divider|StageOut[25]~41_combout\) # 
-- ((!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datab => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\,
	datac => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[25]~41_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[31]~44_combout\);

-- Location: LCCOMB_X9_Y25_N8
\saldo_sel|Div0|auto_generated|divider|divider|StageOut[31]~33\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|StageOut[31]~33_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ & !\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\,
	datad => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[31]~33_combout\);

-- Location: LCCOMB_X11_Y24_N6
\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[0]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\ = (\saldo_sel|v[1]~9_combout\) # (\saldo_sel|LessThan1~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|v[1]~9_combout\,
	datad => \saldo_sel|LessThan1~2_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\);

-- Location: LCCOMB_X11_Y24_N12
\saldo_sel|Div0|auto_generated|divider|divider|StageOut[30]~34\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|StageOut[30]~34_combout\ = (!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[30]~34_combout\);

-- Location: LCCOMB_X11_Y24_N8
\saldo_sel|Div0|auto_generated|divider|divider|StageOut[30]~45\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|StageOut[30]~45_combout\ = (\saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((\saldo_sel|LessThan1~1_combout\) # ((\saldo_sel|v[1]~9_combout\) # 
-- (\saldo_sel|LessThan1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datab => \saldo_sel|LessThan1~1_combout\,
	datac => \saldo_sel|v[1]~9_combout\,
	datad => \saldo_sel|LessThan1~0_combout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[30]~45_combout\);

-- Location: LCCOMB_X9_Y25_N10
\saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[1]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[1]~1_cout\ = CARRY((\saldo_sel|Div0|auto_generated|divider|divider|StageOut[30]~34_combout\) # (\saldo_sel|Div0|auto_generated|divider|divider|StageOut[30]~45_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[30]~34_combout\,
	datab => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[30]~45_combout\,
	datad => VCC,
	cout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[1]~1_cout\);

-- Location: LCCOMB_X9_Y25_N12
\saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[2]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[2]~3_cout\ = CARRY((!\saldo_sel|Div0|auto_generated|divider|divider|StageOut[31]~44_combout\ & (!\saldo_sel|Div0|auto_generated|divider|divider|StageOut[31]~33_combout\ & 
-- !\saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[1]~1_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[31]~44_combout\,
	datab => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[31]~33_combout\,
	datad => VCC,
	cin => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[1]~1_cout\,
	cout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[2]~3_cout\);

-- Location: LCCOMB_X9_Y25_N14
\saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[3]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[3]~5_cout\ = CARRY((!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[2]~3_cout\ & ((\saldo_sel|Div0|auto_generated|divider|divider|StageOut[32]~43_combout\) # 
-- (\saldo_sel|Div0|auto_generated|divider|divider|StageOut[32]~32_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[32]~43_combout\,
	datab => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[32]~32_combout\,
	datad => VCC,
	cin => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[2]~3_cout\,
	cout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[3]~5_cout\);

-- Location: LCCOMB_X9_Y25_N16
\saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[4]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[4]~7_cout\ = CARRY((!\saldo_sel|Div0|auto_generated|divider|divider|StageOut[33]~42_combout\ & (!\saldo_sel|Div0|auto_generated|divider|divider|StageOut[33]~31_combout\ & 
-- !\saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[3]~5_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[33]~42_combout\,
	datab => \saldo_sel|Div0|auto_generated|divider|divider|StageOut[33]~31_combout\,
	datad => VCC,
	cin => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[3]~5_cout\,
	cout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[4]~7_cout\);

-- Location: LCCOMB_X9_Y25_N18
\saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\ = \saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[4]~7_cout\,
	combout => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\);

-- Location: LCCOMB_X23_Y25_N20
\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[0]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[0]~0_combout\ = !\saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\,
	combout => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[0]~0_combout\);

-- Location: LCCOMB_X23_Y25_N18
\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[56]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[56]~0_combout\ = (\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\ & (!\saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\)) # 
-- (!\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\ & ((\saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[0]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[8]~16_combout\,
	datac => \saldo_sel|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\,
	datad => \saldo_sel|Mod1|auto_generated|divider|divider|add_sub_7_result_int[0]~0_combout\,
	combout => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[56]~0_combout\);

-- Location: LCCOMB_X23_Y25_N12
\dec1|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \dec1|Mux6~0_combout\ = (\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[57]~1_combout\ & (\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[59]~3_combout\)) # (!\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[57]~1_combout\ & 
-- (\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[58]~2_combout\ $ (((!\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[59]~3_combout\ & \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[56]~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100110101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[59]~3_combout\,
	datab => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[58]~2_combout\,
	datac => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[57]~1_combout\,
	datad => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[56]~0_combout\,
	combout => \dec1|Mux6~0_combout\);

-- Location: LCCOMB_X23_Y25_N10
\dec1|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \dec1|Mux5~0_combout\ = (\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[59]~3_combout\ & ((\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[58]~2_combout\) # ((\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[57]~1_combout\)))) # 
-- (!\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[59]~3_combout\ & (\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[58]~2_combout\ & (\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[57]~1_combout\ $ 
-- (\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[56]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[59]~3_combout\,
	datab => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[58]~2_combout\,
	datac => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[57]~1_combout\,
	datad => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[56]~0_combout\,
	combout => \dec1|Mux5~0_combout\);

-- Location: LCCOMB_X23_Y25_N0
\dec1|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \dec1|Mux4~0_combout\ = (\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[58]~2_combout\ & (\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[59]~3_combout\)) # (!\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[58]~2_combout\ & 
-- (\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[57]~1_combout\ & ((\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[59]~3_combout\) # (!\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[56]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[59]~3_combout\,
	datab => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[58]~2_combout\,
	datac => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[57]~1_combout\,
	datad => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[56]~0_combout\,
	combout => \dec1|Mux4~0_combout\);

-- Location: LCCOMB_X23_Y25_N2
\dec1|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \dec1|Mux3~0_combout\ = (\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[57]~1_combout\ & ((\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[59]~3_combout\) # ((\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[58]~2_combout\ & 
-- \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[56]~0_combout\)))) # (!\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[57]~1_combout\ & (\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[58]~2_combout\ $ 
-- (((!\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[59]~3_combout\ & \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[56]~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110100110101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[59]~3_combout\,
	datab => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[58]~2_combout\,
	datac => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[57]~1_combout\,
	datad => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[56]~0_combout\,
	combout => \dec1|Mux3~0_combout\);

-- Location: LCCOMB_X23_Y25_N8
\dec1|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \dec1|Mux2~0_combout\ = (\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[56]~0_combout\) # ((\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[57]~1_combout\ & (\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[59]~3_combout\)) # 
-- (!\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[57]~1_combout\ & ((\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[58]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[59]~3_combout\,
	datab => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[58]~2_combout\,
	datac => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[57]~1_combout\,
	datad => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[56]~0_combout\,
	combout => \dec1|Mux2~0_combout\);

-- Location: LCCOMB_X23_Y25_N22
\dec1|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \dec1|Mux1~0_combout\ = (\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[58]~2_combout\ & ((\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[59]~3_combout\) # ((\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[57]~1_combout\ & 
-- \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[56]~0_combout\)))) # (!\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[58]~2_combout\ & ((\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[57]~1_combout\) # 
-- ((!\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[59]~3_combout\ & \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[56]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100110111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[59]~3_combout\,
	datab => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[58]~2_combout\,
	datac => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[57]~1_combout\,
	datad => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[56]~0_combout\,
	combout => \dec1|Mux1~0_combout\);

-- Location: LCCOMB_X23_Y25_N24
\dec1|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \dec1|Mux0~0_combout\ = (\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[58]~2_combout\ & (!\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[59]~3_combout\ & ((!\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[56]~0_combout\) # 
-- (!\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[57]~1_combout\)))) # (!\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[58]~2_combout\ & (\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[59]~3_combout\ $ 
-- ((\saldo_sel|Mod1|auto_generated|divider|divider|StageOut[57]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001011001010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[59]~3_combout\,
	datab => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[58]~2_combout\,
	datac => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[57]~1_combout\,
	datad => \saldo_sel|Mod1|auto_generated|divider|divider|StageOut[56]~0_combout\,
	combout => \dec1|Mux0~0_combout\);

-- Location: LCCOMB_X24_Y25_N18
\Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\ = \SW[1]~input_o\ $ (VCC)
-- \Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ = CARRY(\SW[1]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datad => VCC,
	combout => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	cout => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\);

-- Location: LCCOMB_X24_Y25_N20
\Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\ = (\SW[2]~input_o\ & (\Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ & VCC)) # (!\SW[2]~input_o\ & (!\Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\))
-- \Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ = CARRY((!\SW[2]~input_o\ & !\Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datad => VCC,
	cin => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\,
	combout => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	cout => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\);

-- Location: LCCOMB_X24_Y25_N22
\Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\ = (\SW[3]~input_o\ & (\Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ $ (GND))) # (!\SW[3]~input_o\ & (!\Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ 
-- & VCC))
-- \Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\ = CARRY((\SW[3]~input_o\ & !\Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \SW[3]~input_o\,
	datad => VCC,
	cin => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\,
	combout => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\,
	cout => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\);

-- Location: LCCOMB_X24_Y25_N24
\Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ = !\Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\,
	combout => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\);

-- Location: LCCOMB_X24_Y25_N26
\Mod0|auto_generated|divider|divider|StageOut[14]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[14]~1_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & ((\SW[2]~input_o\))) # (!\Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & 
-- (\Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	datac => \SW[2]~input_o\,
	datad => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[14]~1_combout\);

-- Location: LCCOMB_X24_Y25_N4
\Mod0|auto_generated|divider|divider|StageOut[15]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[15]~2_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & (\SW[3]~input_o\)) # (!\Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & 
-- ((\Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[3]~input_o\,
	datac => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\,
	datad => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[15]~2_combout\);

-- Location: LCCOMB_X24_Y25_N16
\Mod0|auto_generated|divider|divider|StageOut[13]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[13]~0_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & (\SW[1]~input_o\)) # (!\Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & 
-- ((\Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datab => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	datad => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[13]~0_combout\);

-- Location: LCCOMB_X24_Y25_N6
\dec2|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \dec2|Mux6~0_combout\ = (\Mod0|auto_generated|divider|divider|StageOut[13]~0_combout\ & (((\Mod0|auto_generated|divider|divider|StageOut[15]~2_combout\)))) # (!\Mod0|auto_generated|divider|divider|StageOut[13]~0_combout\ & 
-- (\Mod0|auto_generated|divider|divider|StageOut[14]~1_combout\ $ (((\SW[0]~input_o\ & !\Mod0|auto_generated|divider|divider|StageOut[15]~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[14]~1_combout\,
	datab => \SW[0]~input_o\,
	datac => \Mod0|auto_generated|divider|divider|StageOut[15]~2_combout\,
	datad => \Mod0|auto_generated|divider|divider|StageOut[13]~0_combout\,
	combout => \dec2|Mux6~0_combout\);

-- Location: LCCOMB_X24_Y25_N0
\dec2|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \dec2|Mux5~0_combout\ = (\Mod0|auto_generated|divider|divider|StageOut[14]~1_combout\ & ((\Mod0|auto_generated|divider|divider|StageOut[15]~2_combout\) # (\SW[0]~input_o\ $ (\Mod0|auto_generated|divider|divider|StageOut[13]~0_combout\)))) # 
-- (!\Mod0|auto_generated|divider|divider|StageOut[14]~1_combout\ & (((\Mod0|auto_generated|divider|divider|StageOut[15]~2_combout\ & \Mod0|auto_generated|divider|divider|StageOut[13]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[14]~1_combout\,
	datab => \SW[0]~input_o\,
	datac => \Mod0|auto_generated|divider|divider|StageOut[15]~2_combout\,
	datad => \Mod0|auto_generated|divider|divider|StageOut[13]~0_combout\,
	combout => \dec2|Mux5~0_combout\);

-- Location: LCCOMB_X24_Y25_N10
\dec2|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \dec2|Mux4~0_combout\ = (\Mod0|auto_generated|divider|divider|StageOut[14]~1_combout\ & (((\Mod0|auto_generated|divider|divider|StageOut[15]~2_combout\)))) # (!\Mod0|auto_generated|divider|divider|StageOut[14]~1_combout\ & 
-- (\Mod0|auto_generated|divider|divider|StageOut[13]~0_combout\ & ((\Mod0|auto_generated|divider|divider|StageOut[15]~2_combout\) # (!\SW[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[14]~1_combout\,
	datab => \SW[0]~input_o\,
	datac => \Mod0|auto_generated|divider|divider|StageOut[15]~2_combout\,
	datad => \Mod0|auto_generated|divider|divider|StageOut[13]~0_combout\,
	combout => \dec2|Mux4~0_combout\);

-- Location: LCCOMB_X24_Y25_N28
\dec2|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \dec2|Mux3~0_combout\ = (\Mod0|auto_generated|divider|divider|StageOut[13]~0_combout\ & ((\Mod0|auto_generated|divider|divider|StageOut[15]~2_combout\) # ((\Mod0|auto_generated|divider|divider|StageOut[14]~1_combout\ & \SW[0]~input_o\)))) # 
-- (!\Mod0|auto_generated|divider|divider|StageOut[13]~0_combout\ & (\Mod0|auto_generated|divider|divider|StageOut[14]~1_combout\ $ (((\SW[0]~input_o\ & !\Mod0|auto_generated|divider|divider|StageOut[15]~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100010100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[14]~1_combout\,
	datab => \SW[0]~input_o\,
	datac => \Mod0|auto_generated|divider|divider|StageOut[15]~2_combout\,
	datad => \Mod0|auto_generated|divider|divider|StageOut[13]~0_combout\,
	combout => \dec2|Mux3~0_combout\);

-- Location: LCCOMB_X24_Y25_N14
\dec2|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \dec2|Mux2~0_combout\ = (\SW[0]~input_o\) # ((\Mod0|auto_generated|divider|divider|StageOut[13]~0_combout\ & ((\Mod0|auto_generated|divider|divider|StageOut[15]~2_combout\))) # (!\Mod0|auto_generated|divider|divider|StageOut[13]~0_combout\ & 
-- (\Mod0|auto_generated|divider|divider|StageOut[14]~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[14]~1_combout\,
	datab => \SW[0]~input_o\,
	datac => \Mod0|auto_generated|divider|divider|StageOut[15]~2_combout\,
	datad => \Mod0|auto_generated|divider|divider|StageOut[13]~0_combout\,
	combout => \dec2|Mux2~0_combout\);

-- Location: LCCOMB_X24_Y25_N12
\dec2|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \dec2|Mux1~0_combout\ = (\Mod0|auto_generated|divider|divider|StageOut[14]~1_combout\ & ((\Mod0|auto_generated|divider|divider|StageOut[15]~2_combout\) # ((\SW[0]~input_o\ & \Mod0|auto_generated|divider|divider|StageOut[13]~0_combout\)))) # 
-- (!\Mod0|auto_generated|divider|divider|StageOut[14]~1_combout\ & ((\Mod0|auto_generated|divider|divider|StageOut[13]~0_combout\) # ((\SW[0]~input_o\ & !\Mod0|auto_generated|divider|divider|StageOut[15]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110110100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[14]~1_combout\,
	datab => \SW[0]~input_o\,
	datac => \Mod0|auto_generated|divider|divider|StageOut[15]~2_combout\,
	datad => \Mod0|auto_generated|divider|divider|StageOut[13]~0_combout\,
	combout => \dec2|Mux1~0_combout\);

-- Location: LCCOMB_X24_Y25_N2
\dec2|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \dec2|Mux0~0_combout\ = (\Mod0|auto_generated|divider|divider|StageOut[14]~1_combout\ & (!\Mod0|auto_generated|divider|divider|StageOut[15]~2_combout\ & ((!\Mod0|auto_generated|divider|divider|StageOut[13]~0_combout\) # (!\SW[0]~input_o\)))) # 
-- (!\Mod0|auto_generated|divider|divider|StageOut[14]~1_combout\ & ((\Mod0|auto_generated|divider|divider|StageOut[15]~2_combout\ $ (\Mod0|auto_generated|divider|divider|StageOut[13]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[14]~1_combout\,
	datab => \SW[0]~input_o\,
	datac => \Mod0|auto_generated|divider|divider|StageOut[15]~2_combout\,
	datad => \Mod0|auto_generated|divider|divider|StageOut[13]~0_combout\,
	combout => \dec2|Mux0~0_combout\);

-- Location: LCCOMB_X10_Y22_N14
\Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1_cout\ = CARRY(\SW[1]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SW[1]~input_o\,
	datad => VCC,
	cout => \Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1_cout\);

-- Location: LCCOMB_X10_Y22_N16
\Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3_cout\ = CARRY((!\SW[2]~input_o\ & !\Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1_cout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datad => VCC,
	cin => \Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1_cout\,
	cout => \Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3_cout\);

-- Location: LCCOMB_X10_Y22_N18
\Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5_cout\ = CARRY((\SW[3]~input_o\ & !\Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3_cout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \SW[3]~input_o\,
	datad => VCC,
	cin => \Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3_cout\,
	cout => \Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5_cout\);

-- Location: LCCOMB_X10_Y22_N20
\Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ = !\Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5_cout\,
	combout => \Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\);

-- Location: FF_X9_Y22_N21
\stocker|buzzer_reg\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|LessThan2~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|buzzer_reg~q\);

-- Location: LCCOMB_X9_Y21_N30
\stocker|Selector8~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Selector8~0_combout\ = (\stocker|state.WAITING~q\ & (\clkdiv|tick_reg~q\ & (\stocker|timer_30s[0]~6_combout\ & \stocker|timer_30s\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|state.WAITING~q\,
	datab => \clkdiv|tick_reg~q\,
	datac => \stocker|timer_30s[0]~6_combout\,
	datad => \stocker|timer_30s\(0),
	combout => \stocker|Selector8~0_combout\);

-- Location: LCCOMB_X10_Y20_N16
\stocker|Selector8~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Selector8~1_combout\ = (!\stocker|process_0~0_combout\ & ((\stocker|Selector8~0_combout\) # (\stocker|disp_active~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \stocker|Selector8~0_combout\,
	datac => \stocker|disp_active~q\,
	datad => \stocker|process_0~0_combout\,
	combout => \stocker|Selector8~1_combout\);

-- Location: FF_X10_Y20_N17
\stocker|disp_active\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|Selector8~1_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|disp_active~q\);

-- Location: FF_X9_Y22_N11
\stocker|ready_reg\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|process_0~1_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|ready_reg~q\);

-- Location: LCCOMB_X4_Y23_N22
\stocker|stock_actual[0]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|stock_actual[0]~0_combout\ = !\stocker|Mux3~9_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \stocker|Mux3~9_combout\,
	combout => \stocker|stock_actual[0]~0_combout\);

-- Location: FF_X4_Y23_N23
\stocker|stock_actual[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|stock_actual[0]~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_actual\(0));

-- Location: FF_X9_Y22_N9
\stocker|stock_actual[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|Mux2~9_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_actual\(1));

-- Location: FF_X9_Y22_N31
\stocker|stock_actual[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \stocker|Mux1~9_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_actual\(2));

-- Location: FF_X9_Y22_N1
\stocker|stock_actual[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|Mux0~9_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|stock_actual\(3));

-- Location: LCCOMB_X3_Y8_N12
\servo0_ctrl|counter[0]~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[0]~20_combout\ = \servo0_ctrl|counter\(0) $ (VCC)
-- \servo0_ctrl|counter[0]~21\ = CARRY(\servo0_ctrl|counter\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|counter\(0),
	datad => VCC,
	combout => \servo0_ctrl|counter[0]~20_combout\,
	cout => \servo0_ctrl|counter[0]~21\);

-- Location: LCCOMB_X9_Y20_N0
\stocker|Equal4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Equal4~0_combout\ = (!\SW[2]~input_o\ & (!\SW[0]~input_o\ & (!\SW[1]~input_o\ & !\SW[3]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \SW[0]~input_o\,
	datac => \SW[1]~input_o\,
	datad => \SW[3]~input_o\,
	combout => \stocker|Equal4~0_combout\);

-- Location: LCCOMB_X9_Y21_N20
\stocker|Selector9~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Selector9~0_combout\ = (\stocker|timer_30s[0]~6_combout\ & (\stocker|Equal4~0_combout\ & (\stocker|cambio_timer[0]~0_combout\ & \stocker|timer_30s\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|timer_30s[0]~6_combout\,
	datab => \stocker|Equal4~0_combout\,
	datac => \stocker|cambio_timer[0]~0_combout\,
	datad => \stocker|timer_30s\(0),
	combout => \stocker|Selector9~0_combout\);

-- Location: LCCOMB_X9_Y20_N30
\stocker|Equal5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Equal5~0_combout\ = (!\SW[2]~input_o\ & (\SW[0]~input_o\ & (!\SW[1]~input_o\ & \SW[3]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \SW[0]~input_o\,
	datac => \SW[1]~input_o\,
	datad => \SW[3]~input_o\,
	combout => \stocker|Equal5~0_combout\);

-- Location: LCCOMB_X10_Y20_N20
\stocker|dispense_pulse_count[0]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|dispense_pulse_count[0]~0_combout\ = ((!\stocker|Equal4~0_combout\ & !\stocker|Equal5~0_combout\)) # (!\stocker|Selector8~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111101011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|Equal4~0_combout\,
	datac => \stocker|Selector8~0_combout\,
	datad => \stocker|Equal5~0_combout\,
	combout => \stocker|dispense_pulse_count[0]~0_combout\);

-- Location: LCCOMB_X10_Y20_N28
\stocker|dispense_pulse_count[1]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|dispense_pulse_count[1]~4_combout\ = (\stocker|dispense_pulse_count[0]~0_combout\ & ((\stocker|dispense_pulse_count\(0) & ((\stocker|dispense_pulse_count\(1)))) # (!\stocker|dispense_pulse_count\(0) & (!\stocker|dispense9_reg~1_combout\ & 
-- !\stocker|dispense_pulse_count\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|dispense_pulse_count\(0),
	datab => \stocker|dispense9_reg~1_combout\,
	datac => \stocker|dispense_pulse_count\(1),
	datad => \stocker|dispense_pulse_count[0]~0_combout\,
	combout => \stocker|dispense_pulse_count[1]~4_combout\);

-- Location: FF_X10_Y20_N29
\stocker|dispense_pulse_count[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|dispense_pulse_count[1]~4_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|dispense_pulse_count\(1));

-- Location: LCCOMB_X10_Y20_N4
\stocker|Add0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Add0~1_combout\ = \stocker|dispense_pulse_count\(2) $ (((\stocker|dispense_pulse_count\(0)) # (\stocker|dispense_pulse_count\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|dispense_pulse_count\(0),
	datac => \stocker|dispense_pulse_count\(2),
	datad => \stocker|dispense_pulse_count\(1),
	combout => \stocker|Add0~1_combout\);

-- Location: LCCOMB_X10_Y20_N30
\stocker|dispense_pulse_count[2]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|dispense_pulse_count[2]~3_combout\ = ((!\stocker|Add0~1_combout\ & ((\stocker|dispense_pulse_count\(0)) # (!\stocker|dispense9_reg~1_combout\)))) # (!\stocker|dispense_pulse_count[0]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|dispense_pulse_count\(0),
	datab => \stocker|dispense9_reg~1_combout\,
	datac => \stocker|Add0~1_combout\,
	datad => \stocker|dispense_pulse_count[0]~0_combout\,
	combout => \stocker|dispense_pulse_count[2]~3_combout\);

-- Location: FF_X10_Y20_N31
\stocker|dispense_pulse_count[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|dispense_pulse_count[2]~3_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|dispense_pulse_count\(2));

-- Location: LCCOMB_X10_Y20_N22
\stocker|Add0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Add0~0_combout\ = \stocker|dispense_pulse_count\(3) $ (((\stocker|dispense_pulse_count\(0)) # ((\stocker|dispense_pulse_count\(2)) # (\stocker|dispense_pulse_count\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100110110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|dispense_pulse_count\(0),
	datab => \stocker|dispense_pulse_count\(3),
	datac => \stocker|dispense_pulse_count\(2),
	datad => \stocker|dispense_pulse_count\(1),
	combout => \stocker|Add0~0_combout\);

-- Location: LCCOMB_X10_Y20_N8
\stocker|dispense_pulse_count[3]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|dispense_pulse_count[3]~2_combout\ = (!\stocker|Add0~0_combout\ & (\stocker|dispense_pulse_count[0]~0_combout\ & ((\stocker|dispense_pulse_count\(0)) # (!\stocker|dispense9_reg~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|dispense_pulse_count\(0),
	datab => \stocker|dispense9_reg~1_combout\,
	datac => \stocker|Add0~0_combout\,
	datad => \stocker|dispense_pulse_count[0]~0_combout\,
	combout => \stocker|dispense_pulse_count[3]~2_combout\);

-- Location: FF_X10_Y20_N9
\stocker|dispense_pulse_count[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|dispense_pulse_count[3]~2_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|dispense_pulse_count\(3));

-- Location: LCCOMB_X10_Y20_N18
\stocker|dispense9_reg~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|dispense9_reg~1_combout\ = (!\stocker|dispense_pulse_count\(2) & (!\stocker|dispense_pulse_count\(3) & !\stocker|dispense_pulse_count\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|dispense_pulse_count\(2),
	datac => \stocker|dispense_pulse_count\(3),
	datad => \stocker|dispense_pulse_count\(1),
	combout => \stocker|dispense9_reg~1_combout\);

-- Location: LCCOMB_X10_Y20_N6
\stocker|dispense_pulse_count[0]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|dispense_pulse_count[0]~1_combout\ = ((!\stocker|dispense9_reg~1_combout\ & !\stocker|dispense_pulse_count\(0))) # (!\stocker|dispense_pulse_count[0]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \stocker|dispense9_reg~1_combout\,
	datac => \stocker|dispense_pulse_count\(0),
	datad => \stocker|dispense_pulse_count[0]~0_combout\,
	combout => \stocker|dispense_pulse_count[0]~1_combout\);

-- Location: FF_X10_Y20_N7
\stocker|dispense_pulse_count[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|dispense_pulse_count[0]~1_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|dispense_pulse_count\(0));

-- Location: LCCOMB_X10_Y20_N2
\stocker|dispense9_reg~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|dispense9_reg~0_combout\ = (\stocker|dispense_pulse_count\(0) & (!\stocker|dispense_pulse_count\(3) & (!\stocker|dispense_pulse_count\(2) & !\stocker|dispense_pulse_count\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|dispense_pulse_count\(0),
	datab => \stocker|dispense_pulse_count\(3),
	datac => \stocker|dispense_pulse_count\(2),
	datad => \stocker|dispense_pulse_count\(1),
	combout => \stocker|dispense9_reg~0_combout\);

-- Location: LCCOMB_X10_Y20_N26
\stocker|Selector9~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Selector9~1_combout\ = (!\stocker|process_0~0_combout\ & ((\stocker|Selector9~0_combout\) # ((!\stocker|dispense9_reg~0_combout\ & \stocker|dispense0_reg~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|Selector9~0_combout\,
	datab => \stocker|dispense9_reg~0_combout\,
	datac => \stocker|dispense0_reg~q\,
	datad => \stocker|process_0~0_combout\,
	combout => \stocker|Selector9~1_combout\);

-- Location: FF_X10_Y20_N27
\stocker|dispense0_reg\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|Selector9~1_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|dispense0_reg~q\);

-- Location: LCCOMB_X4_Y7_N18
\servo0_ctrl|enable_prev~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|enable_prev~feeder_combout\ = \stocker|dispense0_reg~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \stocker|dispense0_reg~q\,
	combout => \servo0_ctrl|enable_prev~feeder_combout\);

-- Location: FF_X4_Y7_N19
\servo0_ctrl|enable_prev\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|enable_prev~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|enable_prev~q\);

-- Location: LCCOMB_X4_Y7_N22
\servo0_ctrl|Selector0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Selector0~0_combout\ = (\servo0_ctrl|pwm_active~q\) # ((!\servo0_ctrl|enable_prev~q\ & \stocker|dispense0_reg~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|enable_prev~q\,
	datac => \stocker|dispense0_reg~q\,
	datad => \servo0_ctrl|pwm_active~q\,
	combout => \servo0_ctrl|Selector0~0_combout\);

-- Location: LCCOMB_X4_Y6_N28
\servo0_ctrl|hold_timer[0]~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|hold_timer[0]~21_combout\ = (\servo0_ctrl|pwm_active~q\ & \servo0_ctrl|LessThan0~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \servo0_ctrl|pwm_active~q\,
	datad => \servo0_ctrl|LessThan0~8_combout\,
	combout => \servo0_ctrl|hold_timer[0]~21_combout\);

-- Location: LCCOMB_X5_Y7_N6
\servo0_ctrl|Add0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~0_combout\ = \servo0_ctrl|hold_timer\(0) $ (VCC)
-- \servo0_ctrl|Add0~1\ = CARRY(\servo0_ctrl|hold_timer\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer\(0),
	datad => VCC,
	combout => \servo0_ctrl|Add0~0_combout\,
	cout => \servo0_ctrl|Add0~1\);

-- Location: LCCOMB_X4_Y7_N16
\servo0_ctrl|hold_timer[0]~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|hold_timer[0]~20_combout\ = (\servo0_ctrl|Selector0~1_combout\ & (\servo0_ctrl|hold_timer[0]~21_combout\ & ((\servo0_ctrl|Add0~0_combout\)))) # (!\servo0_ctrl|Selector0~1_combout\ & ((\servo0_ctrl|hold_timer\(0)) # 
-- ((\servo0_ctrl|hold_timer[0]~21_combout\ & \servo0_ctrl|Add0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|Selector0~1_combout\,
	datab => \servo0_ctrl|hold_timer[0]~21_combout\,
	datac => \servo0_ctrl|hold_timer\(0),
	datad => \servo0_ctrl|Add0~0_combout\,
	combout => \servo0_ctrl|hold_timer[0]~20_combout\);

-- Location: FF_X4_Y7_N17
\servo0_ctrl|hold_timer[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|hold_timer[0]~20_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(0));

-- Location: LCCOMB_X5_Y7_N8
\servo0_ctrl|Add0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~2_combout\ = (\servo0_ctrl|hold_timer\(1) & (\servo0_ctrl|Add0~1\ & VCC)) # (!\servo0_ctrl|hold_timer\(1) & (!\servo0_ctrl|Add0~1\))
-- \servo0_ctrl|Add0~3\ = CARRY((!\servo0_ctrl|hold_timer\(1) & !\servo0_ctrl|Add0~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer\(1),
	datad => VCC,
	cin => \servo0_ctrl|Add0~1\,
	combout => \servo0_ctrl|Add0~2_combout\,
	cout => \servo0_ctrl|Add0~3\);

-- Location: LCCOMB_X6_Y7_N4
\servo0_ctrl|hold_timer[1]~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|hold_timer[1]~19_combout\ = (\servo0_ctrl|Selector0~1_combout\ & (\servo0_ctrl|Add0~2_combout\ & ((\servo0_ctrl|hold_timer[0]~21_combout\)))) # (!\servo0_ctrl|Selector0~1_combout\ & ((\servo0_ctrl|hold_timer\(1)) # 
-- ((\servo0_ctrl|Add0~2_combout\ & \servo0_ctrl|hold_timer[0]~21_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|Selector0~1_combout\,
	datab => \servo0_ctrl|Add0~2_combout\,
	datac => \servo0_ctrl|hold_timer\(1),
	datad => \servo0_ctrl|hold_timer[0]~21_combout\,
	combout => \servo0_ctrl|hold_timer[1]~19_combout\);

-- Location: FF_X6_Y7_N5
\servo0_ctrl|hold_timer[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|hold_timer[1]~19_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(1));

-- Location: LCCOMB_X5_Y7_N10
\servo0_ctrl|Add0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~4_combout\ = (\servo0_ctrl|hold_timer\(2) & ((GND) # (!\servo0_ctrl|Add0~3\))) # (!\servo0_ctrl|hold_timer\(2) & (\servo0_ctrl|Add0~3\ $ (GND)))
-- \servo0_ctrl|Add0~5\ = CARRY((\servo0_ctrl|hold_timer\(2)) # (!\servo0_ctrl|Add0~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer\(2),
	datad => VCC,
	cin => \servo0_ctrl|Add0~3\,
	combout => \servo0_ctrl|Add0~4_combout\,
	cout => \servo0_ctrl|Add0~5\);

-- Location: LCCOMB_X4_Y7_N10
\servo0_ctrl|hold_timer[2]~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|hold_timer[2]~18_combout\ = (\servo0_ctrl|Selector0~1_combout\ & (\servo0_ctrl|Add0~4_combout\ & ((\servo0_ctrl|hold_timer[0]~21_combout\)))) # (!\servo0_ctrl|Selector0~1_combout\ & ((\servo0_ctrl|hold_timer\(2)) # 
-- ((\servo0_ctrl|Add0~4_combout\ & \servo0_ctrl|hold_timer[0]~21_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|Selector0~1_combout\,
	datab => \servo0_ctrl|Add0~4_combout\,
	datac => \servo0_ctrl|hold_timer\(2),
	datad => \servo0_ctrl|hold_timer[0]~21_combout\,
	combout => \servo0_ctrl|hold_timer[2]~18_combout\);

-- Location: FF_X4_Y7_N11
\servo0_ctrl|hold_timer[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|hold_timer[2]~18_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(2));

-- Location: LCCOMB_X5_Y7_N0
\servo0_ctrl|LessThan0~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|LessThan0~7_combout\ = (\servo0_ctrl|hold_timer\(2)) # ((\servo0_ctrl|hold_timer\(0)) # (\servo0_ctrl|hold_timer\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer\(2),
	datac => \servo0_ctrl|hold_timer\(0),
	datad => \servo0_ctrl|hold_timer\(1),
	combout => \servo0_ctrl|LessThan0~7_combout\);

-- Location: LCCOMB_X4_Y6_N8
\servo0_ctrl|Selector2~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Selector2~1_combout\ = (\servo0_ctrl|servo_state.HOLDING_180~q\ & !\servo0_ctrl|LessThan0~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \servo0_ctrl|servo_state.HOLDING_180~q\,
	datad => \servo0_ctrl|LessThan0~8_combout\,
	combout => \servo0_ctrl|Selector2~1_combout\);

-- Location: LCCOMB_X4_Y6_N22
\servo0_ctrl|hold_timer[7]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|hold_timer[7]~2_combout\ = ((!\servo0_ctrl|LessThan0~8_combout\ & ((\servo0_ctrl|servo_state.MOVING_TO_180~q\) # (\servo0_ctrl|servo_state.MOVING_TO_0~q\)))) # (!\servo0_ctrl|pwm_active~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|servo_state.MOVING_TO_180~q\,
	datab => \servo0_ctrl|pwm_active~q\,
	datac => \servo0_ctrl|servo_state.MOVING_TO_0~q\,
	datad => \servo0_ctrl|LessThan0~8_combout\,
	combout => \servo0_ctrl|hold_timer[7]~2_combout\);

-- Location: LCCOMB_X5_Y7_N12
\servo0_ctrl|Add0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~6_combout\ = (\servo0_ctrl|hold_timer\(3) & (\servo0_ctrl|Add0~5\ & VCC)) # (!\servo0_ctrl|hold_timer\(3) & (!\servo0_ctrl|Add0~5\))
-- \servo0_ctrl|Add0~7\ = CARRY((!\servo0_ctrl|hold_timer\(3) & !\servo0_ctrl|Add0~5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer\(3),
	datad => VCC,
	cin => \servo0_ctrl|Add0~5\,
	combout => \servo0_ctrl|Add0~6_combout\,
	cout => \servo0_ctrl|Add0~7\);

-- Location: LCCOMB_X6_Y6_N0
\servo0_ctrl|hold_timer[3]~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|hold_timer[3]~17_combout\ = (\servo0_ctrl|hold_timer[0]~21_combout\ & ((\servo0_ctrl|Add0~6_combout\) # ((\servo0_ctrl|hold_timer\(3) & !\servo0_ctrl|Selector0~1_combout\)))) # (!\servo0_ctrl|hold_timer[0]~21_combout\ & 
-- (((\servo0_ctrl|hold_timer\(3) & !\servo0_ctrl|Selector0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer[0]~21_combout\,
	datab => \servo0_ctrl|Add0~6_combout\,
	datac => \servo0_ctrl|hold_timer\(3),
	datad => \servo0_ctrl|Selector0~1_combout\,
	combout => \servo0_ctrl|hold_timer[3]~17_combout\);

-- Location: FF_X6_Y6_N1
\servo0_ctrl|hold_timer[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|hold_timer[3]~17_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(3));

-- Location: LCCOMB_X5_Y7_N14
\servo0_ctrl|Add0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~8_combout\ = (\servo0_ctrl|hold_timer\(4) & ((GND) # (!\servo0_ctrl|Add0~7\))) # (!\servo0_ctrl|hold_timer\(4) & (\servo0_ctrl|Add0~7\ $ (GND)))
-- \servo0_ctrl|Add0~9\ = CARRY((\servo0_ctrl|hold_timer\(4)) # (!\servo0_ctrl|Add0~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer\(4),
	datad => VCC,
	cin => \servo0_ctrl|Add0~7\,
	combout => \servo0_ctrl|Add0~8_combout\,
	cout => \servo0_ctrl|Add0~9\);

-- Location: LCCOMB_X6_Y6_N14
\servo0_ctrl|hold_timer[4]~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|hold_timer[4]~16_combout\ = (\servo0_ctrl|hold_timer[0]~21_combout\ & ((\servo0_ctrl|Add0~8_combout\) # ((\servo0_ctrl|hold_timer\(4) & !\servo0_ctrl|Selector0~1_combout\)))) # (!\servo0_ctrl|hold_timer[0]~21_combout\ & 
-- (((\servo0_ctrl|hold_timer\(4) & !\servo0_ctrl|Selector0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer[0]~21_combout\,
	datab => \servo0_ctrl|Add0~8_combout\,
	datac => \servo0_ctrl|hold_timer\(4),
	datad => \servo0_ctrl|Selector0~1_combout\,
	combout => \servo0_ctrl|hold_timer[4]~16_combout\);

-- Location: FF_X6_Y6_N15
\servo0_ctrl|hold_timer[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|hold_timer[4]~16_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(4));

-- Location: LCCOMB_X5_Y7_N16
\servo0_ctrl|Add0~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~10_combout\ = (\servo0_ctrl|hold_timer\(5) & (\servo0_ctrl|Add0~9\ & VCC)) # (!\servo0_ctrl|hold_timer\(5) & (!\servo0_ctrl|Add0~9\))
-- \servo0_ctrl|Add0~11\ = CARRY((!\servo0_ctrl|hold_timer\(5) & !\servo0_ctrl|Add0~9\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|hold_timer\(5),
	datad => VCC,
	cin => \servo0_ctrl|Add0~9\,
	combout => \servo0_ctrl|Add0~10_combout\,
	cout => \servo0_ctrl|Add0~11\);

-- Location: LCCOMB_X6_Y6_N8
\servo0_ctrl|hold_timer[5]~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|hold_timer[5]~15_combout\ = (\servo0_ctrl|hold_timer[0]~21_combout\ & ((\servo0_ctrl|Add0~10_combout\) # ((!\servo0_ctrl|Selector0~1_combout\ & \servo0_ctrl|hold_timer\(5))))) # (!\servo0_ctrl|hold_timer[0]~21_combout\ & 
-- (!\servo0_ctrl|Selector0~1_combout\ & (\servo0_ctrl|hold_timer\(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer[0]~21_combout\,
	datab => \servo0_ctrl|Selector0~1_combout\,
	datac => \servo0_ctrl|hold_timer\(5),
	datad => \servo0_ctrl|Add0~10_combout\,
	combout => \servo0_ctrl|hold_timer[5]~15_combout\);

-- Location: FF_X6_Y6_N9
\servo0_ctrl|hold_timer[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|hold_timer[5]~15_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(5));

-- Location: LCCOMB_X5_Y7_N18
\servo0_ctrl|Add0~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~12_combout\ = (\servo0_ctrl|hold_timer\(6) & ((GND) # (!\servo0_ctrl|Add0~11\))) # (!\servo0_ctrl|hold_timer\(6) & (\servo0_ctrl|Add0~11\ $ (GND)))
-- \servo0_ctrl|Add0~13\ = CARRY((\servo0_ctrl|hold_timer\(6)) # (!\servo0_ctrl|Add0~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|hold_timer\(6),
	datad => VCC,
	cin => \servo0_ctrl|Add0~11\,
	combout => \servo0_ctrl|Add0~12_combout\,
	cout => \servo0_ctrl|Add0~13\);

-- Location: LCCOMB_X5_Y7_N2
\servo0_ctrl|hold_timer[6]~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|hold_timer[6]~14_combout\ = (\servo0_ctrl|Add0~12_combout\ & ((\servo0_ctrl|hold_timer[0]~21_combout\) # ((\servo0_ctrl|hold_timer\(6) & !\servo0_ctrl|Selector0~1_combout\)))) # (!\servo0_ctrl|Add0~12_combout\ & (((\servo0_ctrl|hold_timer\(6) 
-- & !\servo0_ctrl|Selector0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|Add0~12_combout\,
	datab => \servo0_ctrl|hold_timer[0]~21_combout\,
	datac => \servo0_ctrl|hold_timer\(6),
	datad => \servo0_ctrl|Selector0~1_combout\,
	combout => \servo0_ctrl|hold_timer[6]~14_combout\);

-- Location: FF_X5_Y7_N3
\servo0_ctrl|hold_timer[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|hold_timer[6]~14_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(6));

-- Location: LCCOMB_X5_Y7_N20
\servo0_ctrl|Add0~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~14_combout\ = (\servo0_ctrl|hold_timer\(7) & (\servo0_ctrl|Add0~13\ & VCC)) # (!\servo0_ctrl|hold_timer\(7) & (!\servo0_ctrl|Add0~13\))
-- \servo0_ctrl|Add0~15\ = CARRY((!\servo0_ctrl|hold_timer\(7) & !\servo0_ctrl|Add0~13\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer\(7),
	datad => VCC,
	cin => \servo0_ctrl|Add0~13\,
	combout => \servo0_ctrl|Add0~14_combout\,
	cout => \servo0_ctrl|Add0~15\);

-- Location: LCCOMB_X4_Y6_N10
\servo0_ctrl|Selector27~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Selector27~0_combout\ = (!\servo0_ctrl|Selector2~1_combout\ & ((\servo0_ctrl|hold_timer[7]~2_combout\ & ((\servo0_ctrl|pwm_active~q\))) # (!\servo0_ctrl|hold_timer[7]~2_combout\ & (\servo0_ctrl|Add0~14_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|Add0~14_combout\,
	datab => \servo0_ctrl|pwm_active~q\,
	datac => \servo0_ctrl|hold_timer[7]~2_combout\,
	datad => \servo0_ctrl|Selector2~1_combout\,
	combout => \servo0_ctrl|Selector27~0_combout\);

-- Location: FF_X4_Y6_N11
\servo0_ctrl|hold_timer[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|Selector27~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \servo0_ctrl|Selector0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(7));

-- Location: LCCOMB_X5_Y7_N22
\servo0_ctrl|Add0~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~16_combout\ = (\servo0_ctrl|hold_timer\(8) & ((GND) # (!\servo0_ctrl|Add0~15\))) # (!\servo0_ctrl|hold_timer\(8) & (\servo0_ctrl|Add0~15\ $ (GND)))
-- \servo0_ctrl|Add0~17\ = CARRY((\servo0_ctrl|hold_timer\(8)) # (!\servo0_ctrl|Add0~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|hold_timer\(8),
	datad => VCC,
	cin => \servo0_ctrl|Add0~15\,
	combout => \servo0_ctrl|Add0~16_combout\,
	cout => \servo0_ctrl|Add0~17\);

-- Location: LCCOMB_X4_Y6_N20
\servo0_ctrl|Selector26~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Selector26~0_combout\ = (\servo0_ctrl|Selector2~1_combout\) # ((\servo0_ctrl|hold_timer[7]~2_combout\ & (!\servo0_ctrl|pwm_active~q\)) # (!\servo0_ctrl|hold_timer[7]~2_combout\ & ((\servo0_ctrl|Add0~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111110111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|Selector2~1_combout\,
	datab => \servo0_ctrl|pwm_active~q\,
	datac => \servo0_ctrl|hold_timer[7]~2_combout\,
	datad => \servo0_ctrl|Add0~16_combout\,
	combout => \servo0_ctrl|Selector26~0_combout\);

-- Location: FF_X4_Y6_N21
\servo0_ctrl|hold_timer[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|Selector26~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \servo0_ctrl|Selector0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(8));

-- Location: LCCOMB_X5_Y7_N24
\servo0_ctrl|Add0~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~18_combout\ = (\servo0_ctrl|hold_timer\(9) & (\servo0_ctrl|Add0~17\ & VCC)) # (!\servo0_ctrl|hold_timer\(9) & (!\servo0_ctrl|Add0~17\))
-- \servo0_ctrl|Add0~19\ = CARRY((!\servo0_ctrl|hold_timer\(9) & !\servo0_ctrl|Add0~17\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer\(9),
	datad => VCC,
	cin => \servo0_ctrl|Add0~17\,
	combout => \servo0_ctrl|Add0~18_combout\,
	cout => \servo0_ctrl|Add0~19\);

-- Location: LCCOMB_X4_Y7_N12
\servo0_ctrl|hold_timer[9]~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|hold_timer[9]~13_combout\ = (\servo0_ctrl|Selector0~1_combout\ & (\servo0_ctrl|hold_timer[0]~21_combout\ & ((\servo0_ctrl|Add0~18_combout\)))) # (!\servo0_ctrl|Selector0~1_combout\ & ((\servo0_ctrl|hold_timer\(9)) # 
-- ((\servo0_ctrl|hold_timer[0]~21_combout\ & \servo0_ctrl|Add0~18_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|Selector0~1_combout\,
	datab => \servo0_ctrl|hold_timer[0]~21_combout\,
	datac => \servo0_ctrl|hold_timer\(9),
	datad => \servo0_ctrl|Add0~18_combout\,
	combout => \servo0_ctrl|hold_timer[9]~13_combout\);

-- Location: FF_X4_Y7_N13
\servo0_ctrl|hold_timer[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|hold_timer[9]~13_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(9));

-- Location: LCCOMB_X5_Y7_N26
\servo0_ctrl|Add0~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~20_combout\ = (\servo0_ctrl|hold_timer\(10) & ((GND) # (!\servo0_ctrl|Add0~19\))) # (!\servo0_ctrl|hold_timer\(10) & (\servo0_ctrl|Add0~19\ $ (GND)))
-- \servo0_ctrl|Add0~21\ = CARRY((\servo0_ctrl|hold_timer\(10)) # (!\servo0_ctrl|Add0~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer\(10),
	datad => VCC,
	cin => \servo0_ctrl|Add0~19\,
	combout => \servo0_ctrl|Add0~20_combout\,
	cout => \servo0_ctrl|Add0~21\);

-- Location: LCCOMB_X4_Y7_N26
\servo0_ctrl|hold_timer[10]~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|hold_timer[10]~12_combout\ = (\servo0_ctrl|Selector0~1_combout\ & (\servo0_ctrl|hold_timer[0]~21_combout\ & ((\servo0_ctrl|Add0~20_combout\)))) # (!\servo0_ctrl|Selector0~1_combout\ & ((\servo0_ctrl|hold_timer\(10)) # 
-- ((\servo0_ctrl|hold_timer[0]~21_combout\ & \servo0_ctrl|Add0~20_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|Selector0~1_combout\,
	datab => \servo0_ctrl|hold_timer[0]~21_combout\,
	datac => \servo0_ctrl|hold_timer\(10),
	datad => \servo0_ctrl|Add0~20_combout\,
	combout => \servo0_ctrl|hold_timer[10]~12_combout\);

-- Location: FF_X4_Y7_N27
\servo0_ctrl|hold_timer[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|hold_timer[10]~12_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(10));

-- Location: LCCOMB_X5_Y7_N4
\servo0_ctrl|LessThan0~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|LessThan0~5_combout\ = (\servo0_ctrl|hold_timer\(9)) # ((\servo0_ctrl|hold_timer\(8)) # ((\servo0_ctrl|hold_timer\(10)) # (\servo0_ctrl|hold_timer\(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer\(9),
	datab => \servo0_ctrl|hold_timer\(8),
	datac => \servo0_ctrl|hold_timer\(10),
	datad => \servo0_ctrl|hold_timer\(7),
	combout => \servo0_ctrl|LessThan0~5_combout\);

-- Location: LCCOMB_X4_Y6_N30
\servo0_ctrl|hold_timer[22]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|hold_timer[22]~3_combout\ = ((!\servo0_ctrl|servo_state.HOLDING_0~q\ & !\servo0_ctrl|LessThan0~8_combout\)) # (!\servo0_ctrl|pwm_active~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|pwm_active~q\,
	datac => \servo0_ctrl|servo_state.HOLDING_0~q\,
	datad => \servo0_ctrl|LessThan0~8_combout\,
	combout => \servo0_ctrl|hold_timer[22]~3_combout\);

-- Location: LCCOMB_X5_Y7_N28
\servo0_ctrl|Add0~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~22_combout\ = (\servo0_ctrl|hold_timer\(11) & (\servo0_ctrl|Add0~21\ & VCC)) # (!\servo0_ctrl|hold_timer\(11) & (!\servo0_ctrl|Add0~21\))
-- \servo0_ctrl|Add0~23\ = CARRY((!\servo0_ctrl|hold_timer\(11) & !\servo0_ctrl|Add0~21\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|hold_timer\(11),
	datad => VCC,
	cin => \servo0_ctrl|Add0~21\,
	combout => \servo0_ctrl|Add0~22_combout\,
	cout => \servo0_ctrl|Add0~23\);

-- Location: LCCOMB_X6_Y6_N12
\servo0_ctrl|hold_timer[11]~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|hold_timer[11]~11_combout\ = (\servo0_ctrl|hold_timer[0]~21_combout\ & ((\servo0_ctrl|Add0~22_combout\) # ((!\servo0_ctrl|Selector0~1_combout\ & \servo0_ctrl|hold_timer\(11))))) # (!\servo0_ctrl|hold_timer[0]~21_combout\ & 
-- (!\servo0_ctrl|Selector0~1_combout\ & (\servo0_ctrl|hold_timer\(11))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer[0]~21_combout\,
	datab => \servo0_ctrl|Selector0~1_combout\,
	datac => \servo0_ctrl|hold_timer\(11),
	datad => \servo0_ctrl|Add0~22_combout\,
	combout => \servo0_ctrl|hold_timer[11]~11_combout\);

-- Location: FF_X6_Y6_N13
\servo0_ctrl|hold_timer[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|hold_timer[11]~11_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(11));

-- Location: LCCOMB_X5_Y7_N30
\servo0_ctrl|Add0~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~24_combout\ = (\servo0_ctrl|hold_timer\(12) & ((GND) # (!\servo0_ctrl|Add0~23\))) # (!\servo0_ctrl|hold_timer\(12) & (\servo0_ctrl|Add0~23\ $ (GND)))
-- \servo0_ctrl|Add0~25\ = CARRY((\servo0_ctrl|hold_timer\(12)) # (!\servo0_ctrl|Add0~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|hold_timer\(12),
	datad => VCC,
	cin => \servo0_ctrl|Add0~23\,
	combout => \servo0_ctrl|Add0~24_combout\,
	cout => \servo0_ctrl|Add0~25\);

-- Location: LCCOMB_X4_Y6_N24
\servo0_ctrl|Selector22~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Selector22~0_combout\ = (!\servo0_ctrl|Selector2~1_combout\ & ((\servo0_ctrl|hold_timer[7]~2_combout\ & (\servo0_ctrl|pwm_active~q\)) # (!\servo0_ctrl|hold_timer[7]~2_combout\ & ((\servo0_ctrl|Add0~24_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer[7]~2_combout\,
	datab => \servo0_ctrl|pwm_active~q\,
	datac => \servo0_ctrl|Add0~24_combout\,
	datad => \servo0_ctrl|Selector2~1_combout\,
	combout => \servo0_ctrl|Selector22~0_combout\);

-- Location: FF_X4_Y6_N25
\servo0_ctrl|hold_timer[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|Selector22~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \servo0_ctrl|Selector0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(12));

-- Location: LCCOMB_X5_Y6_N0
\servo0_ctrl|Add0~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~26_combout\ = (\servo0_ctrl|hold_timer\(13) & (\servo0_ctrl|Add0~25\ & VCC)) # (!\servo0_ctrl|hold_timer\(13) & (!\servo0_ctrl|Add0~25\))
-- \servo0_ctrl|Add0~27\ = CARRY((!\servo0_ctrl|hold_timer\(13) & !\servo0_ctrl|Add0~25\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer\(13),
	datad => VCC,
	cin => \servo0_ctrl|Add0~25\,
	combout => \servo0_ctrl|Add0~26_combout\,
	cout => \servo0_ctrl|Add0~27\);

-- Location: LCCOMB_X6_Y6_N30
\servo0_ctrl|hold_timer[13]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|hold_timer[13]~10_combout\ = (\servo0_ctrl|Selector0~1_combout\ & ((\servo0_ctrl|Add0~26_combout\) # ((\servo0_ctrl|hold_timer[22]~3_combout\)))) # (!\servo0_ctrl|Selector0~1_combout\ & (((\servo0_ctrl|hold_timer\(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|Add0~26_combout\,
	datab => \servo0_ctrl|Selector0~1_combout\,
	datac => \servo0_ctrl|hold_timer\(13),
	datad => \servo0_ctrl|hold_timer[22]~3_combout\,
	combout => \servo0_ctrl|hold_timer[13]~10_combout\);

-- Location: FF_X6_Y6_N31
\servo0_ctrl|hold_timer[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|hold_timer[13]~10_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(13));

-- Location: LCCOMB_X5_Y6_N2
\servo0_ctrl|Add0~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~28_combout\ = (\servo0_ctrl|hold_timer\(14) & ((GND) # (!\servo0_ctrl|Add0~27\))) # (!\servo0_ctrl|hold_timer\(14) & (\servo0_ctrl|Add0~27\ $ (GND)))
-- \servo0_ctrl|Add0~29\ = CARRY((\servo0_ctrl|hold_timer\(14)) # (!\servo0_ctrl|Add0~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|hold_timer\(14),
	datad => VCC,
	cin => \servo0_ctrl|Add0~27\,
	combout => \servo0_ctrl|Add0~28_combout\,
	cout => \servo0_ctrl|Add0~29\);

-- Location: LCCOMB_X6_Y6_N28
\servo0_ctrl|hold_timer[14]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|hold_timer[14]~9_combout\ = (\servo0_ctrl|Selector0~1_combout\ & ((\servo0_ctrl|hold_timer[22]~3_combout\) # ((\servo0_ctrl|Add0~28_combout\)))) # (!\servo0_ctrl|Selector0~1_combout\ & (((\servo0_ctrl|hold_timer\(14)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer[22]~3_combout\,
	datab => \servo0_ctrl|Selector0~1_combout\,
	datac => \servo0_ctrl|hold_timer\(14),
	datad => \servo0_ctrl|Add0~28_combout\,
	combout => \servo0_ctrl|hold_timer[14]~9_combout\);

-- Location: FF_X6_Y6_N29
\servo0_ctrl|hold_timer[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|hold_timer[14]~9_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(14));

-- Location: LCCOMB_X5_Y6_N4
\servo0_ctrl|Add0~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~30_combout\ = (\servo0_ctrl|hold_timer\(15) & (\servo0_ctrl|Add0~29\ & VCC)) # (!\servo0_ctrl|hold_timer\(15) & (!\servo0_ctrl|Add0~29\))
-- \servo0_ctrl|Add0~31\ = CARRY((!\servo0_ctrl|hold_timer\(15) & !\servo0_ctrl|Add0~29\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|hold_timer\(15),
	datad => VCC,
	cin => \servo0_ctrl|Add0~29\,
	combout => \servo0_ctrl|Add0~30_combout\,
	cout => \servo0_ctrl|Add0~31\);

-- Location: LCCOMB_X6_Y6_N22
\servo0_ctrl|hold_timer[15]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|hold_timer[15]~8_combout\ = (\servo0_ctrl|Selector0~1_combout\ & ((\servo0_ctrl|hold_timer[22]~3_combout\) # ((\servo0_ctrl|Add0~30_combout\)))) # (!\servo0_ctrl|Selector0~1_combout\ & (((\servo0_ctrl|hold_timer\(15)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer[22]~3_combout\,
	datab => \servo0_ctrl|Add0~30_combout\,
	datac => \servo0_ctrl|hold_timer\(15),
	datad => \servo0_ctrl|Selector0~1_combout\,
	combout => \servo0_ctrl|hold_timer[15]~8_combout\);

-- Location: FF_X6_Y6_N23
\servo0_ctrl|hold_timer[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|hold_timer[15]~8_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(15));

-- Location: LCCOMB_X5_Y6_N6
\servo0_ctrl|Add0~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~32_combout\ = (\servo0_ctrl|hold_timer\(16) & ((GND) # (!\servo0_ctrl|Add0~31\))) # (!\servo0_ctrl|hold_timer\(16) & (\servo0_ctrl|Add0~31\ $ (GND)))
-- \servo0_ctrl|Add0~33\ = CARRY((\servo0_ctrl|hold_timer\(16)) # (!\servo0_ctrl|Add0~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer\(16),
	datad => VCC,
	cin => \servo0_ctrl|Add0~31\,
	combout => \servo0_ctrl|Add0~32_combout\,
	cout => \servo0_ctrl|Add0~33\);

-- Location: LCCOMB_X4_Y6_N12
\servo0_ctrl|Selector18~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Selector18~0_combout\ = (\servo0_ctrl|Selector2~1_combout\) # ((\servo0_ctrl|hold_timer[7]~2_combout\ & (!\servo0_ctrl|pwm_active~q\)) # (!\servo0_ctrl|hold_timer[7]~2_combout\ & ((\servo0_ctrl|Add0~32_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011111110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer[7]~2_combout\,
	datab => \servo0_ctrl|pwm_active~q\,
	datac => \servo0_ctrl|Selector2~1_combout\,
	datad => \servo0_ctrl|Add0~32_combout\,
	combout => \servo0_ctrl|Selector18~0_combout\);

-- Location: FF_X4_Y6_N13
\servo0_ctrl|hold_timer[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|Selector18~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \servo0_ctrl|Selector0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(16));

-- Location: LCCOMB_X5_Y6_N8
\servo0_ctrl|Add0~34\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~34_combout\ = (\servo0_ctrl|hold_timer\(17) & (\servo0_ctrl|Add0~33\ & VCC)) # (!\servo0_ctrl|hold_timer\(17) & (!\servo0_ctrl|Add0~33\))
-- \servo0_ctrl|Add0~35\ = CARRY((!\servo0_ctrl|hold_timer\(17) & !\servo0_ctrl|Add0~33\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|hold_timer\(17),
	datad => VCC,
	cin => \servo0_ctrl|Add0~33\,
	combout => \servo0_ctrl|Add0~34_combout\,
	cout => \servo0_ctrl|Add0~35\);

-- Location: LCCOMB_X4_Y6_N4
\servo0_ctrl|Selector17~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Selector17~0_combout\ = (!\servo0_ctrl|Selector2~1_combout\ & ((\servo0_ctrl|hold_timer[7]~2_combout\ & (\servo0_ctrl|pwm_active~q\)) # (!\servo0_ctrl|hold_timer[7]~2_combout\ & ((\servo0_ctrl|Add0~34_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer[7]~2_combout\,
	datab => \servo0_ctrl|pwm_active~q\,
	datac => \servo0_ctrl|Add0~34_combout\,
	datad => \servo0_ctrl|Selector2~1_combout\,
	combout => \servo0_ctrl|Selector17~0_combout\);

-- Location: FF_X4_Y6_N5
\servo0_ctrl|hold_timer[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|Selector17~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \servo0_ctrl|Selector0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(17));

-- Location: LCCOMB_X5_Y6_N10
\servo0_ctrl|Add0~36\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~36_combout\ = (\servo0_ctrl|hold_timer\(18) & ((GND) # (!\servo0_ctrl|Add0~35\))) # (!\servo0_ctrl|hold_timer\(18) & (\servo0_ctrl|Add0~35\ $ (GND)))
-- \servo0_ctrl|Add0~37\ = CARRY((\servo0_ctrl|hold_timer\(18)) # (!\servo0_ctrl|Add0~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|hold_timer\(18),
	datad => VCC,
	cin => \servo0_ctrl|Add0~35\,
	combout => \servo0_ctrl|Add0~36_combout\,
	cout => \servo0_ctrl|Add0~37\);

-- Location: LCCOMB_X4_Y6_N16
\servo0_ctrl|Selector16~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Selector16~0_combout\ = (\servo0_ctrl|Selector2~1_combout\) # ((\servo0_ctrl|hold_timer[7]~2_combout\ & (!\servo0_ctrl|pwm_active~q\)) # (!\servo0_ctrl|hold_timer[7]~2_combout\ & ((\servo0_ctrl|Add0~36_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111101110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer[7]~2_combout\,
	datab => \servo0_ctrl|pwm_active~q\,
	datac => \servo0_ctrl|Add0~36_combout\,
	datad => \servo0_ctrl|Selector2~1_combout\,
	combout => \servo0_ctrl|Selector16~0_combout\);

-- Location: FF_X4_Y6_N17
\servo0_ctrl|hold_timer[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|Selector16~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \servo0_ctrl|Selector0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(18));

-- Location: LCCOMB_X5_Y6_N12
\servo0_ctrl|Add0~38\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~38_combout\ = (\servo0_ctrl|hold_timer\(19) & (\servo0_ctrl|Add0~37\ & VCC)) # (!\servo0_ctrl|hold_timer\(19) & (!\servo0_ctrl|Add0~37\))
-- \servo0_ctrl|Add0~39\ = CARRY((!\servo0_ctrl|hold_timer\(19) & !\servo0_ctrl|Add0~37\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer\(19),
	datad => VCC,
	cin => \servo0_ctrl|Add0~37\,
	combout => \servo0_ctrl|Add0~38_combout\,
	cout => \servo0_ctrl|Add0~39\);

-- Location: LCCOMB_X4_Y6_N26
\servo0_ctrl|Selector15~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Selector15~0_combout\ = (!\servo0_ctrl|Selector2~1_combout\ & ((\servo0_ctrl|hold_timer[7]~2_combout\ & (\servo0_ctrl|pwm_active~q\)) # (!\servo0_ctrl|hold_timer[7]~2_combout\ & ((\servo0_ctrl|Add0~38_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer[7]~2_combout\,
	datab => \servo0_ctrl|pwm_active~q\,
	datac => \servo0_ctrl|Add0~38_combout\,
	datad => \servo0_ctrl|Selector2~1_combout\,
	combout => \servo0_ctrl|Selector15~0_combout\);

-- Location: FF_X4_Y6_N27
\servo0_ctrl|hold_timer[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|Selector15~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \servo0_ctrl|Selector0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(19));

-- Location: LCCOMB_X5_Y6_N14
\servo0_ctrl|Add0~40\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~40_combout\ = (\servo0_ctrl|hold_timer\(20) & ((GND) # (!\servo0_ctrl|Add0~39\))) # (!\servo0_ctrl|hold_timer\(20) & (\servo0_ctrl|Add0~39\ $ (GND)))
-- \servo0_ctrl|Add0~41\ = CARRY((\servo0_ctrl|hold_timer\(20)) # (!\servo0_ctrl|Add0~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|hold_timer\(20),
	datad => VCC,
	cin => \servo0_ctrl|Add0~39\,
	combout => \servo0_ctrl|Add0~40_combout\,
	cout => \servo0_ctrl|Add0~41\);

-- Location: LCCOMB_X6_Y6_N18
\servo0_ctrl|hold_timer[20]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|hold_timer[20]~7_combout\ = (\servo0_ctrl|Selector0~1_combout\ & ((\servo0_ctrl|hold_timer[22]~3_combout\) # ((\servo0_ctrl|Add0~40_combout\)))) # (!\servo0_ctrl|Selector0~1_combout\ & (((\servo0_ctrl|hold_timer\(20)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer[22]~3_combout\,
	datab => \servo0_ctrl|Selector0~1_combout\,
	datac => \servo0_ctrl|hold_timer\(20),
	datad => \servo0_ctrl|Add0~40_combout\,
	combout => \servo0_ctrl|hold_timer[20]~7_combout\);

-- Location: FF_X6_Y6_N19
\servo0_ctrl|hold_timer[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|hold_timer[20]~7_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(20));

-- Location: LCCOMB_X5_Y6_N16
\servo0_ctrl|Add0~42\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~42_combout\ = (\servo0_ctrl|hold_timer\(21) & (\servo0_ctrl|Add0~41\ & VCC)) # (!\servo0_ctrl|hold_timer\(21) & (!\servo0_ctrl|Add0~41\))
-- \servo0_ctrl|Add0~43\ = CARRY((!\servo0_ctrl|hold_timer\(21) & !\servo0_ctrl|Add0~41\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer\(21),
	datad => VCC,
	cin => \servo0_ctrl|Add0~41\,
	combout => \servo0_ctrl|Add0~42_combout\,
	cout => \servo0_ctrl|Add0~43\);

-- Location: LCCOMB_X6_Y6_N4
\servo0_ctrl|hold_timer[21]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|hold_timer[21]~6_combout\ = (\servo0_ctrl|Selector0~1_combout\ & ((\servo0_ctrl|Add0~42_combout\) # ((\servo0_ctrl|hold_timer[22]~3_combout\)))) # (!\servo0_ctrl|Selector0~1_combout\ & (((\servo0_ctrl|hold_timer\(21)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|Add0~42_combout\,
	datab => \servo0_ctrl|Selector0~1_combout\,
	datac => \servo0_ctrl|hold_timer\(21),
	datad => \servo0_ctrl|hold_timer[22]~3_combout\,
	combout => \servo0_ctrl|hold_timer[21]~6_combout\);

-- Location: FF_X6_Y6_N5
\servo0_ctrl|hold_timer[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|hold_timer[21]~6_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(21));

-- Location: LCCOMB_X5_Y6_N18
\servo0_ctrl|Add0~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~44_combout\ = (\servo0_ctrl|hold_timer\(22) & ((GND) # (!\servo0_ctrl|Add0~43\))) # (!\servo0_ctrl|hold_timer\(22) & (\servo0_ctrl|Add0~43\ $ (GND)))
-- \servo0_ctrl|Add0~45\ = CARRY((\servo0_ctrl|hold_timer\(22)) # (!\servo0_ctrl|Add0~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer\(22),
	datad => VCC,
	cin => \servo0_ctrl|Add0~43\,
	combout => \servo0_ctrl|Add0~44_combout\,
	cout => \servo0_ctrl|Add0~45\);

-- Location: LCCOMB_X6_Y6_N2
\servo0_ctrl|hold_timer[22]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|hold_timer[22]~5_combout\ = (\servo0_ctrl|Selector0~1_combout\ & ((\servo0_ctrl|hold_timer[22]~3_combout\) # ((\servo0_ctrl|Add0~44_combout\)))) # (!\servo0_ctrl|Selector0~1_combout\ & (((\servo0_ctrl|hold_timer\(22)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer[22]~3_combout\,
	datab => \servo0_ctrl|Selector0~1_combout\,
	datac => \servo0_ctrl|hold_timer\(22),
	datad => \servo0_ctrl|Add0~44_combout\,
	combout => \servo0_ctrl|hold_timer[22]~5_combout\);

-- Location: FF_X6_Y6_N3
\servo0_ctrl|hold_timer[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|hold_timer[22]~5_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(22));

-- Location: LCCOMB_X5_Y6_N20
\servo0_ctrl|Add0~46\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~46_combout\ = (\servo0_ctrl|hold_timer\(23) & (\servo0_ctrl|Add0~45\ & VCC)) # (!\servo0_ctrl|hold_timer\(23) & (!\servo0_ctrl|Add0~45\))
-- \servo0_ctrl|Add0~47\ = CARRY((!\servo0_ctrl|hold_timer\(23) & !\servo0_ctrl|Add0~45\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|hold_timer\(23),
	datad => VCC,
	cin => \servo0_ctrl|Add0~45\,
	combout => \servo0_ctrl|Add0~46_combout\,
	cout => \servo0_ctrl|Add0~47\);

-- Location: LCCOMB_X6_Y6_N20
\servo0_ctrl|hold_timer[23]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|hold_timer[23]~4_combout\ = (\servo0_ctrl|Selector0~1_combout\ & ((\servo0_ctrl|hold_timer[22]~3_combout\) # ((\servo0_ctrl|Add0~46_combout\)))) # (!\servo0_ctrl|Selector0~1_combout\ & (((\servo0_ctrl|hold_timer\(23)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer[22]~3_combout\,
	datab => \servo0_ctrl|Selector0~1_combout\,
	datac => \servo0_ctrl|hold_timer\(23),
	datad => \servo0_ctrl|Add0~46_combout\,
	combout => \servo0_ctrl|hold_timer[23]~4_combout\);

-- Location: FF_X6_Y6_N21
\servo0_ctrl|hold_timer[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|hold_timer[23]~4_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(23));

-- Location: LCCOMB_X5_Y6_N22
\servo0_ctrl|Add0~48\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~48_combout\ = (\servo0_ctrl|hold_timer\(24) & ((GND) # (!\servo0_ctrl|Add0~47\))) # (!\servo0_ctrl|hold_timer\(24) & (\servo0_ctrl|Add0~47\ $ (GND)))
-- \servo0_ctrl|Add0~49\ = CARRY((\servo0_ctrl|hold_timer\(24)) # (!\servo0_ctrl|Add0~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer\(24),
	datad => VCC,
	cin => \servo0_ctrl|Add0~47\,
	combout => \servo0_ctrl|Add0~48_combout\,
	cout => \servo0_ctrl|Add0~49\);

-- Location: LCCOMB_X4_Y6_N6
\servo0_ctrl|Selector10~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Selector10~0_combout\ = (\servo0_ctrl|Selector2~1_combout\) # ((\servo0_ctrl|hold_timer[7]~2_combout\ & (!\servo0_ctrl|pwm_active~q\)) # (!\servo0_ctrl|hold_timer[7]~2_combout\ & ((\servo0_ctrl|Add0~48_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011111110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer[7]~2_combout\,
	datab => \servo0_ctrl|pwm_active~q\,
	datac => \servo0_ctrl|Selector2~1_combout\,
	datad => \servo0_ctrl|Add0~48_combout\,
	combout => \servo0_ctrl|Selector10~0_combout\);

-- Location: FF_X4_Y6_N7
\servo0_ctrl|hold_timer[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|Selector10~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \servo0_ctrl|Selector0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(24));

-- Location: LCCOMB_X5_Y6_N24
\servo0_ctrl|Add0~50\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~50_combout\ = (\servo0_ctrl|hold_timer\(25) & (\servo0_ctrl|Add0~49\ & VCC)) # (!\servo0_ctrl|hold_timer\(25) & (!\servo0_ctrl|Add0~49\))
-- \servo0_ctrl|Add0~51\ = CARRY((!\servo0_ctrl|hold_timer\(25) & !\servo0_ctrl|Add0~49\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|hold_timer\(25),
	datad => VCC,
	cin => \servo0_ctrl|Add0~49\,
	combout => \servo0_ctrl|Add0~50_combout\,
	cout => \servo0_ctrl|Add0~51\);

-- Location: LCCOMB_X4_Y6_N18
\servo0_ctrl|Selector9~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Selector9~0_combout\ = (!\servo0_ctrl|Selector2~1_combout\ & ((\servo0_ctrl|hold_timer[7]~2_combout\ & (\servo0_ctrl|pwm_active~q\)) # (!\servo0_ctrl|hold_timer[7]~2_combout\ & ((\servo0_ctrl|Add0~50_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|Selector2~1_combout\,
	datab => \servo0_ctrl|pwm_active~q\,
	datac => \servo0_ctrl|hold_timer[7]~2_combout\,
	datad => \servo0_ctrl|Add0~50_combout\,
	combout => \servo0_ctrl|Selector9~0_combout\);

-- Location: FF_X4_Y6_N19
\servo0_ctrl|hold_timer[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|Selector9~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \servo0_ctrl|Selector0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(25));

-- Location: LCCOMB_X5_Y6_N26
\servo0_ctrl|Add0~52\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Add0~52_combout\ = \servo0_ctrl|Add0~51\ $ (\servo0_ctrl|hold_timer\(26))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \servo0_ctrl|hold_timer\(26),
	cin => \servo0_ctrl|Add0~51\,
	combout => \servo0_ctrl|Add0~52_combout\);

-- Location: LCCOMB_X4_Y6_N14
\servo0_ctrl|Selector8~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Selector8~0_combout\ = (\servo0_ctrl|Selector2~1_combout\) # ((\servo0_ctrl|hold_timer[7]~2_combout\ & ((!\servo0_ctrl|pwm_active~q\))) # (!\servo0_ctrl|hold_timer[7]~2_combout\ & (\servo0_ctrl|Add0~52_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|Add0~52_combout\,
	datab => \servo0_ctrl|pwm_active~q\,
	datac => \servo0_ctrl|hold_timer[7]~2_combout\,
	datad => \servo0_ctrl|Selector2~1_combout\,
	combout => \servo0_ctrl|Selector8~0_combout\);

-- Location: FF_X4_Y6_N15
\servo0_ctrl|hold_timer[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|Selector8~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \servo0_ctrl|Selector0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|hold_timer\(26));

-- Location: LCCOMB_X4_Y6_N2
\servo0_ctrl|LessThan0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|LessThan0~0_combout\ = (\servo0_ctrl|hold_timer\(23)) # ((\servo0_ctrl|hold_timer\(25)) # ((\servo0_ctrl|hold_timer\(26)) # (\servo0_ctrl|hold_timer\(24))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer\(23),
	datab => \servo0_ctrl|hold_timer\(25),
	datac => \servo0_ctrl|hold_timer\(26),
	datad => \servo0_ctrl|hold_timer\(24),
	combout => \servo0_ctrl|LessThan0~0_combout\);

-- Location: LCCOMB_X5_Y6_N28
\servo0_ctrl|LessThan0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|LessThan0~2_combout\ = (\servo0_ctrl|hold_timer\(16)) # ((\servo0_ctrl|hold_timer\(15)) # ((\servo0_ctrl|hold_timer\(17)) # (\servo0_ctrl|hold_timer\(18))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer\(16),
	datab => \servo0_ctrl|hold_timer\(15),
	datac => \servo0_ctrl|hold_timer\(17),
	datad => \servo0_ctrl|hold_timer\(18),
	combout => \servo0_ctrl|LessThan0~2_combout\);

-- Location: LCCOMB_X6_Y6_N10
\servo0_ctrl|LessThan0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|LessThan0~3_combout\ = (\servo0_ctrl|hold_timer\(12)) # ((\servo0_ctrl|hold_timer\(14)) # ((\servo0_ctrl|hold_timer\(13)) # (\servo0_ctrl|hold_timer\(11))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer\(12),
	datab => \servo0_ctrl|hold_timer\(14),
	datac => \servo0_ctrl|hold_timer\(13),
	datad => \servo0_ctrl|hold_timer\(11),
	combout => \servo0_ctrl|LessThan0~3_combout\);

-- Location: LCCOMB_X6_Y6_N24
\servo0_ctrl|LessThan0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|LessThan0~1_combout\ = (\servo0_ctrl|hold_timer\(19)) # ((\servo0_ctrl|hold_timer\(20)) # ((\servo0_ctrl|hold_timer\(21)) # (\servo0_ctrl|hold_timer\(22))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer\(19),
	datab => \servo0_ctrl|hold_timer\(20),
	datac => \servo0_ctrl|hold_timer\(21),
	datad => \servo0_ctrl|hold_timer\(22),
	combout => \servo0_ctrl|LessThan0~1_combout\);

-- Location: LCCOMB_X5_Y6_N30
\servo0_ctrl|LessThan0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|LessThan0~4_combout\ = (\servo0_ctrl|LessThan0~0_combout\) # ((\servo0_ctrl|LessThan0~2_combout\) # ((\servo0_ctrl|LessThan0~3_combout\) # (\servo0_ctrl|LessThan0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|LessThan0~0_combout\,
	datab => \servo0_ctrl|LessThan0~2_combout\,
	datac => \servo0_ctrl|LessThan0~3_combout\,
	datad => \servo0_ctrl|LessThan0~1_combout\,
	combout => \servo0_ctrl|LessThan0~4_combout\);

-- Location: LCCOMB_X6_Y6_N26
\servo0_ctrl|LessThan0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|LessThan0~6_combout\ = (\servo0_ctrl|hold_timer\(5)) # ((\servo0_ctrl|hold_timer\(3)) # ((\servo0_ctrl|hold_timer\(4)) # (\servo0_ctrl|hold_timer\(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|hold_timer\(5),
	datab => \servo0_ctrl|hold_timer\(3),
	datac => \servo0_ctrl|hold_timer\(4),
	datad => \servo0_ctrl|hold_timer\(6),
	combout => \servo0_ctrl|LessThan0~6_combout\);

-- Location: LCCOMB_X4_Y6_N0
\servo0_ctrl|LessThan0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|LessThan0~8_combout\ = (\servo0_ctrl|LessThan0~7_combout\) # ((\servo0_ctrl|LessThan0~5_combout\) # ((\servo0_ctrl|LessThan0~4_combout\) # (\servo0_ctrl|LessThan0~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|LessThan0~7_combout\,
	datab => \servo0_ctrl|LessThan0~5_combout\,
	datac => \servo0_ctrl|LessThan0~4_combout\,
	datad => \servo0_ctrl|LessThan0~6_combout\,
	combout => \servo0_ctrl|LessThan0~8_combout\);

-- Location: LCCOMB_X4_Y7_N28
\servo0_ctrl|Selector1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Selector1~0_combout\ = (!\servo0_ctrl|enable_prev~q\ & (\stocker|dispense0_reg~q\ & !\servo0_ctrl|pwm_active~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|enable_prev~q\,
	datac => \stocker|dispense0_reg~q\,
	datad => \servo0_ctrl|pwm_active~q\,
	combout => \servo0_ctrl|Selector1~0_combout\);

-- Location: LCCOMB_X4_Y7_N8
\servo0_ctrl|Selector4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Selector4~0_combout\ = (\servo0_ctrl|Selector1~0_combout\) # ((\servo0_ctrl|pwm_active~q\ & (\servo0_ctrl|LessThan0~8_combout\ & \servo0_ctrl|servo_state.MOVING_TO_180~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|pwm_active~q\,
	datab => \servo0_ctrl|LessThan0~8_combout\,
	datac => \servo0_ctrl|servo_state.MOVING_TO_180~q\,
	datad => \servo0_ctrl|Selector1~0_combout\,
	combout => \servo0_ctrl|Selector4~0_combout\);

-- Location: FF_X4_Y7_N9
\servo0_ctrl|servo_state.MOVING_TO_180\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|Selector4~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|servo_state.MOVING_TO_180~q\);

-- Location: FF_X4_Y6_N9
\servo0_ctrl|servo_state.HOLDING_180\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \servo0_ctrl|servo_state.MOVING_TO_180~q\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \servo0_ctrl|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|servo_state.HOLDING_180~q\);

-- Location: FF_X4_Y6_N23
\servo0_ctrl|servo_state.MOVING_TO_0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \servo0_ctrl|servo_state.HOLDING_180~q\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \servo0_ctrl|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|servo_state.MOVING_TO_0~q\);

-- Location: FF_X4_Y6_N31
\servo0_ctrl|servo_state.HOLDING_0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \servo0_ctrl|servo_state.MOVING_TO_0~q\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \servo0_ctrl|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|servo_state.HOLDING_0~q\);

-- Location: LCCOMB_X4_Y7_N30
\servo0_ctrl|Selector0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Selector0~1_combout\ = (\servo0_ctrl|Selector0~0_combout\ & ((\servo0_ctrl|LessThan0~8_combout\) # (!\servo0_ctrl|servo_state.HOLDING_0~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|Selector0~0_combout\,
	datac => \servo0_ctrl|servo_state.HOLDING_0~q\,
	datad => \servo0_ctrl|LessThan0~8_combout\,
	combout => \servo0_ctrl|Selector0~1_combout\);

-- Location: FF_X4_Y7_N31
\servo0_ctrl|pwm_active\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|Selector0~1_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|pwm_active~q\);

-- Location: LCCOMB_X3_Y7_N28
\servo0_ctrl|counter[3]~51\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[3]~51_combout\ = (!\servo0_ctrl|counter\(13) & (!\servo0_ctrl|counter\(11) & (!\servo0_ctrl|counter\(12) & !\servo0_ctrl|counter\(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|counter\(13),
	datab => \servo0_ctrl|counter\(11),
	datac => \servo0_ctrl|counter\(12),
	datad => \servo0_ctrl|counter\(10),
	combout => \servo0_ctrl|counter[3]~51_combout\);

-- Location: LCCOMB_X3_Y8_N0
\servo0_ctrl|counter[3]~50\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[3]~50_combout\ = ((!\servo0_ctrl|counter\(7) & (!\servo0_ctrl|counter\(6) & !\servo0_ctrl|counter\(8)))) # (!\servo0_ctrl|counter\(9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|counter\(7),
	datab => \servo0_ctrl|counter\(6),
	datac => \servo0_ctrl|counter\(9),
	datad => \servo0_ctrl|counter\(8),
	combout => \servo0_ctrl|counter[3]~50_combout\);

-- Location: LCCOMB_X3_Y7_N30
\servo0_ctrl|counter[3]~52\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[3]~52_combout\ = (!\servo0_ctrl|counter\(15) & (((\servo0_ctrl|counter[3]~51_combout\ & \servo0_ctrl|counter[3]~50_combout\)) # (!\servo0_ctrl|counter\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010100000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|counter\(15),
	datab => \servo0_ctrl|counter[3]~51_combout\,
	datac => \servo0_ctrl|counter\(14),
	datad => \servo0_ctrl|counter[3]~50_combout\,
	combout => \servo0_ctrl|counter[3]~52_combout\);

-- Location: LCCOMB_X3_Y7_N14
\servo0_ctrl|counter[17]~59\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[17]~59_combout\ = (\servo0_ctrl|counter\(17) & (!\servo0_ctrl|counter[16]~58\)) # (!\servo0_ctrl|counter\(17) & ((\servo0_ctrl|counter[16]~58\) # (GND)))
-- \servo0_ctrl|counter[17]~60\ = CARRY((!\servo0_ctrl|counter[16]~58\) # (!\servo0_ctrl|counter\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|counter\(17),
	datad => VCC,
	cin => \servo0_ctrl|counter[16]~58\,
	combout => \servo0_ctrl|counter[17]~59_combout\,
	cout => \servo0_ctrl|counter[17]~60\);

-- Location: LCCOMB_X3_Y7_N16
\servo0_ctrl|counter[18]~61\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[18]~61_combout\ = (\servo0_ctrl|counter\(18) & (\servo0_ctrl|counter[17]~60\ $ (GND))) # (!\servo0_ctrl|counter\(18) & (!\servo0_ctrl|counter[17]~60\ & VCC))
-- \servo0_ctrl|counter[18]~62\ = CARRY((\servo0_ctrl|counter\(18) & !\servo0_ctrl|counter[17]~60\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|counter\(18),
	datad => VCC,
	cin => \servo0_ctrl|counter[17]~60\,
	combout => \servo0_ctrl|counter[18]~61_combout\,
	cout => \servo0_ctrl|counter[18]~62\);

-- Location: FF_X3_Y7_N17
\servo0_ctrl|counter[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|counter[18]~61_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo0_ctrl|counter[3]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|counter\(18));

-- Location: LCCOMB_X3_Y7_N18
\servo0_ctrl|counter[19]~63\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[19]~63_combout\ = \servo0_ctrl|counter[18]~62\ $ (\servo0_ctrl|counter\(19))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \servo0_ctrl|counter\(19),
	cin => \servo0_ctrl|counter[18]~62\,
	combout => \servo0_ctrl|counter[19]~63_combout\);

-- Location: FF_X3_Y7_N19
\servo0_ctrl|counter[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|counter[19]~63_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo0_ctrl|counter[3]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|counter\(19));

-- Location: LCCOMB_X3_Y7_N24
\servo0_ctrl|counter[3]~53\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[3]~53_combout\ = (((!\servo0_ctrl|counter\(19)) # (!\servo0_ctrl|counter\(17))) # (!\servo0_ctrl|counter\(18))) # (!\servo0_ctrl|counter\(16))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|counter\(16),
	datab => \servo0_ctrl|counter\(18),
	datac => \servo0_ctrl|counter\(17),
	datad => \servo0_ctrl|counter\(19),
	combout => \servo0_ctrl|counter[3]~53_combout\);

-- Location: LCCOMB_X3_Y7_N22
\servo0_ctrl|counter[3]~54\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[3]~54_combout\ = ((!\servo0_ctrl|counter[3]~52_combout\ & !\servo0_ctrl|counter[3]~53_combout\)) # (!\servo0_ctrl|pwm_active~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|pwm_active~q\,
	datac => \servo0_ctrl|counter[3]~52_combout\,
	datad => \servo0_ctrl|counter[3]~53_combout\,
	combout => \servo0_ctrl|counter[3]~54_combout\);

-- Location: FF_X3_Y8_N13
\servo0_ctrl|counter[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|counter[0]~20_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo0_ctrl|counter[3]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|counter\(0));

-- Location: LCCOMB_X3_Y8_N14
\servo0_ctrl|counter[1]~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[1]~22_combout\ = (\servo0_ctrl|counter\(1) & (!\servo0_ctrl|counter[0]~21\)) # (!\servo0_ctrl|counter\(1) & ((\servo0_ctrl|counter[0]~21\) # (GND)))
-- \servo0_ctrl|counter[1]~23\ = CARRY((!\servo0_ctrl|counter[0]~21\) # (!\servo0_ctrl|counter\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|counter\(1),
	datad => VCC,
	cin => \servo0_ctrl|counter[0]~21\,
	combout => \servo0_ctrl|counter[1]~22_combout\,
	cout => \servo0_ctrl|counter[1]~23\);

-- Location: FF_X3_Y8_N15
\servo0_ctrl|counter[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|counter[1]~22_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo0_ctrl|counter[3]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|counter\(1));

-- Location: LCCOMB_X3_Y8_N16
\servo0_ctrl|counter[2]~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[2]~24_combout\ = (\servo0_ctrl|counter\(2) & (\servo0_ctrl|counter[1]~23\ $ (GND))) # (!\servo0_ctrl|counter\(2) & (!\servo0_ctrl|counter[1]~23\ & VCC))
-- \servo0_ctrl|counter[2]~25\ = CARRY((\servo0_ctrl|counter\(2) & !\servo0_ctrl|counter[1]~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|counter\(2),
	datad => VCC,
	cin => \servo0_ctrl|counter[1]~23\,
	combout => \servo0_ctrl|counter[2]~24_combout\,
	cout => \servo0_ctrl|counter[2]~25\);

-- Location: FF_X3_Y8_N17
\servo0_ctrl|counter[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|counter[2]~24_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo0_ctrl|counter[3]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|counter\(2));

-- Location: LCCOMB_X3_Y8_N18
\servo0_ctrl|counter[3]~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[3]~26_combout\ = (\servo0_ctrl|counter\(3) & (!\servo0_ctrl|counter[2]~25\)) # (!\servo0_ctrl|counter\(3) & ((\servo0_ctrl|counter[2]~25\) # (GND)))
-- \servo0_ctrl|counter[3]~27\ = CARRY((!\servo0_ctrl|counter[2]~25\) # (!\servo0_ctrl|counter\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|counter\(3),
	datad => VCC,
	cin => \servo0_ctrl|counter[2]~25\,
	combout => \servo0_ctrl|counter[3]~26_combout\,
	cout => \servo0_ctrl|counter[3]~27\);

-- Location: FF_X3_Y8_N19
\servo0_ctrl|counter[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|counter[3]~26_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo0_ctrl|counter[3]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|counter\(3));

-- Location: LCCOMB_X3_Y8_N20
\servo0_ctrl|counter[4]~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[4]~28_combout\ = (\servo0_ctrl|counter\(4) & (\servo0_ctrl|counter[3]~27\ $ (GND))) # (!\servo0_ctrl|counter\(4) & (!\servo0_ctrl|counter[3]~27\ & VCC))
-- \servo0_ctrl|counter[4]~29\ = CARRY((\servo0_ctrl|counter\(4) & !\servo0_ctrl|counter[3]~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|counter\(4),
	datad => VCC,
	cin => \servo0_ctrl|counter[3]~27\,
	combout => \servo0_ctrl|counter[4]~28_combout\,
	cout => \servo0_ctrl|counter[4]~29\);

-- Location: FF_X3_Y8_N21
\servo0_ctrl|counter[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|counter[4]~28_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo0_ctrl|counter[3]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|counter\(4));

-- Location: LCCOMB_X3_Y8_N22
\servo0_ctrl|counter[5]~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[5]~30_combout\ = (\servo0_ctrl|counter\(5) & (!\servo0_ctrl|counter[4]~29\)) # (!\servo0_ctrl|counter\(5) & ((\servo0_ctrl|counter[4]~29\) # (GND)))
-- \servo0_ctrl|counter[5]~31\ = CARRY((!\servo0_ctrl|counter[4]~29\) # (!\servo0_ctrl|counter\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|counter\(5),
	datad => VCC,
	cin => \servo0_ctrl|counter[4]~29\,
	combout => \servo0_ctrl|counter[5]~30_combout\,
	cout => \servo0_ctrl|counter[5]~31\);

-- Location: FF_X3_Y8_N23
\servo0_ctrl|counter[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|counter[5]~30_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo0_ctrl|counter[3]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|counter\(5));

-- Location: LCCOMB_X3_Y8_N24
\servo0_ctrl|counter[6]~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[6]~32_combout\ = (\servo0_ctrl|counter\(6) & (\servo0_ctrl|counter[5]~31\ $ (GND))) # (!\servo0_ctrl|counter\(6) & (!\servo0_ctrl|counter[5]~31\ & VCC))
-- \servo0_ctrl|counter[6]~33\ = CARRY((\servo0_ctrl|counter\(6) & !\servo0_ctrl|counter[5]~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|counter\(6),
	datad => VCC,
	cin => \servo0_ctrl|counter[5]~31\,
	combout => \servo0_ctrl|counter[6]~32_combout\,
	cout => \servo0_ctrl|counter[6]~33\);

-- Location: FF_X3_Y8_N25
\servo0_ctrl|counter[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|counter[6]~32_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo0_ctrl|counter[3]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|counter\(6));

-- Location: LCCOMB_X3_Y8_N26
\servo0_ctrl|counter[7]~34\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[7]~34_combout\ = (\servo0_ctrl|counter\(7) & (!\servo0_ctrl|counter[6]~33\)) # (!\servo0_ctrl|counter\(7) & ((\servo0_ctrl|counter[6]~33\) # (GND)))
-- \servo0_ctrl|counter[7]~35\ = CARRY((!\servo0_ctrl|counter[6]~33\) # (!\servo0_ctrl|counter\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|counter\(7),
	datad => VCC,
	cin => \servo0_ctrl|counter[6]~33\,
	combout => \servo0_ctrl|counter[7]~34_combout\,
	cout => \servo0_ctrl|counter[7]~35\);

-- Location: FF_X3_Y8_N27
\servo0_ctrl|counter[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|counter[7]~34_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo0_ctrl|counter[3]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|counter\(7));

-- Location: LCCOMB_X3_Y8_N28
\servo0_ctrl|counter[8]~36\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[8]~36_combout\ = (\servo0_ctrl|counter\(8) & (\servo0_ctrl|counter[7]~35\ $ (GND))) # (!\servo0_ctrl|counter\(8) & (!\servo0_ctrl|counter[7]~35\ & VCC))
-- \servo0_ctrl|counter[8]~37\ = CARRY((\servo0_ctrl|counter\(8) & !\servo0_ctrl|counter[7]~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|counter\(8),
	datad => VCC,
	cin => \servo0_ctrl|counter[7]~35\,
	combout => \servo0_ctrl|counter[8]~36_combout\,
	cout => \servo0_ctrl|counter[8]~37\);

-- Location: FF_X3_Y8_N29
\servo0_ctrl|counter[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|counter[8]~36_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo0_ctrl|counter[3]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|counter\(8));

-- Location: LCCOMB_X3_Y8_N30
\servo0_ctrl|counter[9]~38\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[9]~38_combout\ = (\servo0_ctrl|counter\(9) & (!\servo0_ctrl|counter[8]~37\)) # (!\servo0_ctrl|counter\(9) & ((\servo0_ctrl|counter[8]~37\) # (GND)))
-- \servo0_ctrl|counter[9]~39\ = CARRY((!\servo0_ctrl|counter[8]~37\) # (!\servo0_ctrl|counter\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|counter\(9),
	datad => VCC,
	cin => \servo0_ctrl|counter[8]~37\,
	combout => \servo0_ctrl|counter[9]~38_combout\,
	cout => \servo0_ctrl|counter[9]~39\);

-- Location: FF_X3_Y8_N31
\servo0_ctrl|counter[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|counter[9]~38_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo0_ctrl|counter[3]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|counter\(9));

-- Location: LCCOMB_X3_Y7_N0
\servo0_ctrl|counter[10]~40\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[10]~40_combout\ = (\servo0_ctrl|counter\(10) & (\servo0_ctrl|counter[9]~39\ $ (GND))) # (!\servo0_ctrl|counter\(10) & (!\servo0_ctrl|counter[9]~39\ & VCC))
-- \servo0_ctrl|counter[10]~41\ = CARRY((\servo0_ctrl|counter\(10) & !\servo0_ctrl|counter[9]~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|counter\(10),
	datad => VCC,
	cin => \servo0_ctrl|counter[9]~39\,
	combout => \servo0_ctrl|counter[10]~40_combout\,
	cout => \servo0_ctrl|counter[10]~41\);

-- Location: FF_X3_Y7_N1
\servo0_ctrl|counter[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|counter[10]~40_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo0_ctrl|counter[3]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|counter\(10));

-- Location: LCCOMB_X3_Y7_N2
\servo0_ctrl|counter[11]~42\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[11]~42_combout\ = (\servo0_ctrl|counter\(11) & (!\servo0_ctrl|counter[10]~41\)) # (!\servo0_ctrl|counter\(11) & ((\servo0_ctrl|counter[10]~41\) # (GND)))
-- \servo0_ctrl|counter[11]~43\ = CARRY((!\servo0_ctrl|counter[10]~41\) # (!\servo0_ctrl|counter\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|counter\(11),
	datad => VCC,
	cin => \servo0_ctrl|counter[10]~41\,
	combout => \servo0_ctrl|counter[11]~42_combout\,
	cout => \servo0_ctrl|counter[11]~43\);

-- Location: FF_X3_Y7_N3
\servo0_ctrl|counter[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|counter[11]~42_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo0_ctrl|counter[3]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|counter\(11));

-- Location: LCCOMB_X3_Y7_N4
\servo0_ctrl|counter[12]~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[12]~44_combout\ = (\servo0_ctrl|counter\(12) & (\servo0_ctrl|counter[11]~43\ $ (GND))) # (!\servo0_ctrl|counter\(12) & (!\servo0_ctrl|counter[11]~43\ & VCC))
-- \servo0_ctrl|counter[12]~45\ = CARRY((\servo0_ctrl|counter\(12) & !\servo0_ctrl|counter[11]~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|counter\(12),
	datad => VCC,
	cin => \servo0_ctrl|counter[11]~43\,
	combout => \servo0_ctrl|counter[12]~44_combout\,
	cout => \servo0_ctrl|counter[12]~45\);

-- Location: FF_X3_Y7_N5
\servo0_ctrl|counter[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|counter[12]~44_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo0_ctrl|counter[3]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|counter\(12));

-- Location: LCCOMB_X3_Y7_N6
\servo0_ctrl|counter[13]~46\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[13]~46_combout\ = (\servo0_ctrl|counter\(13) & (!\servo0_ctrl|counter[12]~45\)) # (!\servo0_ctrl|counter\(13) & ((\servo0_ctrl|counter[12]~45\) # (GND)))
-- \servo0_ctrl|counter[13]~47\ = CARRY((!\servo0_ctrl|counter[12]~45\) # (!\servo0_ctrl|counter\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|counter\(13),
	datad => VCC,
	cin => \servo0_ctrl|counter[12]~45\,
	combout => \servo0_ctrl|counter[13]~46_combout\,
	cout => \servo0_ctrl|counter[13]~47\);

-- Location: FF_X3_Y7_N7
\servo0_ctrl|counter[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|counter[13]~46_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo0_ctrl|counter[3]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|counter\(13));

-- Location: LCCOMB_X3_Y7_N8
\servo0_ctrl|counter[14]~48\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[14]~48_combout\ = (\servo0_ctrl|counter\(14) & (\servo0_ctrl|counter[13]~47\ $ (GND))) # (!\servo0_ctrl|counter\(14) & (!\servo0_ctrl|counter[13]~47\ & VCC))
-- \servo0_ctrl|counter[14]~49\ = CARRY((\servo0_ctrl|counter\(14) & !\servo0_ctrl|counter[13]~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|counter\(14),
	datad => VCC,
	cin => \servo0_ctrl|counter[13]~47\,
	combout => \servo0_ctrl|counter[14]~48_combout\,
	cout => \servo0_ctrl|counter[14]~49\);

-- Location: FF_X3_Y7_N9
\servo0_ctrl|counter[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|counter[14]~48_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo0_ctrl|counter[3]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|counter\(14));

-- Location: LCCOMB_X3_Y7_N10
\servo0_ctrl|counter[15]~55\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[15]~55_combout\ = (\servo0_ctrl|counter\(15) & (!\servo0_ctrl|counter[14]~49\)) # (!\servo0_ctrl|counter\(15) & ((\servo0_ctrl|counter[14]~49\) # (GND)))
-- \servo0_ctrl|counter[15]~56\ = CARRY((!\servo0_ctrl|counter[14]~49\) # (!\servo0_ctrl|counter\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|counter\(15),
	datad => VCC,
	cin => \servo0_ctrl|counter[14]~49\,
	combout => \servo0_ctrl|counter[15]~55_combout\,
	cout => \servo0_ctrl|counter[15]~56\);

-- Location: FF_X3_Y7_N11
\servo0_ctrl|counter[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|counter[15]~55_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo0_ctrl|counter[3]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|counter\(15));

-- Location: LCCOMB_X3_Y7_N12
\servo0_ctrl|counter[16]~57\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|counter[16]~57_combout\ = (\servo0_ctrl|counter\(16) & (\servo0_ctrl|counter[15]~56\ $ (GND))) # (!\servo0_ctrl|counter\(16) & (!\servo0_ctrl|counter[15]~56\ & VCC))
-- \servo0_ctrl|counter[16]~58\ = CARRY((\servo0_ctrl|counter\(16) & !\servo0_ctrl|counter[15]~56\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|counter\(16),
	datad => VCC,
	cin => \servo0_ctrl|counter[15]~56\,
	combout => \servo0_ctrl|counter[16]~57_combout\,
	cout => \servo0_ctrl|counter[16]~58\);

-- Location: FF_X3_Y7_N13
\servo0_ctrl|counter[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|counter[16]~57_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo0_ctrl|counter[3]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|counter\(16));

-- Location: FF_X3_Y7_N15
\servo0_ctrl|counter[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|counter[17]~59_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo0_ctrl|counter[3]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|counter\(17));

-- Location: LCCOMB_X3_Y7_N20
\servo0_ctrl|servo_pwm~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|servo_pwm~0_combout\ = (!\servo0_ctrl|counter\(17) & (!\servo0_ctrl|counter\(18) & (\servo0_ctrl|pwm_active~q\ & !\servo0_ctrl|counter\(19))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|counter\(17),
	datab => \servo0_ctrl|counter\(18),
	datac => \servo0_ctrl|pwm_active~q\,
	datad => \servo0_ctrl|counter\(19),
	combout => \servo0_ctrl|servo_pwm~0_combout\);

-- Location: LCCOMB_X4_Y7_N0
\servo0_ctrl|Selector1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Selector1~1_combout\ = (\servo0_ctrl|servo_state.MOVING_TO_180~q\) # ((\servo0_ctrl|Selector1~0_combout\) # ((\servo0_ctrl|servo_state.HOLDING_180~q\ & \servo0_ctrl|LessThan0~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|servo_state.HOLDING_180~q\,
	datab => \servo0_ctrl|LessThan0~8_combout\,
	datac => \servo0_ctrl|servo_state.MOVING_TO_180~q\,
	datad => \servo0_ctrl|Selector1~0_combout\,
	combout => \servo0_ctrl|Selector1~1_combout\);

-- Location: FF_X4_Y7_N1
\servo0_ctrl|pulse_width[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|Selector1~1_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|pulse_width\(16));

-- Location: LCCOMB_X4_Y7_N20
\servo0_ctrl|LessThan2~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|LessThan2~4_combout\ = (!\servo0_ctrl|counter\(9) & (!\servo0_ctrl|counter\(10) & (\servo0_ctrl|counter\(11) $ (!\servo0_ctrl|pulse_width\(16)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|counter\(11),
	datab => \servo0_ctrl|counter\(9),
	datac => \servo0_ctrl|counter\(10),
	datad => \servo0_ctrl|pulse_width\(16),
	combout => \servo0_ctrl|LessThan2~4_combout\);

-- Location: LCCOMB_X3_Y6_N0
\servo0_ctrl|Selector2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|Selector2~0_combout\ = (\servo0_ctrl|servo_state.HOLDING_0~q\) # ((\servo0_ctrl|servo_state.MOVING_TO_0~q\) # ((!\servo0_ctrl|LessThan0~8_combout\ & \servo0_ctrl|servo_state.HOLDING_180~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|servo_state.HOLDING_0~q\,
	datab => \servo0_ctrl|servo_state.MOVING_TO_0~q\,
	datac => \servo0_ctrl|LessThan0~8_combout\,
	datad => \servo0_ctrl|servo_state.HOLDING_180~q\,
	combout => \servo0_ctrl|Selector2~0_combout\);

-- Location: FF_X3_Y6_N1
\servo0_ctrl|pulse_width[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|Selector2~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|pulse_width\(8));

-- Location: LCCOMB_X4_Y7_N2
\servo0_ctrl|pulse_width[14]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|pulse_width[14]~feeder_combout\ = \servo0_ctrl|Selector0~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \servo0_ctrl|Selector0~0_combout\,
	combout => \servo0_ctrl|pulse_width[14]~feeder_combout\);

-- Location: FF_X4_Y7_N3
\servo0_ctrl|pulse_width[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo0_ctrl|pulse_width[14]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo0_ctrl|pulse_width\(14));

-- Location: LCCOMB_X3_Y8_N8
\servo0_ctrl|LessThan2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|LessThan2~0_combout\ = (\servo0_ctrl|pulse_width\(14) & (!\servo0_ctrl|counter\(3) & (\servo0_ctrl|pulse_width\(8) $ (!\servo0_ctrl|counter\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|pulse_width\(14),
	datab => \servo0_ctrl|pulse_width\(8),
	datac => \servo0_ctrl|counter\(5),
	datad => \servo0_ctrl|counter\(3),
	combout => \servo0_ctrl|LessThan2~0_combout\);

-- Location: LCCOMB_X3_Y8_N10
\servo0_ctrl|LessThan2~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|LessThan2~1_combout\ = (\servo0_ctrl|counter\(5) & (((\servo0_ctrl|LessThan2~0_combout\ & !\servo0_ctrl|counter\(4))))) # (!\servo0_ctrl|counter\(5) & ((\servo0_ctrl|pulse_width\(8)) # ((\servo0_ctrl|LessThan2~0_combout\ & 
-- !\servo0_ctrl|counter\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010011110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|counter\(5),
	datab => \servo0_ctrl|pulse_width\(8),
	datac => \servo0_ctrl|LessThan2~0_combout\,
	datad => \servo0_ctrl|counter\(4),
	combout => \servo0_ctrl|LessThan2~1_combout\);

-- Location: LCCOMB_X3_Y8_N4
\servo0_ctrl|LessThan2~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|LessThan2~2_combout\ = (\servo0_ctrl|LessThan2~1_combout\ & ((\servo0_ctrl|pulse_width\(16)) # (!\servo0_ctrl|counter\(6)))) # (!\servo0_ctrl|LessThan2~1_combout\ & (!\servo0_ctrl|counter\(6) & \servo0_ctrl|pulse_width\(16)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101100100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|LessThan2~1_combout\,
	datab => \servo0_ctrl|counter\(6),
	datad => \servo0_ctrl|pulse_width\(16),
	combout => \servo0_ctrl|LessThan2~2_combout\);

-- Location: LCCOMB_X3_Y8_N6
\servo0_ctrl|LessThan2~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|LessThan2~3_combout\ = (\servo0_ctrl|counter\(7) & (\servo0_ctrl|pulse_width\(8) & ((\servo0_ctrl|LessThan2~2_combout\) # (!\servo0_ctrl|counter\(8))))) # (!\servo0_ctrl|counter\(7) & ((\servo0_ctrl|pulse_width\(8)) # 
-- ((!\servo0_ctrl|counter\(8) & \servo0_ctrl|LessThan2~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011100010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|counter\(7),
	datab => \servo0_ctrl|counter\(8),
	datac => \servo0_ctrl|LessThan2~2_combout\,
	datad => \servo0_ctrl|pulse_width\(8),
	combout => \servo0_ctrl|LessThan2~3_combout\);

-- Location: LCCOMB_X4_Y7_N6
\servo0_ctrl|LessThan2~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|LessThan2~5_combout\ = (\servo0_ctrl|counter\(11) & (\servo0_ctrl|LessThan2~4_combout\ & (\servo0_ctrl|LessThan2~3_combout\))) # (!\servo0_ctrl|counter\(11) & ((\servo0_ctrl|pulse_width\(16)) # ((\servo0_ctrl|LessThan2~4_combout\ & 
-- \servo0_ctrl|LessThan2~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|counter\(11),
	datab => \servo0_ctrl|LessThan2~4_combout\,
	datac => \servo0_ctrl|LessThan2~3_combout\,
	datad => \servo0_ctrl|pulse_width\(16),
	combout => \servo0_ctrl|LessThan2~5_combout\);

-- Location: LCCOMB_X4_Y7_N24
\servo0_ctrl|LessThan2~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|LessThan2~7_combout\ = (\servo0_ctrl|counter\(13) & (((!\servo0_ctrl|counter\(12) & \servo0_ctrl|LessThan2~5_combout\)) # (!\servo0_ctrl|counter\(14)))) # (!\servo0_ctrl|counter\(13) & ((\servo0_ctrl|counter\(12)) # 
-- ((!\servo0_ctrl|counter\(14) & \servo0_ctrl|LessThan2~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111110101011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|counter\(14),
	datab => \servo0_ctrl|counter\(12),
	datac => \servo0_ctrl|counter\(13),
	datad => \servo0_ctrl|LessThan2~5_combout\,
	combout => \servo0_ctrl|LessThan2~7_combout\);

-- Location: LCCOMB_X4_Y7_N14
\servo0_ctrl|LessThan2~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|LessThan2~8_combout\ = (\servo0_ctrl|LessThan2~7_combout\ & ((\servo0_ctrl|pulse_width\(14)) # ((!\servo0_ctrl|counter\(12) & !\servo0_ctrl|counter\(13))))) # (!\servo0_ctrl|LessThan2~7_combout\ & (!\servo0_ctrl|counter\(12) & 
-- (!\servo0_ctrl|counter\(13) & \servo0_ctrl|pulse_width\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|LessThan2~7_combout\,
	datab => \servo0_ctrl|counter\(12),
	datac => \servo0_ctrl|counter\(13),
	datad => \servo0_ctrl|pulse_width\(14),
	combout => \servo0_ctrl|LessThan2~8_combout\);

-- Location: LCCOMB_X4_Y7_N4
\servo0_ctrl|LessThan2~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|LessThan2~6_combout\ = (\servo0_ctrl|counter\(15) & (\servo0_ctrl|pulse_width\(16) & ((\servo0_ctrl|LessThan2~8_combout\) # (!\servo0_ctrl|counter\(16))))) # (!\servo0_ctrl|counter\(15) & ((\servo0_ctrl|pulse_width\(16)) # 
-- ((\servo0_ctrl|LessThan2~8_combout\ & !\servo0_ctrl|counter\(16)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010011011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo0_ctrl|counter\(15),
	datab => \servo0_ctrl|pulse_width\(16),
	datac => \servo0_ctrl|LessThan2~8_combout\,
	datad => \servo0_ctrl|counter\(16),
	combout => \servo0_ctrl|LessThan2~6_combout\);

-- Location: LCCOMB_X3_Y7_N26
\servo0_ctrl|servo_pwm\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo0_ctrl|servo_pwm~combout\ = (\servo0_ctrl|servo_pwm~0_combout\ & \servo0_ctrl|LessThan2~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \servo0_ctrl|servo_pwm~0_combout\,
	datad => \servo0_ctrl|LessThan2~6_combout\,
	combout => \servo0_ctrl|servo_pwm~combout\);

-- Location: LCCOMB_X14_Y12_N12
\servo9_ctrl|counter[0]~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[0]~20_combout\ = \servo9_ctrl|counter\(0) $ (VCC)
-- \servo9_ctrl|counter[0]~21\ = CARRY(\servo9_ctrl|counter\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|counter\(0),
	datad => VCC,
	combout => \servo9_ctrl|counter[0]~20_combout\,
	cout => \servo9_ctrl|counter[0]~21\);

-- Location: LCCOMB_X14_Y11_N24
\servo9_ctrl|counter[10]~53\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[10]~53_combout\ = (((!\servo9_ctrl|counter\(19)) # (!\servo9_ctrl|counter\(17))) # (!\servo9_ctrl|counter\(18))) # (!\servo9_ctrl|counter\(16))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|counter\(16),
	datab => \servo9_ctrl|counter\(18),
	datac => \servo9_ctrl|counter\(17),
	datad => \servo9_ctrl|counter\(19),
	combout => \servo9_ctrl|counter[10]~53_combout\);

-- Location: LCCOMB_X14_Y12_N2
\servo9_ctrl|counter[10]~50\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[10]~50_combout\ = ((!\servo9_ctrl|counter\(8) & (!\servo9_ctrl|counter\(7) & !\servo9_ctrl|counter\(6)))) # (!\servo9_ctrl|counter\(9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101010111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|counter\(9),
	datab => \servo9_ctrl|counter\(8),
	datac => \servo9_ctrl|counter\(7),
	datad => \servo9_ctrl|counter\(6),
	combout => \servo9_ctrl|counter[10]~50_combout\);

-- Location: LCCOMB_X14_Y11_N28
\servo9_ctrl|counter[10]~51\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[10]~51_combout\ = (!\servo9_ctrl|counter\(13) & (!\servo9_ctrl|counter\(11) & (!\servo9_ctrl|counter\(12) & !\servo9_ctrl|counter\(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|counter\(13),
	datab => \servo9_ctrl|counter\(11),
	datac => \servo9_ctrl|counter\(12),
	datad => \servo9_ctrl|counter\(10),
	combout => \servo9_ctrl|counter[10]~51_combout\);

-- Location: LCCOMB_X14_Y11_N26
\servo9_ctrl|counter[10]~52\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[10]~52_combout\ = (!\servo9_ctrl|counter\(15) & (((\servo9_ctrl|counter[10]~50_combout\ & \servo9_ctrl|counter[10]~51_combout\)) # (!\servo9_ctrl|counter\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000100010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|counter\(15),
	datab => \servo9_ctrl|counter\(14),
	datac => \servo9_ctrl|counter[10]~50_combout\,
	datad => \servo9_ctrl|counter[10]~51_combout\,
	combout => \servo9_ctrl|counter[10]~52_combout\);

-- Location: LCCOMB_X10_Y20_N12
\stocker|Selector10~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Selector10~0_combout\ = (!\stocker|Equal4~0_combout\ & (\stocker|Selector8~0_combout\ & \stocker|Equal5~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|Equal4~0_combout\,
	datac => \stocker|Selector8~0_combout\,
	datad => \stocker|Equal5~0_combout\,
	combout => \stocker|Selector10~0_combout\);

-- Location: LCCOMB_X10_Y20_N0
\stocker|Selector10~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stocker|Selector10~1_combout\ = (!\stocker|process_0~0_combout\ & ((\stocker|Selector10~0_combout\) # ((!\stocker|dispense9_reg~0_combout\ & \stocker|dispense9_reg~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stocker|Selector10~0_combout\,
	datab => \stocker|dispense9_reg~0_combout\,
	datac => \stocker|dispense9_reg~q\,
	datad => \stocker|process_0~0_combout\,
	combout => \stocker|Selector10~1_combout\);

-- Location: FF_X10_Y20_N1
\stocker|dispense9_reg\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \stocker|Selector10~1_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stocker|dispense9_reg~q\);

-- Location: LCCOMB_X14_Y13_N2
\servo9_ctrl|enable_prev~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|enable_prev~feeder_combout\ = \stocker|dispense9_reg~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \stocker|dispense9_reg~q\,
	combout => \servo9_ctrl|enable_prev~feeder_combout\);

-- Location: FF_X14_Y13_N3
\servo9_ctrl|enable_prev\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|enable_prev~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|enable_prev~q\);

-- Location: LCCOMB_X14_Y13_N0
\servo9_ctrl|Selector1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Selector1~0_combout\ = (!\servo9_ctrl|enable_prev~q\ & (\stocker|dispense9_reg~q\ & !\servo9_ctrl|pwm_active~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|enable_prev~q\,
	datac => \stocker|dispense9_reg~q\,
	datad => \servo9_ctrl|pwm_active~q\,
	combout => \servo9_ctrl|Selector1~0_combout\);

-- Location: LCCOMB_X14_Y13_N26
\servo9_ctrl|hold_timer[0]~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|hold_timer[0]~21_combout\ = (\servo9_ctrl|pwm_active~q\ & \servo9_ctrl|LessThan0~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|pwm_active~q\,
	datad => \servo9_ctrl|LessThan0~8_combout\,
	combout => \servo9_ctrl|hold_timer[0]~21_combout\);

-- Location: LCCOMB_X16_Y13_N6
\servo9_ctrl|Add0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~0_combout\ = \servo9_ctrl|hold_timer\(0) $ (VCC)
-- \servo9_ctrl|Add0~1\ = CARRY(\servo9_ctrl|hold_timer\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer\(0),
	datad => VCC,
	combout => \servo9_ctrl|Add0~0_combout\,
	cout => \servo9_ctrl|Add0~1\);

-- Location: LCCOMB_X15_Y13_N16
\servo9_ctrl|hold_timer[0]~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|hold_timer[0]~20_combout\ = (\servo9_ctrl|hold_timer[0]~21_combout\ & ((\servo9_ctrl|Add0~0_combout\) # ((\servo9_ctrl|hold_timer\(0) & !\servo9_ctrl|Selector0~1_combout\)))) # (!\servo9_ctrl|hold_timer[0]~21_combout\ & 
-- (((\servo9_ctrl|hold_timer\(0) & !\servo9_ctrl|Selector0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer[0]~21_combout\,
	datab => \servo9_ctrl|Add0~0_combout\,
	datac => \servo9_ctrl|hold_timer\(0),
	datad => \servo9_ctrl|Selector0~1_combout\,
	combout => \servo9_ctrl|hold_timer[0]~20_combout\);

-- Location: FF_X15_Y13_N17
\servo9_ctrl|hold_timer[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|hold_timer[0]~20_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(0));

-- Location: LCCOMB_X16_Y13_N8
\servo9_ctrl|Add0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~2_combout\ = (\servo9_ctrl|hold_timer\(1) & (\servo9_ctrl|Add0~1\ & VCC)) # (!\servo9_ctrl|hold_timer\(1) & (!\servo9_ctrl|Add0~1\))
-- \servo9_ctrl|Add0~3\ = CARRY((!\servo9_ctrl|hold_timer\(1) & !\servo9_ctrl|Add0~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|hold_timer\(1),
	datad => VCC,
	cin => \servo9_ctrl|Add0~1\,
	combout => \servo9_ctrl|Add0~2_combout\,
	cout => \servo9_ctrl|Add0~3\);

-- Location: LCCOMB_X15_Y13_N6
\servo9_ctrl|hold_timer[1]~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|hold_timer[1]~19_combout\ = (\servo9_ctrl|hold_timer[0]~21_combout\ & ((\servo9_ctrl|Add0~2_combout\) # ((\servo9_ctrl|hold_timer\(1) & !\servo9_ctrl|Selector0~1_combout\)))) # (!\servo9_ctrl|hold_timer[0]~21_combout\ & 
-- (((\servo9_ctrl|hold_timer\(1) & !\servo9_ctrl|Selector0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer[0]~21_combout\,
	datab => \servo9_ctrl|Add0~2_combout\,
	datac => \servo9_ctrl|hold_timer\(1),
	datad => \servo9_ctrl|Selector0~1_combout\,
	combout => \servo9_ctrl|hold_timer[1]~19_combout\);

-- Location: FF_X15_Y13_N7
\servo9_ctrl|hold_timer[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|hold_timer[1]~19_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(1));

-- Location: LCCOMB_X16_Y13_N10
\servo9_ctrl|Add0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~4_combout\ = (\servo9_ctrl|hold_timer\(2) & ((GND) # (!\servo9_ctrl|Add0~3\))) # (!\servo9_ctrl|hold_timer\(2) & (\servo9_ctrl|Add0~3\ $ (GND)))
-- \servo9_ctrl|Add0~5\ = CARRY((\servo9_ctrl|hold_timer\(2)) # (!\servo9_ctrl|Add0~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer\(2),
	datad => VCC,
	cin => \servo9_ctrl|Add0~3\,
	combout => \servo9_ctrl|Add0~4_combout\,
	cout => \servo9_ctrl|Add0~5\);

-- Location: LCCOMB_X15_Y13_N12
\servo9_ctrl|hold_timer[2]~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|hold_timer[2]~18_combout\ = (\servo9_ctrl|hold_timer[0]~21_combout\ & ((\servo9_ctrl|Add0~4_combout\) # ((\servo9_ctrl|hold_timer\(2) & !\servo9_ctrl|Selector0~1_combout\)))) # (!\servo9_ctrl|hold_timer[0]~21_combout\ & 
-- (((\servo9_ctrl|hold_timer\(2) & !\servo9_ctrl|Selector0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer[0]~21_combout\,
	datab => \servo9_ctrl|Add0~4_combout\,
	datac => \servo9_ctrl|hold_timer\(2),
	datad => \servo9_ctrl|Selector0~1_combout\,
	combout => \servo9_ctrl|hold_timer[2]~18_combout\);

-- Location: FF_X15_Y13_N13
\servo9_ctrl|hold_timer[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|hold_timer[2]~18_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(2));

-- Location: LCCOMB_X16_Y13_N12
\servo9_ctrl|Add0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~6_combout\ = (\servo9_ctrl|hold_timer\(3) & (\servo9_ctrl|Add0~5\ & VCC)) # (!\servo9_ctrl|hold_timer\(3) & (!\servo9_ctrl|Add0~5\))
-- \servo9_ctrl|Add0~7\ = CARRY((!\servo9_ctrl|hold_timer\(3) & !\servo9_ctrl|Add0~5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|hold_timer\(3),
	datad => VCC,
	cin => \servo9_ctrl|Add0~5\,
	combout => \servo9_ctrl|Add0~6_combout\,
	cout => \servo9_ctrl|Add0~7\);

-- Location: LCCOMB_X14_Y13_N18
\servo9_ctrl|hold_timer[3]~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|hold_timer[3]~17_combout\ = (\servo9_ctrl|Add0~6_combout\ & ((\servo9_ctrl|hold_timer[0]~21_combout\) # ((!\servo9_ctrl|Selector0~1_combout\ & \servo9_ctrl|hold_timer\(3))))) # (!\servo9_ctrl|Add0~6_combout\ & 
-- (!\servo9_ctrl|Selector0~1_combout\ & (\servo9_ctrl|hold_timer\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|Add0~6_combout\,
	datab => \servo9_ctrl|Selector0~1_combout\,
	datac => \servo9_ctrl|hold_timer\(3),
	datad => \servo9_ctrl|hold_timer[0]~21_combout\,
	combout => \servo9_ctrl|hold_timer[3]~17_combout\);

-- Location: FF_X14_Y13_N19
\servo9_ctrl|hold_timer[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|hold_timer[3]~17_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(3));

-- Location: LCCOMB_X16_Y13_N14
\servo9_ctrl|Add0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~8_combout\ = (\servo9_ctrl|hold_timer\(4) & ((GND) # (!\servo9_ctrl|Add0~7\))) # (!\servo9_ctrl|hold_timer\(4) & (\servo9_ctrl|Add0~7\ $ (GND)))
-- \servo9_ctrl|Add0~9\ = CARRY((\servo9_ctrl|hold_timer\(4)) # (!\servo9_ctrl|Add0~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer\(4),
	datad => VCC,
	cin => \servo9_ctrl|Add0~7\,
	combout => \servo9_ctrl|Add0~8_combout\,
	cout => \servo9_ctrl|Add0~9\);

-- Location: LCCOMB_X15_Y13_N0
\servo9_ctrl|hold_timer[4]~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|hold_timer[4]~16_combout\ = (\servo9_ctrl|hold_timer[0]~21_combout\ & ((\servo9_ctrl|Add0~8_combout\) # ((\servo9_ctrl|hold_timer\(4) & !\servo9_ctrl|Selector0~1_combout\)))) # (!\servo9_ctrl|hold_timer[0]~21_combout\ & 
-- (((\servo9_ctrl|hold_timer\(4) & !\servo9_ctrl|Selector0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer[0]~21_combout\,
	datab => \servo9_ctrl|Add0~8_combout\,
	datac => \servo9_ctrl|hold_timer\(4),
	datad => \servo9_ctrl|Selector0~1_combout\,
	combout => \servo9_ctrl|hold_timer[4]~16_combout\);

-- Location: FF_X15_Y13_N1
\servo9_ctrl|hold_timer[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|hold_timer[4]~16_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(4));

-- Location: LCCOMB_X16_Y13_N16
\servo9_ctrl|Add0~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~10_combout\ = (\servo9_ctrl|hold_timer\(5) & (\servo9_ctrl|Add0~9\ & VCC)) # (!\servo9_ctrl|hold_timer\(5) & (!\servo9_ctrl|Add0~9\))
-- \servo9_ctrl|Add0~11\ = CARRY((!\servo9_ctrl|hold_timer\(5) & !\servo9_ctrl|Add0~9\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|hold_timer\(5),
	datad => VCC,
	cin => \servo9_ctrl|Add0~9\,
	combout => \servo9_ctrl|Add0~10_combout\,
	cout => \servo9_ctrl|Add0~11\);

-- Location: LCCOMB_X15_Y13_N22
\servo9_ctrl|hold_timer[5]~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|hold_timer[5]~15_combout\ = (\servo9_ctrl|hold_timer[0]~21_combout\ & ((\servo9_ctrl|Add0~10_combout\) # ((\servo9_ctrl|hold_timer\(5) & !\servo9_ctrl|Selector0~1_combout\)))) # (!\servo9_ctrl|hold_timer[0]~21_combout\ & 
-- (((\servo9_ctrl|hold_timer\(5) & !\servo9_ctrl|Selector0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer[0]~21_combout\,
	datab => \servo9_ctrl|Add0~10_combout\,
	datac => \servo9_ctrl|hold_timer\(5),
	datad => \servo9_ctrl|Selector0~1_combout\,
	combout => \servo9_ctrl|hold_timer[5]~15_combout\);

-- Location: FF_X15_Y13_N23
\servo9_ctrl|hold_timer[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|hold_timer[5]~15_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(5));

-- Location: LCCOMB_X16_Y13_N18
\servo9_ctrl|Add0~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~12_combout\ = (\servo9_ctrl|hold_timer\(6) & ((GND) # (!\servo9_ctrl|Add0~11\))) # (!\servo9_ctrl|hold_timer\(6) & (\servo9_ctrl|Add0~11\ $ (GND)))
-- \servo9_ctrl|Add0~13\ = CARRY((\servo9_ctrl|hold_timer\(6)) # (!\servo9_ctrl|Add0~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|hold_timer\(6),
	datad => VCC,
	cin => \servo9_ctrl|Add0~11\,
	combout => \servo9_ctrl|Add0~12_combout\,
	cout => \servo9_ctrl|Add0~13\);

-- Location: LCCOMB_X15_Y13_N20
\servo9_ctrl|hold_timer[6]~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|hold_timer[6]~14_combout\ = (\servo9_ctrl|hold_timer[0]~21_combout\ & ((\servo9_ctrl|Add0~12_combout\) # ((\servo9_ctrl|hold_timer\(6) & !\servo9_ctrl|Selector0~1_combout\)))) # (!\servo9_ctrl|hold_timer[0]~21_combout\ & 
-- (((\servo9_ctrl|hold_timer\(6) & !\servo9_ctrl|Selector0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer[0]~21_combout\,
	datab => \servo9_ctrl|Add0~12_combout\,
	datac => \servo9_ctrl|hold_timer\(6),
	datad => \servo9_ctrl|Selector0~1_combout\,
	combout => \servo9_ctrl|hold_timer[6]~14_combout\);

-- Location: FF_X15_Y13_N21
\servo9_ctrl|hold_timer[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|hold_timer[6]~14_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(6));

-- Location: LCCOMB_X15_Y13_N30
\servo9_ctrl|LessThan0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|LessThan0~6_combout\ = (\servo9_ctrl|hold_timer\(5)) # ((\servo9_ctrl|hold_timer\(6)) # ((\servo9_ctrl|hold_timer\(3)) # (\servo9_ctrl|hold_timer\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer\(5),
	datab => \servo9_ctrl|hold_timer\(6),
	datac => \servo9_ctrl|hold_timer\(3),
	datad => \servo9_ctrl|hold_timer\(4),
	combout => \servo9_ctrl|LessThan0~6_combout\);

-- Location: LCCOMB_X15_Y13_N18
\servo9_ctrl|LessThan0~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|LessThan0~7_combout\ = (\servo9_ctrl|hold_timer\(2)) # ((\servo9_ctrl|hold_timer\(0)) # (\servo9_ctrl|hold_timer\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer\(2),
	datab => \servo9_ctrl|hold_timer\(0),
	datad => \servo9_ctrl|hold_timer\(1),
	combout => \servo9_ctrl|LessThan0~7_combout\);

-- Location: LCCOMB_X15_Y12_N10
\servo9_ctrl|hold_timer[19]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|hold_timer[19]~2_combout\ = ((!\servo9_ctrl|LessThan0~8_combout\ & ((\servo9_ctrl|servo_state.MOVING_TO_180~q\) # (\servo9_ctrl|servo_state.MOVING_TO_0~q\)))) # (!\servo9_ctrl|pwm_active~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|servo_state.MOVING_TO_180~q\,
	datab => \servo9_ctrl|pwm_active~q\,
	datac => \servo9_ctrl|servo_state.MOVING_TO_0~q\,
	datad => \servo9_ctrl|LessThan0~8_combout\,
	combout => \servo9_ctrl|hold_timer[19]~2_combout\);

-- Location: LCCOMB_X15_Y12_N8
\servo9_ctrl|Selector2~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Selector2~1_combout\ = (\servo9_ctrl|servo_state.HOLDING_180~q\ & !\servo9_ctrl|LessThan0~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \servo9_ctrl|servo_state.HOLDING_180~q\,
	datad => \servo9_ctrl|LessThan0~8_combout\,
	combout => \servo9_ctrl|Selector2~1_combout\);

-- Location: LCCOMB_X16_Y13_N20
\servo9_ctrl|Add0~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~14_combout\ = (\servo9_ctrl|hold_timer\(7) & (\servo9_ctrl|Add0~13\ & VCC)) # (!\servo9_ctrl|hold_timer\(7) & (!\servo9_ctrl|Add0~13\))
-- \servo9_ctrl|Add0~15\ = CARRY((!\servo9_ctrl|hold_timer\(7) & !\servo9_ctrl|Add0~13\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer\(7),
	datad => VCC,
	cin => \servo9_ctrl|Add0~13\,
	combout => \servo9_ctrl|Add0~14_combout\,
	cout => \servo9_ctrl|Add0~15\);

-- Location: LCCOMB_X15_Y12_N14
\servo9_ctrl|Selector27~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Selector27~0_combout\ = (!\servo9_ctrl|Selector2~1_combout\ & ((\servo9_ctrl|hold_timer[19]~2_combout\ & (\servo9_ctrl|pwm_active~q\)) # (!\servo9_ctrl|hold_timer[19]~2_combout\ & ((\servo9_ctrl|Add0~14_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110100001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer[19]~2_combout\,
	datab => \servo9_ctrl|pwm_active~q\,
	datac => \servo9_ctrl|Selector2~1_combout\,
	datad => \servo9_ctrl|Add0~14_combout\,
	combout => \servo9_ctrl|Selector27~0_combout\);

-- Location: FF_X15_Y12_N15
\servo9_ctrl|hold_timer[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|Selector27~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \servo9_ctrl|Selector0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(7));

-- Location: LCCOMB_X16_Y13_N22
\servo9_ctrl|Add0~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~16_combout\ = (\servo9_ctrl|hold_timer\(8) & ((GND) # (!\servo9_ctrl|Add0~15\))) # (!\servo9_ctrl|hold_timer\(8) & (\servo9_ctrl|Add0~15\ $ (GND)))
-- \servo9_ctrl|Add0~17\ = CARRY((\servo9_ctrl|hold_timer\(8)) # (!\servo9_ctrl|Add0~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer\(8),
	datad => VCC,
	cin => \servo9_ctrl|Add0~15\,
	combout => \servo9_ctrl|Add0~16_combout\,
	cout => \servo9_ctrl|Add0~17\);

-- Location: LCCOMB_X15_Y12_N28
\servo9_ctrl|Selector26~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Selector26~0_combout\ = (\servo9_ctrl|Selector2~1_combout\) # ((\servo9_ctrl|hold_timer[19]~2_combout\ & (!\servo9_ctrl|pwm_active~q\)) # (!\servo9_ctrl|hold_timer[19]~2_combout\ & ((\servo9_ctrl|Add0~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011111110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer[19]~2_combout\,
	datab => \servo9_ctrl|pwm_active~q\,
	datac => \servo9_ctrl|Selector2~1_combout\,
	datad => \servo9_ctrl|Add0~16_combout\,
	combout => \servo9_ctrl|Selector26~0_combout\);

-- Location: FF_X15_Y12_N29
\servo9_ctrl|hold_timer[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|Selector26~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \servo9_ctrl|Selector0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(8));

-- Location: LCCOMB_X16_Y13_N24
\servo9_ctrl|Add0~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~18_combout\ = (\servo9_ctrl|hold_timer\(9) & (\servo9_ctrl|Add0~17\ & VCC)) # (!\servo9_ctrl|hold_timer\(9) & (!\servo9_ctrl|Add0~17\))
-- \servo9_ctrl|Add0~19\ = CARRY((!\servo9_ctrl|hold_timer\(9) & !\servo9_ctrl|Add0~17\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer\(9),
	datad => VCC,
	cin => \servo9_ctrl|Add0~17\,
	combout => \servo9_ctrl|Add0~18_combout\,
	cout => \servo9_ctrl|Add0~19\);

-- Location: LCCOMB_X15_Y13_N14
\servo9_ctrl|hold_timer[9]~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|hold_timer[9]~13_combout\ = (\servo9_ctrl|hold_timer[0]~21_combout\ & ((\servo9_ctrl|Add0~18_combout\) # ((\servo9_ctrl|hold_timer\(9) & !\servo9_ctrl|Selector0~1_combout\)))) # (!\servo9_ctrl|hold_timer[0]~21_combout\ & 
-- (((\servo9_ctrl|hold_timer\(9) & !\servo9_ctrl|Selector0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer[0]~21_combout\,
	datab => \servo9_ctrl|Add0~18_combout\,
	datac => \servo9_ctrl|hold_timer\(9),
	datad => \servo9_ctrl|Selector0~1_combout\,
	combout => \servo9_ctrl|hold_timer[9]~13_combout\);

-- Location: FF_X15_Y13_N15
\servo9_ctrl|hold_timer[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|hold_timer[9]~13_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(9));

-- Location: LCCOMB_X16_Y13_N26
\servo9_ctrl|Add0~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~20_combout\ = (\servo9_ctrl|hold_timer\(10) & ((GND) # (!\servo9_ctrl|Add0~19\))) # (!\servo9_ctrl|hold_timer\(10) & (\servo9_ctrl|Add0~19\ $ (GND)))
-- \servo9_ctrl|Add0~21\ = CARRY((\servo9_ctrl|hold_timer\(10)) # (!\servo9_ctrl|Add0~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|hold_timer\(10),
	datad => VCC,
	cin => \servo9_ctrl|Add0~19\,
	combout => \servo9_ctrl|Add0~20_combout\,
	cout => \servo9_ctrl|Add0~21\);

-- Location: LCCOMB_X16_Y13_N2
\servo9_ctrl|hold_timer[10]~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|hold_timer[10]~12_combout\ = (\servo9_ctrl|Add0~20_combout\ & ((\servo9_ctrl|hold_timer[0]~21_combout\) # ((\servo9_ctrl|hold_timer\(10) & !\servo9_ctrl|Selector0~1_combout\)))) # (!\servo9_ctrl|Add0~20_combout\ & 
-- (((\servo9_ctrl|hold_timer\(10) & !\servo9_ctrl|Selector0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|Add0~20_combout\,
	datab => \servo9_ctrl|hold_timer[0]~21_combout\,
	datac => \servo9_ctrl|hold_timer\(10),
	datad => \servo9_ctrl|Selector0~1_combout\,
	combout => \servo9_ctrl|hold_timer[10]~12_combout\);

-- Location: FF_X16_Y13_N3
\servo9_ctrl|hold_timer[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|hold_timer[10]~12_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(10));

-- Location: LCCOMB_X16_Y13_N4
\servo9_ctrl|LessThan0~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|LessThan0~5_combout\ = (\servo9_ctrl|hold_timer\(9)) # ((\servo9_ctrl|hold_timer\(10)) # ((\servo9_ctrl|hold_timer\(8)) # (\servo9_ctrl|hold_timer\(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer\(9),
	datab => \servo9_ctrl|hold_timer\(10),
	datac => \servo9_ctrl|hold_timer\(8),
	datad => \servo9_ctrl|hold_timer\(7),
	combout => \servo9_ctrl|LessThan0~5_combout\);

-- Location: LCCOMB_X16_Y13_N28
\servo9_ctrl|Add0~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~22_combout\ = (\servo9_ctrl|hold_timer\(11) & (\servo9_ctrl|Add0~21\ & VCC)) # (!\servo9_ctrl|hold_timer\(11) & (!\servo9_ctrl|Add0~21\))
-- \servo9_ctrl|Add0~23\ = CARRY((!\servo9_ctrl|hold_timer\(11) & !\servo9_ctrl|Add0~21\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|hold_timer\(11),
	datad => VCC,
	cin => \servo9_ctrl|Add0~21\,
	combout => \servo9_ctrl|Add0~22_combout\,
	cout => \servo9_ctrl|Add0~23\);

-- Location: LCCOMB_X16_Y13_N0
\servo9_ctrl|hold_timer[11]~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|hold_timer[11]~11_combout\ = (\servo9_ctrl|Selector0~1_combout\ & (\servo9_ctrl|Add0~22_combout\ & ((\servo9_ctrl|hold_timer[0]~21_combout\)))) # (!\servo9_ctrl|Selector0~1_combout\ & ((\servo9_ctrl|hold_timer\(11)) # 
-- ((\servo9_ctrl|Add0~22_combout\ & \servo9_ctrl|hold_timer[0]~21_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|Selector0~1_combout\,
	datab => \servo9_ctrl|Add0~22_combout\,
	datac => \servo9_ctrl|hold_timer\(11),
	datad => \servo9_ctrl|hold_timer[0]~21_combout\,
	combout => \servo9_ctrl|hold_timer[11]~11_combout\);

-- Location: FF_X16_Y13_N1
\servo9_ctrl|hold_timer[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|hold_timer[11]~11_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(11));

-- Location: LCCOMB_X16_Y13_N30
\servo9_ctrl|Add0~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~24_combout\ = (\servo9_ctrl|hold_timer\(12) & ((GND) # (!\servo9_ctrl|Add0~23\))) # (!\servo9_ctrl|hold_timer\(12) & (\servo9_ctrl|Add0~23\ $ (GND)))
-- \servo9_ctrl|Add0~25\ = CARRY((\servo9_ctrl|hold_timer\(12)) # (!\servo9_ctrl|Add0~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|hold_timer\(12),
	datad => VCC,
	cin => \servo9_ctrl|Add0~23\,
	combout => \servo9_ctrl|Add0~24_combout\,
	cout => \servo9_ctrl|Add0~25\);

-- Location: LCCOMB_X15_Y12_N4
\servo9_ctrl|Selector22~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Selector22~0_combout\ = (!\servo9_ctrl|Selector2~1_combout\ & ((\servo9_ctrl|hold_timer[19]~2_combout\ & ((\servo9_ctrl|pwm_active~q\))) # (!\servo9_ctrl|hold_timer[19]~2_combout\ & (\servo9_ctrl|Add0~24_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer[19]~2_combout\,
	datab => \servo9_ctrl|Selector2~1_combout\,
	datac => \servo9_ctrl|Add0~24_combout\,
	datad => \servo9_ctrl|pwm_active~q\,
	combout => \servo9_ctrl|Selector22~0_combout\);

-- Location: FF_X15_Y12_N5
\servo9_ctrl|hold_timer[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|Selector22~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \servo9_ctrl|Selector0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(12));

-- Location: LCCOMB_X16_Y12_N0
\servo9_ctrl|Add0~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~26_combout\ = (\servo9_ctrl|hold_timer\(13) & (\servo9_ctrl|Add0~25\ & VCC)) # (!\servo9_ctrl|hold_timer\(13) & (!\servo9_ctrl|Add0~25\))
-- \servo9_ctrl|Add0~27\ = CARRY((!\servo9_ctrl|hold_timer\(13) & !\servo9_ctrl|Add0~25\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer\(13),
	datad => VCC,
	cin => \servo9_ctrl|Add0~25\,
	combout => \servo9_ctrl|Add0~26_combout\,
	cout => \servo9_ctrl|Add0~27\);

-- Location: LCCOMB_X15_Y13_N10
\servo9_ctrl|hold_timer[20]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|hold_timer[20]~3_combout\ = ((!\servo9_ctrl|servo_state.HOLDING_0~q\ & !\servo9_ctrl|LessThan0~8_combout\)) # (!\servo9_ctrl|pwm_active~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|pwm_active~q\,
	datab => \servo9_ctrl|servo_state.HOLDING_0~q\,
	datad => \servo9_ctrl|LessThan0~8_combout\,
	combout => \servo9_ctrl|hold_timer[20]~3_combout\);

-- Location: LCCOMB_X15_Y13_N8
\servo9_ctrl|hold_timer[13]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|hold_timer[13]~10_combout\ = (\servo9_ctrl|Selector0~1_combout\ & ((\servo9_ctrl|Add0~26_combout\) # ((\servo9_ctrl|hold_timer[20]~3_combout\)))) # (!\servo9_ctrl|Selector0~1_combout\ & (((\servo9_ctrl|hold_timer\(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|Selector0~1_combout\,
	datab => \servo9_ctrl|Add0~26_combout\,
	datac => \servo9_ctrl|hold_timer\(13),
	datad => \servo9_ctrl|hold_timer[20]~3_combout\,
	combout => \servo9_ctrl|hold_timer[13]~10_combout\);

-- Location: FF_X15_Y13_N9
\servo9_ctrl|hold_timer[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|hold_timer[13]~10_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(13));

-- Location: LCCOMB_X16_Y12_N2
\servo9_ctrl|Add0~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~28_combout\ = (\servo9_ctrl|hold_timer\(14) & ((GND) # (!\servo9_ctrl|Add0~27\))) # (!\servo9_ctrl|hold_timer\(14) & (\servo9_ctrl|Add0~27\ $ (GND)))
-- \servo9_ctrl|Add0~29\ = CARRY((\servo9_ctrl|hold_timer\(14)) # (!\servo9_ctrl|Add0~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer\(14),
	datad => VCC,
	cin => \servo9_ctrl|Add0~27\,
	combout => \servo9_ctrl|Add0~28_combout\,
	cout => \servo9_ctrl|Add0~29\);

-- Location: LCCOMB_X17_Y12_N6
\servo9_ctrl|hold_timer[14]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|hold_timer[14]~9_combout\ = (\servo9_ctrl|Selector0~1_combout\ & ((\servo9_ctrl|hold_timer[20]~3_combout\) # ((\servo9_ctrl|Add0~28_combout\)))) # (!\servo9_ctrl|Selector0~1_combout\ & (((\servo9_ctrl|hold_timer\(14)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer[20]~3_combout\,
	datab => \servo9_ctrl|Selector0~1_combout\,
	datac => \servo9_ctrl|hold_timer\(14),
	datad => \servo9_ctrl|Add0~28_combout\,
	combout => \servo9_ctrl|hold_timer[14]~9_combout\);

-- Location: FF_X17_Y12_N7
\servo9_ctrl|hold_timer[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|hold_timer[14]~9_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(14));

-- Location: LCCOMB_X16_Y12_N30
\servo9_ctrl|LessThan0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|LessThan0~3_combout\ = (\servo9_ctrl|hold_timer\(11)) # ((\servo9_ctrl|hold_timer\(12)) # ((\servo9_ctrl|hold_timer\(13)) # (\servo9_ctrl|hold_timer\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer\(11),
	datab => \servo9_ctrl|hold_timer\(12),
	datac => \servo9_ctrl|hold_timer\(13),
	datad => \servo9_ctrl|hold_timer\(14),
	combout => \servo9_ctrl|LessThan0~3_combout\);

-- Location: LCCOMB_X16_Y12_N4
\servo9_ctrl|Add0~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~30_combout\ = (\servo9_ctrl|hold_timer\(15) & (\servo9_ctrl|Add0~29\ & VCC)) # (!\servo9_ctrl|hold_timer\(15) & (!\servo9_ctrl|Add0~29\))
-- \servo9_ctrl|Add0~31\ = CARRY((!\servo9_ctrl|hold_timer\(15) & !\servo9_ctrl|Add0~29\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer\(15),
	datad => VCC,
	cin => \servo9_ctrl|Add0~29\,
	combout => \servo9_ctrl|Add0~30_combout\,
	cout => \servo9_ctrl|Add0~31\);

-- Location: LCCOMB_X17_Y12_N20
\servo9_ctrl|hold_timer[15]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|hold_timer[15]~8_combout\ = (\servo9_ctrl|Selector0~1_combout\ & ((\servo9_ctrl|hold_timer[20]~3_combout\) # ((\servo9_ctrl|Add0~30_combout\)))) # (!\servo9_ctrl|Selector0~1_combout\ & (((\servo9_ctrl|hold_timer\(15)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer[20]~3_combout\,
	datab => \servo9_ctrl|Add0~30_combout\,
	datac => \servo9_ctrl|hold_timer\(15),
	datad => \servo9_ctrl|Selector0~1_combout\,
	combout => \servo9_ctrl|hold_timer[15]~8_combout\);

-- Location: FF_X17_Y12_N21
\servo9_ctrl|hold_timer[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|hold_timer[15]~8_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(15));

-- Location: LCCOMB_X16_Y12_N6
\servo9_ctrl|Add0~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~32_combout\ = (\servo9_ctrl|hold_timer\(16) & ((GND) # (!\servo9_ctrl|Add0~31\))) # (!\servo9_ctrl|hold_timer\(16) & (\servo9_ctrl|Add0~31\ $ (GND)))
-- \servo9_ctrl|Add0~33\ = CARRY((\servo9_ctrl|hold_timer\(16)) # (!\servo9_ctrl|Add0~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|hold_timer\(16),
	datad => VCC,
	cin => \servo9_ctrl|Add0~31\,
	combout => \servo9_ctrl|Add0~32_combout\,
	cout => \servo9_ctrl|Add0~33\);

-- Location: LCCOMB_X15_Y12_N2
\servo9_ctrl|Selector18~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Selector18~0_combout\ = (\servo9_ctrl|Selector2~1_combout\) # ((\servo9_ctrl|hold_timer[19]~2_combout\ & (!\servo9_ctrl|pwm_active~q\)) # (!\servo9_ctrl|hold_timer[19]~2_combout\ & ((\servo9_ctrl|Add0~32_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011111110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer[19]~2_combout\,
	datab => \servo9_ctrl|pwm_active~q\,
	datac => \servo9_ctrl|Selector2~1_combout\,
	datad => \servo9_ctrl|Add0~32_combout\,
	combout => \servo9_ctrl|Selector18~0_combout\);

-- Location: FF_X15_Y12_N3
\servo9_ctrl|hold_timer[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|Selector18~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \servo9_ctrl|Selector0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(16));

-- Location: LCCOMB_X16_Y12_N8
\servo9_ctrl|Add0~34\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~34_combout\ = (\servo9_ctrl|hold_timer\(17) & (\servo9_ctrl|Add0~33\ & VCC)) # (!\servo9_ctrl|hold_timer\(17) & (!\servo9_ctrl|Add0~33\))
-- \servo9_ctrl|Add0~35\ = CARRY((!\servo9_ctrl|hold_timer\(17) & !\servo9_ctrl|Add0~33\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|hold_timer\(17),
	datad => VCC,
	cin => \servo9_ctrl|Add0~33\,
	combout => \servo9_ctrl|Add0~34_combout\,
	cout => \servo9_ctrl|Add0~35\);

-- Location: LCCOMB_X15_Y12_N30
\servo9_ctrl|Selector17~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Selector17~0_combout\ = (!\servo9_ctrl|Selector2~1_combout\ & ((\servo9_ctrl|hold_timer[19]~2_combout\ & ((\servo9_ctrl|pwm_active~q\))) # (!\servo9_ctrl|hold_timer[19]~2_combout\ & (\servo9_ctrl|Add0~34_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer[19]~2_combout\,
	datab => \servo9_ctrl|Selector2~1_combout\,
	datac => \servo9_ctrl|Add0~34_combout\,
	datad => \servo9_ctrl|pwm_active~q\,
	combout => \servo9_ctrl|Selector17~0_combout\);

-- Location: FF_X15_Y12_N31
\servo9_ctrl|hold_timer[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|Selector17~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \servo9_ctrl|Selector0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(17));

-- Location: LCCOMB_X16_Y12_N10
\servo9_ctrl|Add0~36\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~36_combout\ = (\servo9_ctrl|hold_timer\(18) & ((GND) # (!\servo9_ctrl|Add0~35\))) # (!\servo9_ctrl|hold_timer\(18) & (\servo9_ctrl|Add0~35\ $ (GND)))
-- \servo9_ctrl|Add0~37\ = CARRY((\servo9_ctrl|hold_timer\(18)) # (!\servo9_ctrl|Add0~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|hold_timer\(18),
	datad => VCC,
	cin => \servo9_ctrl|Add0~35\,
	combout => \servo9_ctrl|Add0~36_combout\,
	cout => \servo9_ctrl|Add0~37\);

-- Location: LCCOMB_X15_Y12_N6
\servo9_ctrl|Selector16~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Selector16~0_combout\ = (\servo9_ctrl|Selector2~1_combout\) # ((\servo9_ctrl|hold_timer[19]~2_combout\ & ((!\servo9_ctrl|pwm_active~q\))) # (!\servo9_ctrl|hold_timer[19]~2_combout\ & (\servo9_ctrl|Add0~36_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer[19]~2_combout\,
	datab => \servo9_ctrl|Selector2~1_combout\,
	datac => \servo9_ctrl|Add0~36_combout\,
	datad => \servo9_ctrl|pwm_active~q\,
	combout => \servo9_ctrl|Selector16~0_combout\);

-- Location: FF_X15_Y12_N7
\servo9_ctrl|hold_timer[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|Selector16~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \servo9_ctrl|Selector0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(18));

-- Location: LCCOMB_X16_Y12_N12
\servo9_ctrl|Add0~38\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~38_combout\ = (\servo9_ctrl|hold_timer\(19) & (\servo9_ctrl|Add0~37\ & VCC)) # (!\servo9_ctrl|hold_timer\(19) & (!\servo9_ctrl|Add0~37\))
-- \servo9_ctrl|Add0~39\ = CARRY((!\servo9_ctrl|hold_timer\(19) & !\servo9_ctrl|Add0~37\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|hold_timer\(19),
	datad => VCC,
	cin => \servo9_ctrl|Add0~37\,
	combout => \servo9_ctrl|Add0~38_combout\,
	cout => \servo9_ctrl|Add0~39\);

-- Location: LCCOMB_X15_Y12_N20
\servo9_ctrl|Selector15~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Selector15~0_combout\ = (!\servo9_ctrl|Selector2~1_combout\ & ((\servo9_ctrl|hold_timer[19]~2_combout\ & ((\servo9_ctrl|pwm_active~q\))) # (!\servo9_ctrl|hold_timer[19]~2_combout\ & (\servo9_ctrl|Add0~38_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer[19]~2_combout\,
	datab => \servo9_ctrl|Selector2~1_combout\,
	datac => \servo9_ctrl|Add0~38_combout\,
	datad => \servo9_ctrl|pwm_active~q\,
	combout => \servo9_ctrl|Selector15~0_combout\);

-- Location: FF_X15_Y12_N21
\servo9_ctrl|hold_timer[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|Selector15~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \servo9_ctrl|Selector0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(19));

-- Location: LCCOMB_X16_Y12_N14
\servo9_ctrl|Add0~40\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~40_combout\ = (\servo9_ctrl|hold_timer\(20) & ((GND) # (!\servo9_ctrl|Add0~39\))) # (!\servo9_ctrl|hold_timer\(20) & (\servo9_ctrl|Add0~39\ $ (GND)))
-- \servo9_ctrl|Add0~41\ = CARRY((\servo9_ctrl|hold_timer\(20)) # (!\servo9_ctrl|Add0~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer\(20),
	datad => VCC,
	cin => \servo9_ctrl|Add0~39\,
	combout => \servo9_ctrl|Add0~40_combout\,
	cout => \servo9_ctrl|Add0~41\);

-- Location: LCCOMB_X17_Y12_N2
\servo9_ctrl|hold_timer[20]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|hold_timer[20]~7_combout\ = (\servo9_ctrl|Selector0~1_combout\ & ((\servo9_ctrl|hold_timer[20]~3_combout\) # ((\servo9_ctrl|Add0~40_combout\)))) # (!\servo9_ctrl|Selector0~1_combout\ & (((\servo9_ctrl|hold_timer\(20)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer[20]~3_combout\,
	datab => \servo9_ctrl|Selector0~1_combout\,
	datac => \servo9_ctrl|hold_timer\(20),
	datad => \servo9_ctrl|Add0~40_combout\,
	combout => \servo9_ctrl|hold_timer[20]~7_combout\);

-- Location: FF_X17_Y12_N3
\servo9_ctrl|hold_timer[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|hold_timer[20]~7_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(20));

-- Location: LCCOMB_X16_Y12_N16
\servo9_ctrl|Add0~42\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~42_combout\ = (\servo9_ctrl|hold_timer\(21) & (\servo9_ctrl|Add0~41\ & VCC)) # (!\servo9_ctrl|hold_timer\(21) & (!\servo9_ctrl|Add0~41\))
-- \servo9_ctrl|Add0~43\ = CARRY((!\servo9_ctrl|hold_timer\(21) & !\servo9_ctrl|Add0~41\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer\(21),
	datad => VCC,
	cin => \servo9_ctrl|Add0~41\,
	combout => \servo9_ctrl|Add0~42_combout\,
	cout => \servo9_ctrl|Add0~43\);

-- Location: LCCOMB_X17_Y12_N4
\servo9_ctrl|hold_timer[21]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|hold_timer[21]~6_combout\ = (\servo9_ctrl|Selector0~1_combout\ & ((\servo9_ctrl|hold_timer[20]~3_combout\) # ((\servo9_ctrl|Add0~42_combout\)))) # (!\servo9_ctrl|Selector0~1_combout\ & (((\servo9_ctrl|hold_timer\(21)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer[20]~3_combout\,
	datab => \servo9_ctrl|Add0~42_combout\,
	datac => \servo9_ctrl|hold_timer\(21),
	datad => \servo9_ctrl|Selector0~1_combout\,
	combout => \servo9_ctrl|hold_timer[21]~6_combout\);

-- Location: FF_X17_Y12_N5
\servo9_ctrl|hold_timer[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|hold_timer[21]~6_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(21));

-- Location: LCCOMB_X16_Y12_N18
\servo9_ctrl|Add0~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~44_combout\ = (\servo9_ctrl|hold_timer\(22) & ((GND) # (!\servo9_ctrl|Add0~43\))) # (!\servo9_ctrl|hold_timer\(22) & (\servo9_ctrl|Add0~43\ $ (GND)))
-- \servo9_ctrl|Add0~45\ = CARRY((\servo9_ctrl|hold_timer\(22)) # (!\servo9_ctrl|Add0~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer\(22),
	datad => VCC,
	cin => \servo9_ctrl|Add0~43\,
	combout => \servo9_ctrl|Add0~44_combout\,
	cout => \servo9_ctrl|Add0~45\);

-- Location: LCCOMB_X14_Y12_N8
\servo9_ctrl|hold_timer[22]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|hold_timer[22]~5_combout\ = (\servo9_ctrl|Selector0~1_combout\ & ((\servo9_ctrl|hold_timer[20]~3_combout\) # ((\servo9_ctrl|Add0~44_combout\)))) # (!\servo9_ctrl|Selector0~1_combout\ & (((\servo9_ctrl|hold_timer\(22)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer[20]~3_combout\,
	datab => \servo9_ctrl|Selector0~1_combout\,
	datac => \servo9_ctrl|hold_timer\(22),
	datad => \servo9_ctrl|Add0~44_combout\,
	combout => \servo9_ctrl|hold_timer[22]~5_combout\);

-- Location: FF_X14_Y12_N9
\servo9_ctrl|hold_timer[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|hold_timer[22]~5_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(22));

-- Location: LCCOMB_X16_Y12_N20
\servo9_ctrl|Add0~46\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~46_combout\ = (\servo9_ctrl|hold_timer\(23) & (\servo9_ctrl|Add0~45\ & VCC)) # (!\servo9_ctrl|hold_timer\(23) & (!\servo9_ctrl|Add0~45\))
-- \servo9_ctrl|Add0~47\ = CARRY((!\servo9_ctrl|hold_timer\(23) & !\servo9_ctrl|Add0~45\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|hold_timer\(23),
	datad => VCC,
	cin => \servo9_ctrl|Add0~45\,
	combout => \servo9_ctrl|Add0~46_combout\,
	cout => \servo9_ctrl|Add0~47\);

-- Location: LCCOMB_X15_Y13_N26
\servo9_ctrl|hold_timer[23]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|hold_timer[23]~4_combout\ = (\servo9_ctrl|Selector0~1_combout\ & ((\servo9_ctrl|hold_timer[20]~3_combout\) # ((\servo9_ctrl|Add0~46_combout\)))) # (!\servo9_ctrl|Selector0~1_combout\ & (((\servo9_ctrl|hold_timer\(23)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer[20]~3_combout\,
	datab => \servo9_ctrl|Add0~46_combout\,
	datac => \servo9_ctrl|hold_timer\(23),
	datad => \servo9_ctrl|Selector0~1_combout\,
	combout => \servo9_ctrl|hold_timer[23]~4_combout\);

-- Location: FF_X15_Y13_N27
\servo9_ctrl|hold_timer[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|hold_timer[23]~4_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(23));

-- Location: LCCOMB_X16_Y12_N22
\servo9_ctrl|Add0~48\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~48_combout\ = (\servo9_ctrl|hold_timer\(24) & ((GND) # (!\servo9_ctrl|Add0~47\))) # (!\servo9_ctrl|hold_timer\(24) & (\servo9_ctrl|Add0~47\ $ (GND)))
-- \servo9_ctrl|Add0~49\ = CARRY((\servo9_ctrl|hold_timer\(24)) # (!\servo9_ctrl|Add0~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer\(24),
	datad => VCC,
	cin => \servo9_ctrl|Add0~47\,
	combout => \servo9_ctrl|Add0~48_combout\,
	cout => \servo9_ctrl|Add0~49\);

-- Location: LCCOMB_X15_Y12_N12
\servo9_ctrl|Selector10~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Selector10~0_combout\ = (\servo9_ctrl|Selector2~1_combout\) # ((\servo9_ctrl|hold_timer[19]~2_combout\ & (!\servo9_ctrl|pwm_active~q\)) # (!\servo9_ctrl|hold_timer[19]~2_combout\ & ((\servo9_ctrl|Add0~48_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011111110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer[19]~2_combout\,
	datab => \servo9_ctrl|pwm_active~q\,
	datac => \servo9_ctrl|Selector2~1_combout\,
	datad => \servo9_ctrl|Add0~48_combout\,
	combout => \servo9_ctrl|Selector10~0_combout\);

-- Location: FF_X15_Y12_N13
\servo9_ctrl|hold_timer[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|Selector10~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \servo9_ctrl|Selector0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(24));

-- Location: LCCOMB_X16_Y12_N24
\servo9_ctrl|Add0~50\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~50_combout\ = (\servo9_ctrl|hold_timer\(25) & (\servo9_ctrl|Add0~49\ & VCC)) # (!\servo9_ctrl|hold_timer\(25) & (!\servo9_ctrl|Add0~49\))
-- \servo9_ctrl|Add0~51\ = CARRY((!\servo9_ctrl|hold_timer\(25) & !\servo9_ctrl|Add0~49\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer\(25),
	datad => VCC,
	cin => \servo9_ctrl|Add0~49\,
	combout => \servo9_ctrl|Add0~50_combout\,
	cout => \servo9_ctrl|Add0~51\);

-- Location: LCCOMB_X15_Y12_N26
\servo9_ctrl|Selector9~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Selector9~0_combout\ = (!\servo9_ctrl|Selector2~1_combout\ & ((\servo9_ctrl|hold_timer[19]~2_combout\ & (\servo9_ctrl|pwm_active~q\)) # (!\servo9_ctrl|hold_timer[19]~2_combout\ & ((\servo9_ctrl|Add0~50_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110100001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer[19]~2_combout\,
	datab => \servo9_ctrl|pwm_active~q\,
	datac => \servo9_ctrl|Selector2~1_combout\,
	datad => \servo9_ctrl|Add0~50_combout\,
	combout => \servo9_ctrl|Selector9~0_combout\);

-- Location: FF_X15_Y12_N27
\servo9_ctrl|hold_timer[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|Selector9~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \servo9_ctrl|Selector0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(25));

-- Location: LCCOMB_X16_Y12_N26
\servo9_ctrl|Add0~52\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Add0~52_combout\ = \servo9_ctrl|Add0~51\ $ (\servo9_ctrl|hold_timer\(26))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \servo9_ctrl|hold_timer\(26),
	cin => \servo9_ctrl|Add0~51\,
	combout => \servo9_ctrl|Add0~52_combout\);

-- Location: LCCOMB_X15_Y12_N24
\servo9_ctrl|Selector8~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Selector8~0_combout\ = (\servo9_ctrl|Selector2~1_combout\) # ((\servo9_ctrl|hold_timer[19]~2_combout\ & (!\servo9_ctrl|pwm_active~q\)) # (!\servo9_ctrl|hold_timer[19]~2_combout\ & ((\servo9_ctrl|Add0~52_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011111110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer[19]~2_combout\,
	datab => \servo9_ctrl|pwm_active~q\,
	datac => \servo9_ctrl|Selector2~1_combout\,
	datad => \servo9_ctrl|Add0~52_combout\,
	combout => \servo9_ctrl|Selector8~0_combout\);

-- Location: FF_X15_Y12_N25
\servo9_ctrl|hold_timer[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|Selector8~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \servo9_ctrl|Selector0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|hold_timer\(26));

-- Location: LCCOMB_X15_Y12_N18
\servo9_ctrl|LessThan0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|LessThan0~0_combout\ = (\servo9_ctrl|hold_timer\(24)) # ((\servo9_ctrl|hold_timer\(26)) # ((\servo9_ctrl|hold_timer\(25)) # (\servo9_ctrl|hold_timer\(23))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer\(24),
	datab => \servo9_ctrl|hold_timer\(26),
	datac => \servo9_ctrl|hold_timer\(25),
	datad => \servo9_ctrl|hold_timer\(23),
	combout => \servo9_ctrl|LessThan0~0_combout\);

-- Location: LCCOMB_X15_Y12_N22
\servo9_ctrl|LessThan0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|LessThan0~2_combout\ = (\servo9_ctrl|hold_timer\(18)) # ((\servo9_ctrl|hold_timer\(16)) # ((\servo9_ctrl|hold_timer\(17)) # (\servo9_ctrl|hold_timer\(15))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer\(18),
	datab => \servo9_ctrl|hold_timer\(16),
	datac => \servo9_ctrl|hold_timer\(17),
	datad => \servo9_ctrl|hold_timer\(15),
	combout => \servo9_ctrl|LessThan0~2_combout\);

-- Location: LCCOMB_X16_Y12_N28
\servo9_ctrl|LessThan0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|LessThan0~1_combout\ = (\servo9_ctrl|hold_timer\(21)) # ((\servo9_ctrl|hold_timer\(19)) # ((\servo9_ctrl|hold_timer\(22)) # (\servo9_ctrl|hold_timer\(20))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|hold_timer\(21),
	datab => \servo9_ctrl|hold_timer\(19),
	datac => \servo9_ctrl|hold_timer\(22),
	datad => \servo9_ctrl|hold_timer\(20),
	combout => \servo9_ctrl|LessThan0~1_combout\);

-- Location: LCCOMB_X15_Y12_N16
\servo9_ctrl|LessThan0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|LessThan0~4_combout\ = (\servo9_ctrl|LessThan0~3_combout\) # ((\servo9_ctrl|LessThan0~0_combout\) # ((\servo9_ctrl|LessThan0~2_combout\) # (\servo9_ctrl|LessThan0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|LessThan0~3_combout\,
	datab => \servo9_ctrl|LessThan0~0_combout\,
	datac => \servo9_ctrl|LessThan0~2_combout\,
	datad => \servo9_ctrl|LessThan0~1_combout\,
	combout => \servo9_ctrl|LessThan0~4_combout\);

-- Location: LCCOMB_X15_Y12_N0
\servo9_ctrl|LessThan0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|LessThan0~8_combout\ = (\servo9_ctrl|LessThan0~6_combout\) # ((\servo9_ctrl|LessThan0~7_combout\) # ((\servo9_ctrl|LessThan0~5_combout\) # (\servo9_ctrl|LessThan0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|LessThan0~6_combout\,
	datab => \servo9_ctrl|LessThan0~7_combout\,
	datac => \servo9_ctrl|LessThan0~5_combout\,
	datad => \servo9_ctrl|LessThan0~4_combout\,
	combout => \servo9_ctrl|LessThan0~8_combout\);

-- Location: LCCOMB_X14_Y13_N20
\servo9_ctrl|Selector4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Selector4~0_combout\ = (\servo9_ctrl|Selector1~0_combout\) # ((\servo9_ctrl|pwm_active~q\ & (\servo9_ctrl|servo_state.MOVING_TO_180~q\ & \servo9_ctrl|LessThan0~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|pwm_active~q\,
	datab => \servo9_ctrl|Selector1~0_combout\,
	datac => \servo9_ctrl|servo_state.MOVING_TO_180~q\,
	datad => \servo9_ctrl|LessThan0~8_combout\,
	combout => \servo9_ctrl|Selector4~0_combout\);

-- Location: FF_X14_Y13_N21
\servo9_ctrl|servo_state.MOVING_TO_180\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|Selector4~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|servo_state.MOVING_TO_180~q\);

-- Location: FF_X15_Y12_N9
\servo9_ctrl|servo_state.HOLDING_180\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \servo9_ctrl|servo_state.MOVING_TO_180~q\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \servo9_ctrl|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|servo_state.HOLDING_180~q\);

-- Location: FF_X15_Y12_N11
\servo9_ctrl|servo_state.MOVING_TO_0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \servo9_ctrl|servo_state.HOLDING_180~q\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	ena => \servo9_ctrl|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|servo_state.MOVING_TO_0~q\);

-- Location: LCCOMB_X15_Y13_N4
\servo9_ctrl|servo_state.HOLDING_0~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|servo_state.HOLDING_0~feeder_combout\ = \servo9_ctrl|servo_state.MOVING_TO_0~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \servo9_ctrl|servo_state.MOVING_TO_0~q\,
	combout => \servo9_ctrl|servo_state.HOLDING_0~feeder_combout\);

-- Location: FF_X15_Y13_N5
\servo9_ctrl|servo_state.HOLDING_0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|servo_state.HOLDING_0~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	ena => \servo9_ctrl|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|servo_state.HOLDING_0~q\);

-- Location: LCCOMB_X14_Y13_N14
\servo9_ctrl|Selector0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Selector0~0_combout\ = (\servo9_ctrl|pwm_active~q\) # ((\stocker|dispense9_reg~q\ & !\servo9_ctrl|enable_prev~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \stocker|dispense9_reg~q\,
	datac => \servo9_ctrl|pwm_active~q\,
	datad => \servo9_ctrl|enable_prev~q\,
	combout => \servo9_ctrl|Selector0~0_combout\);

-- Location: LCCOMB_X14_Y13_N8
\servo9_ctrl|Selector0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Selector0~1_combout\ = (\servo9_ctrl|Selector0~0_combout\ & ((\servo9_ctrl|LessThan0~8_combout\) # (!\servo9_ctrl|servo_state.HOLDING_0~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|servo_state.HOLDING_0~q\,
	datac => \servo9_ctrl|Selector0~0_combout\,
	datad => \servo9_ctrl|LessThan0~8_combout\,
	combout => \servo9_ctrl|Selector0~1_combout\);

-- Location: FF_X14_Y13_N15
\servo9_ctrl|pwm_active\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \servo9_ctrl|Selector0~1_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|pwm_active~q\);

-- Location: LCCOMB_X14_Y11_N22
\servo9_ctrl|counter[10]~54\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[10]~54_combout\ = ((!\servo9_ctrl|counter[10]~53_combout\ & !\servo9_ctrl|counter[10]~52_combout\)) # (!\servo9_ctrl|pwm_active~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|counter[10]~53_combout\,
	datac => \servo9_ctrl|counter[10]~52_combout\,
	datad => \servo9_ctrl|pwm_active~q\,
	combout => \servo9_ctrl|counter[10]~54_combout\);

-- Location: FF_X14_Y12_N13
\servo9_ctrl|counter[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|counter[0]~20_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo9_ctrl|counter[10]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|counter\(0));

-- Location: LCCOMB_X14_Y12_N14
\servo9_ctrl|counter[1]~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[1]~22_combout\ = (\servo9_ctrl|counter\(1) & (!\servo9_ctrl|counter[0]~21\)) # (!\servo9_ctrl|counter\(1) & ((\servo9_ctrl|counter[0]~21\) # (GND)))
-- \servo9_ctrl|counter[1]~23\ = CARRY((!\servo9_ctrl|counter[0]~21\) # (!\servo9_ctrl|counter\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|counter\(1),
	datad => VCC,
	cin => \servo9_ctrl|counter[0]~21\,
	combout => \servo9_ctrl|counter[1]~22_combout\,
	cout => \servo9_ctrl|counter[1]~23\);

-- Location: FF_X14_Y12_N15
\servo9_ctrl|counter[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|counter[1]~22_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo9_ctrl|counter[10]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|counter\(1));

-- Location: LCCOMB_X14_Y12_N16
\servo9_ctrl|counter[2]~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[2]~24_combout\ = (\servo9_ctrl|counter\(2) & (\servo9_ctrl|counter[1]~23\ $ (GND))) # (!\servo9_ctrl|counter\(2) & (!\servo9_ctrl|counter[1]~23\ & VCC))
-- \servo9_ctrl|counter[2]~25\ = CARRY((\servo9_ctrl|counter\(2) & !\servo9_ctrl|counter[1]~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|counter\(2),
	datad => VCC,
	cin => \servo9_ctrl|counter[1]~23\,
	combout => \servo9_ctrl|counter[2]~24_combout\,
	cout => \servo9_ctrl|counter[2]~25\);

-- Location: FF_X14_Y12_N17
\servo9_ctrl|counter[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|counter[2]~24_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo9_ctrl|counter[10]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|counter\(2));

-- Location: LCCOMB_X14_Y12_N18
\servo9_ctrl|counter[3]~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[3]~26_combout\ = (\servo9_ctrl|counter\(3) & (!\servo9_ctrl|counter[2]~25\)) # (!\servo9_ctrl|counter\(3) & ((\servo9_ctrl|counter[2]~25\) # (GND)))
-- \servo9_ctrl|counter[3]~27\ = CARRY((!\servo9_ctrl|counter[2]~25\) # (!\servo9_ctrl|counter\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|counter\(3),
	datad => VCC,
	cin => \servo9_ctrl|counter[2]~25\,
	combout => \servo9_ctrl|counter[3]~26_combout\,
	cout => \servo9_ctrl|counter[3]~27\);

-- Location: FF_X14_Y12_N19
\servo9_ctrl|counter[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|counter[3]~26_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo9_ctrl|counter[10]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|counter\(3));

-- Location: LCCOMB_X14_Y12_N20
\servo9_ctrl|counter[4]~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[4]~28_combout\ = (\servo9_ctrl|counter\(4) & (\servo9_ctrl|counter[3]~27\ $ (GND))) # (!\servo9_ctrl|counter\(4) & (!\servo9_ctrl|counter[3]~27\ & VCC))
-- \servo9_ctrl|counter[4]~29\ = CARRY((\servo9_ctrl|counter\(4) & !\servo9_ctrl|counter[3]~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|counter\(4),
	datad => VCC,
	cin => \servo9_ctrl|counter[3]~27\,
	combout => \servo9_ctrl|counter[4]~28_combout\,
	cout => \servo9_ctrl|counter[4]~29\);

-- Location: FF_X14_Y12_N21
\servo9_ctrl|counter[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|counter[4]~28_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo9_ctrl|counter[10]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|counter\(4));

-- Location: LCCOMB_X14_Y12_N22
\servo9_ctrl|counter[5]~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[5]~30_combout\ = (\servo9_ctrl|counter\(5) & (!\servo9_ctrl|counter[4]~29\)) # (!\servo9_ctrl|counter\(5) & ((\servo9_ctrl|counter[4]~29\) # (GND)))
-- \servo9_ctrl|counter[5]~31\ = CARRY((!\servo9_ctrl|counter[4]~29\) # (!\servo9_ctrl|counter\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|counter\(5),
	datad => VCC,
	cin => \servo9_ctrl|counter[4]~29\,
	combout => \servo9_ctrl|counter[5]~30_combout\,
	cout => \servo9_ctrl|counter[5]~31\);

-- Location: FF_X14_Y12_N23
\servo9_ctrl|counter[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|counter[5]~30_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo9_ctrl|counter[10]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|counter\(5));

-- Location: LCCOMB_X14_Y12_N24
\servo9_ctrl|counter[6]~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[6]~32_combout\ = (\servo9_ctrl|counter\(6) & (\servo9_ctrl|counter[5]~31\ $ (GND))) # (!\servo9_ctrl|counter\(6) & (!\servo9_ctrl|counter[5]~31\ & VCC))
-- \servo9_ctrl|counter[6]~33\ = CARRY((\servo9_ctrl|counter\(6) & !\servo9_ctrl|counter[5]~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|counter\(6),
	datad => VCC,
	cin => \servo9_ctrl|counter[5]~31\,
	combout => \servo9_ctrl|counter[6]~32_combout\,
	cout => \servo9_ctrl|counter[6]~33\);

-- Location: FF_X14_Y12_N25
\servo9_ctrl|counter[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|counter[6]~32_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo9_ctrl|counter[10]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|counter\(6));

-- Location: LCCOMB_X14_Y12_N26
\servo9_ctrl|counter[7]~34\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[7]~34_combout\ = (\servo9_ctrl|counter\(7) & (!\servo9_ctrl|counter[6]~33\)) # (!\servo9_ctrl|counter\(7) & ((\servo9_ctrl|counter[6]~33\) # (GND)))
-- \servo9_ctrl|counter[7]~35\ = CARRY((!\servo9_ctrl|counter[6]~33\) # (!\servo9_ctrl|counter\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|counter\(7),
	datad => VCC,
	cin => \servo9_ctrl|counter[6]~33\,
	combout => \servo9_ctrl|counter[7]~34_combout\,
	cout => \servo9_ctrl|counter[7]~35\);

-- Location: FF_X14_Y12_N27
\servo9_ctrl|counter[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|counter[7]~34_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo9_ctrl|counter[10]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|counter\(7));

-- Location: LCCOMB_X14_Y12_N28
\servo9_ctrl|counter[8]~36\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[8]~36_combout\ = (\servo9_ctrl|counter\(8) & (\servo9_ctrl|counter[7]~35\ $ (GND))) # (!\servo9_ctrl|counter\(8) & (!\servo9_ctrl|counter[7]~35\ & VCC))
-- \servo9_ctrl|counter[8]~37\ = CARRY((\servo9_ctrl|counter\(8) & !\servo9_ctrl|counter[7]~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|counter\(8),
	datad => VCC,
	cin => \servo9_ctrl|counter[7]~35\,
	combout => \servo9_ctrl|counter[8]~36_combout\,
	cout => \servo9_ctrl|counter[8]~37\);

-- Location: FF_X14_Y12_N29
\servo9_ctrl|counter[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|counter[8]~36_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo9_ctrl|counter[10]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|counter\(8));

-- Location: LCCOMB_X14_Y12_N30
\servo9_ctrl|counter[9]~38\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[9]~38_combout\ = (\servo9_ctrl|counter\(9) & (!\servo9_ctrl|counter[8]~37\)) # (!\servo9_ctrl|counter\(9) & ((\servo9_ctrl|counter[8]~37\) # (GND)))
-- \servo9_ctrl|counter[9]~39\ = CARRY((!\servo9_ctrl|counter[8]~37\) # (!\servo9_ctrl|counter\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|counter\(9),
	datad => VCC,
	cin => \servo9_ctrl|counter[8]~37\,
	combout => \servo9_ctrl|counter[9]~38_combout\,
	cout => \servo9_ctrl|counter[9]~39\);

-- Location: FF_X14_Y12_N31
\servo9_ctrl|counter[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|counter[9]~38_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo9_ctrl|counter[10]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|counter\(9));

-- Location: LCCOMB_X14_Y11_N0
\servo9_ctrl|counter[10]~40\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[10]~40_combout\ = (\servo9_ctrl|counter\(10) & (\servo9_ctrl|counter[9]~39\ $ (GND))) # (!\servo9_ctrl|counter\(10) & (!\servo9_ctrl|counter[9]~39\ & VCC))
-- \servo9_ctrl|counter[10]~41\ = CARRY((\servo9_ctrl|counter\(10) & !\servo9_ctrl|counter[9]~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|counter\(10),
	datad => VCC,
	cin => \servo9_ctrl|counter[9]~39\,
	combout => \servo9_ctrl|counter[10]~40_combout\,
	cout => \servo9_ctrl|counter[10]~41\);

-- Location: FF_X14_Y11_N1
\servo9_ctrl|counter[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|counter[10]~40_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo9_ctrl|counter[10]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|counter\(10));

-- Location: LCCOMB_X14_Y11_N2
\servo9_ctrl|counter[11]~42\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[11]~42_combout\ = (\servo9_ctrl|counter\(11) & (!\servo9_ctrl|counter[10]~41\)) # (!\servo9_ctrl|counter\(11) & ((\servo9_ctrl|counter[10]~41\) # (GND)))
-- \servo9_ctrl|counter[11]~43\ = CARRY((!\servo9_ctrl|counter[10]~41\) # (!\servo9_ctrl|counter\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|counter\(11),
	datad => VCC,
	cin => \servo9_ctrl|counter[10]~41\,
	combout => \servo9_ctrl|counter[11]~42_combout\,
	cout => \servo9_ctrl|counter[11]~43\);

-- Location: FF_X14_Y11_N3
\servo9_ctrl|counter[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|counter[11]~42_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo9_ctrl|counter[10]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|counter\(11));

-- Location: LCCOMB_X14_Y11_N4
\servo9_ctrl|counter[12]~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[12]~44_combout\ = (\servo9_ctrl|counter\(12) & (\servo9_ctrl|counter[11]~43\ $ (GND))) # (!\servo9_ctrl|counter\(12) & (!\servo9_ctrl|counter[11]~43\ & VCC))
-- \servo9_ctrl|counter[12]~45\ = CARRY((\servo9_ctrl|counter\(12) & !\servo9_ctrl|counter[11]~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|counter\(12),
	datad => VCC,
	cin => \servo9_ctrl|counter[11]~43\,
	combout => \servo9_ctrl|counter[12]~44_combout\,
	cout => \servo9_ctrl|counter[12]~45\);

-- Location: FF_X14_Y11_N5
\servo9_ctrl|counter[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|counter[12]~44_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo9_ctrl|counter[10]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|counter\(12));

-- Location: LCCOMB_X14_Y11_N6
\servo9_ctrl|counter[13]~46\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[13]~46_combout\ = (\servo9_ctrl|counter\(13) & (!\servo9_ctrl|counter[12]~45\)) # (!\servo9_ctrl|counter\(13) & ((\servo9_ctrl|counter[12]~45\) # (GND)))
-- \servo9_ctrl|counter[13]~47\ = CARRY((!\servo9_ctrl|counter[12]~45\) # (!\servo9_ctrl|counter\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|counter\(13),
	datad => VCC,
	cin => \servo9_ctrl|counter[12]~45\,
	combout => \servo9_ctrl|counter[13]~46_combout\,
	cout => \servo9_ctrl|counter[13]~47\);

-- Location: FF_X14_Y11_N7
\servo9_ctrl|counter[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|counter[13]~46_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo9_ctrl|counter[10]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|counter\(13));

-- Location: LCCOMB_X14_Y11_N8
\servo9_ctrl|counter[14]~48\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[14]~48_combout\ = (\servo9_ctrl|counter\(14) & (\servo9_ctrl|counter[13]~47\ $ (GND))) # (!\servo9_ctrl|counter\(14) & (!\servo9_ctrl|counter[13]~47\ & VCC))
-- \servo9_ctrl|counter[14]~49\ = CARRY((\servo9_ctrl|counter\(14) & !\servo9_ctrl|counter[13]~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|counter\(14),
	datad => VCC,
	cin => \servo9_ctrl|counter[13]~47\,
	combout => \servo9_ctrl|counter[14]~48_combout\,
	cout => \servo9_ctrl|counter[14]~49\);

-- Location: FF_X14_Y11_N9
\servo9_ctrl|counter[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|counter[14]~48_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo9_ctrl|counter[10]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|counter\(14));

-- Location: LCCOMB_X14_Y11_N10
\servo9_ctrl|counter[15]~55\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[15]~55_combout\ = (\servo9_ctrl|counter\(15) & (!\servo9_ctrl|counter[14]~49\)) # (!\servo9_ctrl|counter\(15) & ((\servo9_ctrl|counter[14]~49\) # (GND)))
-- \servo9_ctrl|counter[15]~56\ = CARRY((!\servo9_ctrl|counter[14]~49\) # (!\servo9_ctrl|counter\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|counter\(15),
	datad => VCC,
	cin => \servo9_ctrl|counter[14]~49\,
	combout => \servo9_ctrl|counter[15]~55_combout\,
	cout => \servo9_ctrl|counter[15]~56\);

-- Location: FF_X14_Y11_N11
\servo9_ctrl|counter[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|counter[15]~55_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo9_ctrl|counter[10]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|counter\(15));

-- Location: LCCOMB_X14_Y11_N12
\servo9_ctrl|counter[16]~57\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[16]~57_combout\ = (\servo9_ctrl|counter\(16) & (\servo9_ctrl|counter[15]~56\ $ (GND))) # (!\servo9_ctrl|counter\(16) & (!\servo9_ctrl|counter[15]~56\ & VCC))
-- \servo9_ctrl|counter[16]~58\ = CARRY((\servo9_ctrl|counter\(16) & !\servo9_ctrl|counter[15]~56\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|counter\(16),
	datad => VCC,
	cin => \servo9_ctrl|counter[15]~56\,
	combout => \servo9_ctrl|counter[16]~57_combout\,
	cout => \servo9_ctrl|counter[16]~58\);

-- Location: FF_X14_Y11_N13
\servo9_ctrl|counter[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|counter[16]~57_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo9_ctrl|counter[10]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|counter\(16));

-- Location: LCCOMB_X14_Y11_N14
\servo9_ctrl|counter[17]~59\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[17]~59_combout\ = (\servo9_ctrl|counter\(17) & (!\servo9_ctrl|counter[16]~58\)) # (!\servo9_ctrl|counter\(17) & ((\servo9_ctrl|counter[16]~58\) # (GND)))
-- \servo9_ctrl|counter[17]~60\ = CARRY((!\servo9_ctrl|counter[16]~58\) # (!\servo9_ctrl|counter\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|counter\(17),
	datad => VCC,
	cin => \servo9_ctrl|counter[16]~58\,
	combout => \servo9_ctrl|counter[17]~59_combout\,
	cout => \servo9_ctrl|counter[17]~60\);

-- Location: FF_X14_Y11_N15
\servo9_ctrl|counter[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|counter[17]~59_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo9_ctrl|counter[10]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|counter\(17));

-- Location: LCCOMB_X14_Y11_N16
\servo9_ctrl|counter[18]~61\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[18]~61_combout\ = (\servo9_ctrl|counter\(18) & (\servo9_ctrl|counter[17]~60\ $ (GND))) # (!\servo9_ctrl|counter\(18) & (!\servo9_ctrl|counter[17]~60\ & VCC))
-- \servo9_ctrl|counter[18]~62\ = CARRY((\servo9_ctrl|counter\(18) & !\servo9_ctrl|counter[17]~60\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|counter\(18),
	datad => VCC,
	cin => \servo9_ctrl|counter[17]~60\,
	combout => \servo9_ctrl|counter[18]~61_combout\,
	cout => \servo9_ctrl|counter[18]~62\);

-- Location: FF_X14_Y11_N17
\servo9_ctrl|counter[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|counter[18]~61_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo9_ctrl|counter[10]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|counter\(18));

-- Location: LCCOMB_X14_Y11_N18
\servo9_ctrl|counter[19]~63\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|counter[19]~63_combout\ = \servo9_ctrl|counter[18]~62\ $ (\servo9_ctrl|counter\(19))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \servo9_ctrl|counter\(19),
	cin => \servo9_ctrl|counter[18]~62\,
	combout => \servo9_ctrl|counter[19]~63_combout\);

-- Location: FF_X14_Y11_N19
\servo9_ctrl|counter[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|counter[19]~63_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	sclr => \servo9_ctrl|counter[10]~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|counter\(19));

-- Location: LCCOMB_X14_Y11_N20
\servo9_ctrl|servo_pwm~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|servo_pwm~0_combout\ = (!\servo9_ctrl|counter\(19) & (!\servo9_ctrl|counter\(18) & (!\servo9_ctrl|counter\(17) & \servo9_ctrl|pwm_active~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|counter\(19),
	datab => \servo9_ctrl|counter\(18),
	datac => \servo9_ctrl|counter\(17),
	datad => \servo9_ctrl|pwm_active~q\,
	combout => \servo9_ctrl|servo_pwm~0_combout\);

-- Location: LCCOMB_X14_Y13_N30
\servo9_ctrl|pulse_width[14]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|pulse_width[14]~feeder_combout\ = \servo9_ctrl|Selector0~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \servo9_ctrl|Selector0~0_combout\,
	combout => \servo9_ctrl|pulse_width[14]~feeder_combout\);

-- Location: FF_X14_Y13_N31
\servo9_ctrl|pulse_width[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|pulse_width[14]~feeder_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|pulse_width\(14));

-- Location: LCCOMB_X14_Y13_N24
\servo9_ctrl|Selector1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Selector1~1_combout\ = (\servo9_ctrl|Selector1~0_combout\) # ((\servo9_ctrl|servo_state.MOVING_TO_180~q\) # ((\servo9_ctrl|servo_state.HOLDING_180~q\ & \servo9_ctrl|LessThan0~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|servo_state.HOLDING_180~q\,
	datab => \servo9_ctrl|Selector1~0_combout\,
	datac => \servo9_ctrl|servo_state.MOVING_TO_180~q\,
	datad => \servo9_ctrl|LessThan0~8_combout\,
	combout => \servo9_ctrl|Selector1~1_combout\);

-- Location: FF_X14_Y13_N25
\servo9_ctrl|pulse_width[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|Selector1~1_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|pulse_width\(16));

-- Location: LCCOMB_X14_Y13_N12
\servo9_ctrl|LessThan2~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|LessThan2~4_combout\ = (!\servo9_ctrl|counter\(9) & (!\servo9_ctrl|counter\(10) & (\servo9_ctrl|counter\(11) $ (!\servo9_ctrl|pulse_width\(16)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|counter\(9),
	datab => \servo9_ctrl|counter\(11),
	datac => \servo9_ctrl|counter\(10),
	datad => \servo9_ctrl|pulse_width\(16),
	combout => \servo9_ctrl|LessThan2~4_combout\);

-- Location: LCCOMB_X15_Y13_N28
\servo9_ctrl|Selector2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|Selector2~0_combout\ = (\servo9_ctrl|servo_state.HOLDING_0~q\) # ((\servo9_ctrl|servo_state.MOVING_TO_0~q\) # ((\servo9_ctrl|servo_state.HOLDING_180~q\ & !\servo9_ctrl|LessThan0~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|servo_state.HOLDING_180~q\,
	datab => \servo9_ctrl|LessThan0~8_combout\,
	datac => \servo9_ctrl|servo_state.HOLDING_0~q\,
	datad => \servo9_ctrl|servo_state.MOVING_TO_0~q\,
	combout => \servo9_ctrl|Selector2~0_combout\);

-- Location: FF_X15_Y13_N29
\servo9_ctrl|pulse_width[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \servo9_ctrl|Selector2~0_combout\,
	clrn => \ALT_INV_SW[9]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \servo9_ctrl|pulse_width\(8));

-- Location: LCCOMB_X14_Y12_N0
\servo9_ctrl|LessThan2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|LessThan2~0_combout\ = (!\servo9_ctrl|counter\(3) & (\servo9_ctrl|pulse_width\(14) & (\servo9_ctrl|counter\(5) $ (!\servo9_ctrl|pulse_width\(8)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|counter\(5),
	datab => \servo9_ctrl|counter\(3),
	datac => \servo9_ctrl|pulse_width\(14),
	datad => \servo9_ctrl|pulse_width\(8),
	combout => \servo9_ctrl|LessThan2~0_combout\);

-- Location: LCCOMB_X14_Y12_N10
\servo9_ctrl|LessThan2~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|LessThan2~1_combout\ = (\servo9_ctrl|pulse_width\(8) & (((\servo9_ctrl|LessThan2~0_combout\ & !\servo9_ctrl|counter\(4))) # (!\servo9_ctrl|counter\(5)))) # (!\servo9_ctrl|pulse_width\(8) & (\servo9_ctrl|LessThan2~0_combout\ & 
-- ((!\servo9_ctrl|counter\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101011001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|pulse_width\(8),
	datab => \servo9_ctrl|LessThan2~0_combout\,
	datac => \servo9_ctrl|counter\(5),
	datad => \servo9_ctrl|counter\(4),
	combout => \servo9_ctrl|LessThan2~1_combout\);

-- Location: LCCOMB_X14_Y12_N4
\servo9_ctrl|LessThan2~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|LessThan2~2_combout\ = (\servo9_ctrl|LessThan2~1_combout\ & ((\servo9_ctrl|pulse_width\(16)) # (!\servo9_ctrl|counter\(6)))) # (!\servo9_ctrl|LessThan2~1_combout\ & (!\servo9_ctrl|counter\(6) & \servo9_ctrl|pulse_width\(16)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001010110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|LessThan2~1_combout\,
	datab => \servo9_ctrl|counter\(6),
	datac => \servo9_ctrl|pulse_width\(16),
	combout => \servo9_ctrl|LessThan2~2_combout\);

-- Location: LCCOMB_X14_Y12_N6
\servo9_ctrl|LessThan2~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|LessThan2~3_combout\ = (\servo9_ctrl|counter\(7) & (\servo9_ctrl|pulse_width\(8) & ((\servo9_ctrl|LessThan2~2_combout\) # (!\servo9_ctrl|counter\(8))))) # (!\servo9_ctrl|counter\(7) & ((\servo9_ctrl|pulse_width\(8)) # 
-- ((!\servo9_ctrl|counter\(8) & \servo9_ctrl|LessThan2~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011100010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|counter\(7),
	datab => \servo9_ctrl|counter\(8),
	datac => \servo9_ctrl|LessThan2~2_combout\,
	datad => \servo9_ctrl|pulse_width\(8),
	combout => \servo9_ctrl|LessThan2~3_combout\);

-- Location: LCCOMB_X14_Y13_N10
\servo9_ctrl|LessThan2~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|LessThan2~5_combout\ = (\servo9_ctrl|LessThan2~4_combout\ & ((\servo9_ctrl|LessThan2~3_combout\) # ((!\servo9_ctrl|counter\(11) & \servo9_ctrl|pulse_width\(16))))) # (!\servo9_ctrl|LessThan2~4_combout\ & (!\servo9_ctrl|counter\(11) & 
-- ((\servo9_ctrl|pulse_width\(16)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|LessThan2~4_combout\,
	datab => \servo9_ctrl|counter\(11),
	datac => \servo9_ctrl|LessThan2~3_combout\,
	datad => \servo9_ctrl|pulse_width\(16),
	combout => \servo9_ctrl|LessThan2~5_combout\);

-- Location: LCCOMB_X14_Y13_N16
\servo9_ctrl|LessThan2~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|LessThan2~7_combout\ = (\servo9_ctrl|counter\(13) & (((!\servo9_ctrl|counter\(12) & \servo9_ctrl|LessThan2~5_combout\)) # (!\servo9_ctrl|counter\(14)))) # (!\servo9_ctrl|counter\(13) & ((\servo9_ctrl|counter\(12)) # 
-- ((!\servo9_ctrl|counter\(14) & \servo9_ctrl|LessThan2~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111110101110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|counter\(14),
	datab => \servo9_ctrl|counter\(13),
	datac => \servo9_ctrl|counter\(12),
	datad => \servo9_ctrl|LessThan2~5_combout\,
	combout => \servo9_ctrl|LessThan2~7_combout\);

-- Location: LCCOMB_X14_Y13_N22
\servo9_ctrl|LessThan2~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|LessThan2~8_combout\ = (\servo9_ctrl|pulse_width\(14) & ((\servo9_ctrl|LessThan2~7_combout\) # ((!\servo9_ctrl|counter\(13) & !\servo9_ctrl|counter\(12))))) # (!\servo9_ctrl|pulse_width\(14) & (!\servo9_ctrl|counter\(13) & 
-- (!\servo9_ctrl|counter\(12) & \servo9_ctrl|LessThan2~7_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|pulse_width\(14),
	datab => \servo9_ctrl|counter\(13),
	datac => \servo9_ctrl|counter\(12),
	datad => \servo9_ctrl|LessThan2~7_combout\,
	combout => \servo9_ctrl|LessThan2~8_combout\);

-- Location: LCCOMB_X14_Y13_N28
\servo9_ctrl|LessThan2~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|LessThan2~6_combout\ = (\servo9_ctrl|LessThan2~8_combout\ & ((\servo9_ctrl|pulse_width\(16)) # ((!\servo9_ctrl|counter\(16) & !\servo9_ctrl|counter\(15))))) # (!\servo9_ctrl|LessThan2~8_combout\ & (\servo9_ctrl|pulse_width\(16) & 
-- ((!\servo9_ctrl|counter\(15)) # (!\servo9_ctrl|counter\(16)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \servo9_ctrl|LessThan2~8_combout\,
	datab => \servo9_ctrl|counter\(16),
	datac => \servo9_ctrl|counter\(15),
	datad => \servo9_ctrl|pulse_width\(16),
	combout => \servo9_ctrl|LessThan2~6_combout\);

-- Location: LCCOMB_X14_Y11_N30
\servo9_ctrl|servo_pwm\ : cycloneiii_lcell_comb
-- Equation(s):
-- \servo9_ctrl|servo_pwm~combout\ = (\servo9_ctrl|servo_pwm~0_combout\ & \servo9_ctrl|LessThan2~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \servo9_ctrl|servo_pwm~0_combout\,
	datad => \servo9_ctrl|LessThan2~6_combout\,
	combout => \servo9_ctrl|servo_pwm~combout\);

-- Location: IOIBUF_X0_Y27_N22
\SW[4]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(4),
	o => \SW[4]~input_o\);

-- Location: IOIBUF_X0_Y22_N15
\SW[5]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(5),
	o => \SW[5]~input_o\);

-- Location: IOIBUF_X0_Y25_N15
\SW[6]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(6),
	o => \SW[6]~input_o\);

-- Location: IOIBUF_X0_Y26_N8
\SW[7]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(7),
	o => \SW[7]~input_o\);

ww_HEX0(0) <= \HEX0[0]~output_o\;

ww_HEX0(1) <= \HEX0[1]~output_o\;

ww_HEX0(2) <= \HEX0[2]~output_o\;

ww_HEX0(3) <= \HEX0[3]~output_o\;

ww_HEX0(4) <= \HEX0[4]~output_o\;

ww_HEX0(5) <= \HEX0[5]~output_o\;

ww_HEX0(6) <= \HEX0[6]~output_o\;

ww_HEX1(0) <= \HEX1[0]~output_o\;

ww_HEX1(1) <= \HEX1[1]~output_o\;

ww_HEX1(2) <= \HEX1[2]~output_o\;

ww_HEX1(3) <= \HEX1[3]~output_o\;

ww_HEX1(4) <= \HEX1[4]~output_o\;

ww_HEX1(5) <= \HEX1[5]~output_o\;

ww_HEX1(6) <= \HEX1[6]~output_o\;

ww_HEX2(0) <= \HEX2[0]~output_o\;

ww_HEX2(1) <= \HEX2[1]~output_o\;

ww_HEX2(2) <= \HEX2[2]~output_o\;

ww_HEX2(3) <= \HEX2[3]~output_o\;

ww_HEX2(4) <= \HEX2[4]~output_o\;

ww_HEX2(5) <= \HEX2[5]~output_o\;

ww_HEX2(6) <= \HEX2[6]~output_o\;

ww_HEX3(0) <= \HEX3[0]~output_o\;

ww_HEX3(1) <= \HEX3[1]~output_o\;

ww_HEX3(2) <= \HEX3[2]~output_o\;

ww_HEX3(3) <= \HEX3[3]~output_o\;

ww_HEX3(4) <= \HEX3[4]~output_o\;

ww_HEX3(5) <= \HEX3[5]~output_o\;

ww_HEX3(6) <= \HEX3[6]~output_o\;

ww_LEDG(0) <= \LEDG[0]~output_o\;

ww_LEDG(1) <= \LEDG[1]~output_o\;

ww_LEDG(2) <= \LEDG[2]~output_o\;

ww_LEDG(3) <= \LEDG[3]~output_o\;

ww_LEDG(4) <= \LEDG[4]~output_o\;

ww_LEDG(5) <= \LEDG[5]~output_o\;

ww_LEDG(6) <= \LEDG[6]~output_o\;

ww_LEDG(7) <= \LEDG[7]~output_o\;

ww_LEDG(8) <= \LEDG[8]~output_o\;

ww_LEDG(9) <= \LEDG[9]~output_o\;

ww_GPIO_0 <= \GPIO_0~output_o\;

ww_GPIO_1 <= \GPIO_1~output_o\;

ww_GPIO_2 <= \GPIO_2~output_o\;
END structure;


