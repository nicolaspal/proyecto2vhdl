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

-- DATE "09/30/2025 15:21:34"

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
USE IEEE.NUMERIC_STD.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	stock_manager IS
    PORT (
	clk : IN std_logic;
	reset : IN std_logic;
	prod_sel : IN IEEE.NUMERIC_STD.unsigned(3 DOWNTO 0);
	saldo_in : IN IEEE.NUMERIC_STD.unsigned(7 DOWNTO 0);
	precio_in : IN IEEE.NUMERIC_STD.unsigned(7 DOWNTO 0);
	buy_btn : IN std_logic;
	stock_out : OUT IEEE.NUMERIC_STD.unsigned(3 DOWNTO 0);
	cambio_out : OUT IEEE.NUMERIC_STD.unsigned(7 DOWNTO 0);
	led_alert : OUT std_logic;
	led_disp : OUT std_logic;
	ready : OUT std_logic
	);
END stock_manager;

-- Design Ports Information
-- stock_out[0]	=>  Location: PIN_C17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- stock_out[1]	=>  Location: PIN_A20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- stock_out[2]	=>  Location: PIN_F17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- stock_out[3]	=>  Location: PIN_G17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cambio_out[0]	=>  Location: PIN_C15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cambio_out[1]	=>  Location: PIN_H12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cambio_out[2]	=>  Location: PIN_F13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cambio_out[3]	=>  Location: PIN_D13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cambio_out[4]	=>  Location: PIN_G13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cambio_out[5]	=>  Location: PIN_D19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cambio_out[6]	=>  Location: PIN_G12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cambio_out[7]	=>  Location: PIN_E15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led_alert	=>  Location: PIN_F14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led_disp	=>  Location: PIN_H15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ready	=>  Location: PIN_H14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- prod_sel[0]	=>  Location: PIN_D17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- prod_sel[1]	=>  Location: PIN_B20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- prod_sel[2]	=>  Location: PIN_A15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- prod_sel[3]	=>  Location: PIN_H13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- saldo_in[7]	=>  Location: PIN_G15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- precio_in[7]	=>  Location: PIN_B15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- saldo_in[6]	=>  Location: PIN_B16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- precio_in[6]	=>  Location: PIN_A17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- saldo_in[5]	=>  Location: PIN_A16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- precio_in[5]	=>  Location: PIN_D15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- saldo_in[4]	=>  Location: PIN_B17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- precio_in[4]	=>  Location: PIN_E14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- saldo_in[3]	=>  Location: PIN_G14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- precio_in[3]	=>  Location: PIN_C19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- saldo_in[2]	=>  Location: PIN_B19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- precio_in[2]	=>  Location: PIN_B18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- saldo_in[1]	=>  Location: PIN_F12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- precio_in[1]	=>  Location: PIN_A18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- saldo_in[0]	=>  Location: PIN_A19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- precio_in[0]	=>  Location: PIN_F16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_G2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset	=>  Location: PIN_G1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- buy_btn	=>  Location: PIN_C20,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF stock_manager IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_clk : std_logic;
SIGNAL ww_reset : std_logic;
SIGNAL ww_prod_sel : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_saldo_in : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_precio_in : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_buy_btn : std_logic;
SIGNAL ww_stock_out : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_cambio_out : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_led_alert : std_logic;
SIGNAL ww_led_disp : std_logic;
SIGNAL ww_ready : std_logic;
SIGNAL \clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \reset~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \stock_out[0]~output_o\ : std_logic;
SIGNAL \stock_out[1]~output_o\ : std_logic;
SIGNAL \stock_out[2]~output_o\ : std_logic;
SIGNAL \stock_out[3]~output_o\ : std_logic;
SIGNAL \cambio_out[0]~output_o\ : std_logic;
SIGNAL \cambio_out[1]~output_o\ : std_logic;
SIGNAL \cambio_out[2]~output_o\ : std_logic;
SIGNAL \cambio_out[3]~output_o\ : std_logic;
SIGNAL \cambio_out[4]~output_o\ : std_logic;
SIGNAL \cambio_out[5]~output_o\ : std_logic;
SIGNAL \cambio_out[6]~output_o\ : std_logic;
SIGNAL \cambio_out[7]~output_o\ : std_logic;
SIGNAL \led_alert~output_o\ : std_logic;
SIGNAL \led_disp~output_o\ : std_logic;
SIGNAL \ready~output_o\ : std_logic;
SIGNAL \prod_sel[0]~input_o\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \stock[7][0]~feeder_combout\ : std_logic;
SIGNAL \reset~input_o\ : std_logic;
SIGNAL \reset~inputclkctrl_outclk\ : std_logic;
SIGNAL \prod_sel[3]~input_o\ : std_logic;
SIGNAL \prod_sel[1]~input_o\ : std_logic;
SIGNAL \prod_sel[2]~input_o\ : std_logic;
SIGNAL \precio_in[7]~input_o\ : std_logic;
SIGNAL \saldo_in[7]~input_o\ : std_logic;
SIGNAL \precio_in[6]~input_o\ : std_logic;
SIGNAL \saldo_in[6]~input_o\ : std_logic;
SIGNAL \precio_in[5]~input_o\ : std_logic;
SIGNAL \saldo_in[5]~input_o\ : std_logic;
SIGNAL \saldo_in[4]~input_o\ : std_logic;
SIGNAL \precio_in[4]~input_o\ : std_logic;
SIGNAL \precio_in[3]~input_o\ : std_logic;
SIGNAL \saldo_in[3]~input_o\ : std_logic;
SIGNAL \saldo_in[2]~input_o\ : std_logic;
SIGNAL \precio_in[2]~input_o\ : std_logic;
SIGNAL \saldo_in[1]~input_o\ : std_logic;
SIGNAL \precio_in[1]~input_o\ : std_logic;
SIGNAL \precio_in[0]~input_o\ : std_logic;
SIGNAL \saldo_in[0]~input_o\ : std_logic;
SIGNAL \LessThan0~1_cout\ : std_logic;
SIGNAL \LessThan0~3_cout\ : std_logic;
SIGNAL \LessThan0~5_cout\ : std_logic;
SIGNAL \LessThan0~7_cout\ : std_logic;
SIGNAL \LessThan0~9_cout\ : std_logic;
SIGNAL \LessThan0~11_cout\ : std_logic;
SIGNAL \LessThan0~13_cout\ : std_logic;
SIGNAL \LessThan0~14_combout\ : std_logic;
SIGNAL \buy_btn~input_o\ : std_logic;
SIGNAL \Add0~0_combout\ : std_logic;
SIGNAL \Decoder0~25_combout\ : std_logic;
SIGNAL \stock[15][1]~q\ : std_logic;
SIGNAL \Decoder0~2_combout\ : std_logic;
SIGNAL \Decoder0~22_combout\ : std_logic;
SIGNAL \stock[13][1]~q\ : std_logic;
SIGNAL \Decoder0~12_combout\ : std_logic;
SIGNAL \Decoder0~13_combout\ : std_logic;
SIGNAL \stock[9][1]~q\ : std_logic;
SIGNAL \stock[11][1]~feeder_combout\ : std_logic;
SIGNAL \Decoder0~16_combout\ : std_logic;
SIGNAL \Decoder0~17_combout\ : std_logic;
SIGNAL \stock[11][1]~q\ : std_logic;
SIGNAL \Mux2~7_combout\ : std_logic;
SIGNAL \Mux2~8_combout\ : std_logic;
SIGNAL \stock[14][1]~feeder_combout\ : std_logic;
SIGNAL \Decoder0~4_combout\ : std_logic;
SIGNAL \Decoder0~23_combout\ : std_logic;
SIGNAL \stock[14][1]~q\ : std_logic;
SIGNAL \Decoder0~6_combout\ : std_logic;
SIGNAL \Decoder0~24_combout\ : std_logic;
SIGNAL \stock[12][1]~q\ : std_logic;
SIGNAL \Decoder0~14_combout\ : std_logic;
SIGNAL \Decoder0~15_combout\ : std_logic;
SIGNAL \stock[8][1]~q\ : std_logic;
SIGNAL \stock[10][1]~feeder_combout\ : std_logic;
SIGNAL \Decoder0~10_combout\ : std_logic;
SIGNAL \Decoder0~11_combout\ : std_logic;
SIGNAL \stock[10][1]~q\ : std_logic;
SIGNAL \Mux2~0_combout\ : std_logic;
SIGNAL \Mux2~1_combout\ : std_logic;
SIGNAL \stock[5][1]~feeder_combout\ : std_logic;
SIGNAL \Decoder0~3_combout\ : std_logic;
SIGNAL \stock[5][1]~q\ : std_logic;
SIGNAL \stock[7][1]~q\ : std_logic;
SIGNAL \Decoder0~19_combout\ : std_logic;
SIGNAL \stock[1][1]~q\ : std_logic;
SIGNAL \stock[3][1]~feeder_combout\ : std_logic;
SIGNAL \Decoder0~21_combout\ : std_logic;
SIGNAL \stock[3][1]~q\ : std_logic;
SIGNAL \Mux2~2_combout\ : std_logic;
SIGNAL \Mux2~3_combout\ : std_logic;
SIGNAL \stock[4][1]~feeder_combout\ : std_logic;
SIGNAL \Decoder0~7_combout\ : std_logic;
SIGNAL \stock[4][1]~q\ : std_logic;
SIGNAL \Decoder0~5_combout\ : std_logic;
SIGNAL \stock[6][1]~q\ : std_logic;
SIGNAL \Decoder0~20_combout\ : std_logic;
SIGNAL \stock[0][1]~q\ : std_logic;
SIGNAL \stock[2][1]~feeder_combout\ : std_logic;
SIGNAL \Decoder0~18_combout\ : std_logic;
SIGNAL \stock[2][1]~q\ : std_logic;
SIGNAL \Mux2~4_combout\ : std_logic;
SIGNAL \Mux2~5_combout\ : std_logic;
SIGNAL \Mux2~6_combout\ : std_logic;
SIGNAL \Mux2~9_combout\ : std_logic;
SIGNAL \Add0~1_combout\ : std_logic;
SIGNAL \stock[15][2]~q\ : std_logic;
SIGNAL \stock[14][2]~q\ : std_logic;
SIGNAL \stock[10][2]~q\ : std_logic;
SIGNAL \stock[11][2]~feeder_combout\ : std_logic;
SIGNAL \stock[11][2]~q\ : std_logic;
SIGNAL \Mux1~7_combout\ : std_logic;
SIGNAL \Mux1~8_combout\ : std_logic;
SIGNAL \stock[9][2]~feeder_combout\ : std_logic;
SIGNAL \stock[9][2]~q\ : std_logic;
SIGNAL \stock[13][2]~q\ : std_logic;
SIGNAL \stock[8][2]~q\ : std_logic;
SIGNAL \stock[12][2]~feeder_combout\ : std_logic;
SIGNAL \stock[12][2]~q\ : std_logic;
SIGNAL \Mux1~0_combout\ : std_logic;
SIGNAL \Mux1~1_combout\ : std_logic;
SIGNAL \stock[6][2]~feeder_combout\ : std_logic;
SIGNAL \stock[6][2]~q\ : std_logic;
SIGNAL \stock[7][2]~q\ : std_logic;
SIGNAL \stock[2][2]~q\ : std_logic;
SIGNAL \stock[3][2]~feeder_combout\ : std_logic;
SIGNAL \stock[3][2]~q\ : std_logic;
SIGNAL \Mux1~2_combout\ : std_logic;
SIGNAL \Mux1~3_combout\ : std_logic;
SIGNAL \stock[1][2]~feeder_combout\ : std_logic;
SIGNAL \stock[1][2]~q\ : std_logic;
SIGNAL \stock[5][2]~q\ : std_logic;
SIGNAL \stock[0][2]~q\ : std_logic;
SIGNAL \stock[4][2]~feeder_combout\ : std_logic;
SIGNAL \stock[4][2]~q\ : std_logic;
SIGNAL \Mux1~4_combout\ : std_logic;
SIGNAL \Mux1~5_combout\ : std_logic;
SIGNAL \Mux1~6_combout\ : std_logic;
SIGNAL \Mux1~9_combout\ : std_logic;
SIGNAL \Add0~2_combout\ : std_logic;
SIGNAL \stock[15][3]~q\ : std_logic;
SIGNAL \stock[13][3]~q\ : std_logic;
SIGNAL \stock[12][3]~q\ : std_logic;
SIGNAL \stock[14][3]~feeder_combout\ : std_logic;
SIGNAL \stock[14][3]~q\ : std_logic;
SIGNAL \Mux0~7_combout\ : std_logic;
SIGNAL \Mux0~8_combout\ : std_logic;
SIGNAL \stock[10][3]~feeder_combout\ : std_logic;
SIGNAL \stock[10][3]~q\ : std_logic;
SIGNAL \stock[11][3]~q\ : std_logic;
SIGNAL \stock[8][3]~q\ : std_logic;
SIGNAL \stock[9][3]~feeder_combout\ : std_logic;
SIGNAL \stock[9][3]~q\ : std_logic;
SIGNAL \Mux0~0_combout\ : std_logic;
SIGNAL \Mux0~1_combout\ : std_logic;
SIGNAL \stock[2][3]~feeder_combout\ : std_logic;
SIGNAL \stock[2][3]~q\ : std_logic;
SIGNAL \stock[3][3]~q\ : std_logic;
SIGNAL \stock[0][3]~q\ : std_logic;
SIGNAL \stock[1][3]~feeder_combout\ : std_logic;
SIGNAL \stock[1][3]~q\ : std_logic;
SIGNAL \Mux0~4_combout\ : std_logic;
SIGNAL \Mux0~5_combout\ : std_logic;
SIGNAL \stock[6][3]~feeder_combout\ : std_logic;
SIGNAL \stock[6][3]~q\ : std_logic;
SIGNAL \stock[7][3]~q\ : std_logic;
SIGNAL \stock[4][3]~q\ : std_logic;
SIGNAL \stock[5][3]~feeder_combout\ : std_logic;
SIGNAL \stock[5][3]~q\ : std_logic;
SIGNAL \Mux0~2_combout\ : std_logic;
SIGNAL \Mux0~3_combout\ : std_logic;
SIGNAL \Mux0~6_combout\ : std_logic;
SIGNAL \Mux0~9_combout\ : std_logic;
SIGNAL \Decoder0~0_combout\ : std_logic;
SIGNAL \Decoder0~1_combout\ : std_logic;
SIGNAL \Decoder0~8_combout\ : std_logic;
SIGNAL \Decoder0~9_combout\ : std_logic;
SIGNAL \stock[7][0]~q\ : std_logic;
SIGNAL \stock[5][0]~q\ : std_logic;
SIGNAL \stock[4][0]~q\ : std_logic;
SIGNAL \stock[6][0]~feeder_combout\ : std_logic;
SIGNAL \stock[6][0]~q\ : std_logic;
SIGNAL \Mux3~0_combout\ : std_logic;
SIGNAL \Mux3~1_combout\ : std_logic;
SIGNAL \stock[15][0]~q\ : std_logic;
SIGNAL \stock[13][0]~q\ : std_logic;
SIGNAL \stock[12][0]~q\ : std_logic;
SIGNAL \stock[14][0]~feeder_combout\ : std_logic;
SIGNAL \stock[14][0]~q\ : std_logic;
SIGNAL \Mux3~7_combout\ : std_logic;
SIGNAL \Mux3~8_combout\ : std_logic;
SIGNAL \stock[10][0]~feeder_combout\ : std_logic;
SIGNAL \stock[10][0]~q\ : std_logic;
SIGNAL \stock[11][0]~q\ : std_logic;
SIGNAL \stock[8][0]~q\ : std_logic;
SIGNAL \stock[9][0]~feeder_combout\ : std_logic;
SIGNAL \stock[9][0]~q\ : std_logic;
SIGNAL \Mux3~2_combout\ : std_logic;
SIGNAL \Mux3~3_combout\ : std_logic;
SIGNAL \stock[2][0]~feeder_combout\ : std_logic;
SIGNAL \stock[2][0]~q\ : std_logic;
SIGNAL \stock[3][0]~q\ : std_logic;
SIGNAL \stock[0][0]~q\ : std_logic;
SIGNAL \stock[1][0]~feeder_combout\ : std_logic;
SIGNAL \stock[1][0]~q\ : std_logic;
SIGNAL \Mux3~4_combout\ : std_logic;
SIGNAL \Mux3~5_combout\ : std_logic;
SIGNAL \Mux3~6_combout\ : std_logic;
SIGNAL \Mux3~9_combout\ : std_logic;
SIGNAL \cambio_reg[0]~8_combout\ : std_logic;
SIGNAL \cambio_reg[0]~9\ : std_logic;
SIGNAL \cambio_reg[1]~10_combout\ : std_logic;
SIGNAL \cambio_reg[1]~11\ : std_logic;
SIGNAL \cambio_reg[2]~12_combout\ : std_logic;
SIGNAL \cambio_reg[2]~13\ : std_logic;
SIGNAL \cambio_reg[3]~14_combout\ : std_logic;
SIGNAL \cambio_reg[3]~15\ : std_logic;
SIGNAL \cambio_reg[4]~16_combout\ : std_logic;
SIGNAL \cambio_reg[4]~17\ : std_logic;
SIGNAL \cambio_reg[5]~18_combout\ : std_logic;
SIGNAL \cambio_reg[5]~19\ : std_logic;
SIGNAL \cambio_reg[6]~20_combout\ : std_logic;
SIGNAL \cambio_reg[6]~21\ : std_logic;
SIGNAL \cambio_reg[7]~22_combout\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \process_0~0_combout\ : std_logic;
SIGNAL cambio_reg : std_logic_vector(7 DOWNTO 0);
SIGNAL \ALT_INV_reset~inputclkctrl_outclk\ : std_logic;

BEGIN

ww_clk <= clk;
ww_reset <= reset;
ww_prod_sel <= IEEE.STD_LOGIC_1164.STD_LOGIC_VECTOR(prod_sel);
ww_saldo_in <= IEEE.STD_LOGIC_1164.STD_LOGIC_VECTOR(saldo_in);
ww_precio_in <= IEEE.STD_LOGIC_1164.STD_LOGIC_VECTOR(precio_in);
ww_buy_btn <= buy_btn;
stock_out <= IEEE.NUMERIC_STD.UNSIGNED(ww_stock_out);
cambio_out <= IEEE.NUMERIC_STD.UNSIGNED(ww_cambio_out);
led_alert <= ww_led_alert;
led_disp <= ww_led_disp;
ready <= ww_ready;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk~input_o\);

\reset~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \reset~input_o\);
\ALT_INV_reset~inputclkctrl_outclk\ <= NOT \reset~inputclkctrl_outclk\;

-- Location: IOOBUF_X35_Y29_N16
\stock_out[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux3~9_combout\,
	devoe => ww_devoe,
	o => \stock_out[0]~output_o\);

-- Location: IOOBUF_X35_Y29_N2
\stock_out[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux2~9_combout\,
	devoe => ww_devoe,
	o => \stock_out[1]~output_o\);

-- Location: IOOBUF_X41_Y27_N9
\stock_out[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux1~9_combout\,
	devoe => ww_devoe,
	o => \stock_out[2]~output_o\);

-- Location: IOOBUF_X41_Y27_N2
\stock_out[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux0~9_combout\,
	devoe => ww_devoe,
	o => \stock_out[3]~output_o\);

-- Location: IOOBUF_X28_Y29_N9
\cambio_out[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => cambio_reg(0),
	devoe => ww_devoe,
	o => \cambio_out[0]~output_o\);

-- Location: IOOBUF_X26_Y29_N2
\cambio_out[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => cambio_reg(1),
	devoe => ww_devoe,
	o => \cambio_out[1]~output_o\);

-- Location: IOOBUF_X26_Y29_N16
\cambio_out[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => cambio_reg(2),
	devoe => ww_devoe,
	o => \cambio_out[2]~output_o\);

-- Location: IOOBUF_X23_Y29_N9
\cambio_out[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => cambio_reg(3),
	devoe => ww_devoe,
	o => \cambio_out[3]~output_o\);

-- Location: IOOBUF_X30_Y29_N9
\cambio_out[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => cambio_reg(4),
	devoe => ww_devoe,
	o => \cambio_out[4]~output_o\);

-- Location: IOOBUF_X37_Y29_N30
\cambio_out[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => cambio_reg(5),
	devoe => ww_devoe,
	o => \cambio_out[5]~output_o\);

-- Location: IOOBUF_X26_Y29_N9
\cambio_out[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => cambio_reg(6),
	devoe => ww_devoe,
	o => \cambio_out[6]~output_o\);

-- Location: IOOBUF_X30_Y29_N2
\cambio_out[7]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => cambio_reg(7),
	devoe => ww_devoe,
	o => \cambio_out[7]~output_o\);

-- Location: IOOBUF_X37_Y29_N2
\led_alert~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Equal0~0_combout\,
	devoe => ww_devoe,
	o => \led_alert~output_o\);

-- Location: IOOBUF_X35_Y29_N23
\led_disp~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \process_0~0_combout\,
	devoe => ww_devoe,
	o => \led_disp~output_o\);

-- Location: IOOBUF_X35_Y29_N30
\ready~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \process_0~0_combout\,
	devoe => ww_devoe,
	o => \ready~output_o\);

-- Location: IOIBUF_X37_Y29_N15
\prod_sel[0]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_prod_sel(0),
	o => \prod_sel[0]~input_o\);

-- Location: IOIBUF_X0_Y14_N1
\clk~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk,
	o => \clk~input_o\);

-- Location: CLKCTRL_G4
\clk~inputclkctrl\ : cycloneiii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clk~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clk~inputclkctrl_outclk\);

-- Location: LCCOMB_X31_Y27_N12
\stock[7][0]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[7][0]~feeder_combout\ = \Mux3~9_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Mux3~9_combout\,
	combout => \stock[7][0]~feeder_combout\);

-- Location: IOIBUF_X0_Y14_N8
\reset~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_reset,
	o => \reset~input_o\);

-- Location: CLKCTRL_G2
\reset~inputclkctrl\ : cycloneiii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \reset~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \reset~inputclkctrl_outclk\);

-- Location: IOIBUF_X28_Y29_N29
\prod_sel[3]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_prod_sel(3),
	o => \prod_sel[3]~input_o\);

-- Location: IOIBUF_X35_Y29_N8
\prod_sel[1]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_prod_sel(1),
	o => \prod_sel[1]~input_o\);

-- Location: IOIBUF_X26_Y29_N22
\prod_sel[2]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_prod_sel(2),
	o => \prod_sel[2]~input_o\);

-- Location: IOIBUF_X26_Y29_N29
\precio_in[7]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_precio_in(7),
	o => \precio_in[7]~input_o\);

-- Location: IOIBUF_X39_Y29_N29
\saldo_in[7]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_saldo_in(7),
	o => \saldo_in[7]~input_o\);

-- Location: IOIBUF_X30_Y29_N15
\precio_in[6]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_precio_in(6),
	o => \precio_in[6]~input_o\);

-- Location: IOIBUF_X28_Y29_N1
\saldo_in[6]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_saldo_in(6),
	o => \saldo_in[6]~input_o\);

-- Location: IOIBUF_X32_Y29_N29
\precio_in[5]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_precio_in(5),
	o => \precio_in[5]~input_o\);

-- Location: IOIBUF_X30_Y29_N29
\saldo_in[5]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_saldo_in(5),
	o => \saldo_in[5]~input_o\);

-- Location: IOIBUF_X30_Y29_N22
\saldo_in[4]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_saldo_in(4),
	o => \saldo_in[4]~input_o\);

-- Location: IOIBUF_X28_Y29_N15
\precio_in[4]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_precio_in(4),
	o => \precio_in[4]~input_o\);

-- Location: IOIBUF_X37_Y29_N22
\precio_in[3]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_precio_in(3),
	o => \precio_in[3]~input_o\);

-- Location: IOIBUF_X37_Y29_N8
\saldo_in[3]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_saldo_in(3),
	o => \saldo_in[3]~input_o\);

-- Location: IOIBUF_X32_Y29_N1
\saldo_in[2]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_saldo_in(2),
	o => \saldo_in[2]~input_o\);

-- Location: IOIBUF_X32_Y29_N22
\precio_in[2]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_precio_in(2),
	o => \precio_in[2]~input_o\);

-- Location: IOIBUF_X28_Y29_N22
\saldo_in[1]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_saldo_in(1),
	o => \saldo_in[1]~input_o\);

-- Location: IOIBUF_X32_Y29_N15
\precio_in[1]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_precio_in(1),
	o => \precio_in[1]~input_o\);

-- Location: IOIBUF_X39_Y29_N1
\precio_in[0]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_precio_in(0),
	o => \precio_in[0]~input_o\);

-- Location: IOIBUF_X32_Y29_N8
\saldo_in[0]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_saldo_in(0),
	o => \saldo_in[0]~input_o\);

-- Location: LCCOMB_X31_Y28_N16
\LessThan0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~1_cout\ = CARRY((\precio_in[0]~input_o\ & !\saldo_in[0]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \precio_in[0]~input_o\,
	datab => \saldo_in[0]~input_o\,
	datad => VCC,
	cout => \LessThan0~1_cout\);

-- Location: LCCOMB_X31_Y28_N18
\LessThan0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~3_cout\ = CARRY((\saldo_in[1]~input_o\ & ((!\LessThan0~1_cout\) # (!\precio_in[1]~input_o\))) # (!\saldo_in[1]~input_o\ & (!\precio_in[1]~input_o\ & !\LessThan0~1_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_in[1]~input_o\,
	datab => \precio_in[1]~input_o\,
	datad => VCC,
	cin => \LessThan0~1_cout\,
	cout => \LessThan0~3_cout\);

-- Location: LCCOMB_X31_Y28_N20
\LessThan0~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~5_cout\ = CARRY((\saldo_in[2]~input_o\ & (\precio_in[2]~input_o\ & !\LessThan0~3_cout\)) # (!\saldo_in[2]~input_o\ & ((\precio_in[2]~input_o\) # (!\LessThan0~3_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_in[2]~input_o\,
	datab => \precio_in[2]~input_o\,
	datad => VCC,
	cin => \LessThan0~3_cout\,
	cout => \LessThan0~5_cout\);

-- Location: LCCOMB_X31_Y28_N22
\LessThan0~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~7_cout\ = CARRY((\precio_in[3]~input_o\ & (\saldo_in[3]~input_o\ & !\LessThan0~5_cout\)) # (!\precio_in[3]~input_o\ & ((\saldo_in[3]~input_o\) # (!\LessThan0~5_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \precio_in[3]~input_o\,
	datab => \saldo_in[3]~input_o\,
	datad => VCC,
	cin => \LessThan0~5_cout\,
	cout => \LessThan0~7_cout\);

-- Location: LCCOMB_X31_Y28_N24
\LessThan0~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~9_cout\ = CARRY((\saldo_in[4]~input_o\ & (\precio_in[4]~input_o\ & !\LessThan0~7_cout\)) # (!\saldo_in[4]~input_o\ & ((\precio_in[4]~input_o\) # (!\LessThan0~7_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_in[4]~input_o\,
	datab => \precio_in[4]~input_o\,
	datad => VCC,
	cin => \LessThan0~7_cout\,
	cout => \LessThan0~9_cout\);

-- Location: LCCOMB_X31_Y28_N26
\LessThan0~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~11_cout\ = CARRY((\precio_in[5]~input_o\ & (\saldo_in[5]~input_o\ & !\LessThan0~9_cout\)) # (!\precio_in[5]~input_o\ & ((\saldo_in[5]~input_o\) # (!\LessThan0~9_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \precio_in[5]~input_o\,
	datab => \saldo_in[5]~input_o\,
	datad => VCC,
	cin => \LessThan0~9_cout\,
	cout => \LessThan0~11_cout\);

-- Location: LCCOMB_X31_Y28_N28
\LessThan0~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~13_cout\ = CARRY((\precio_in[6]~input_o\ & ((!\LessThan0~11_cout\) # (!\saldo_in[6]~input_o\))) # (!\precio_in[6]~input_o\ & (!\saldo_in[6]~input_o\ & !\LessThan0~11_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \precio_in[6]~input_o\,
	datab => \saldo_in[6]~input_o\,
	datad => VCC,
	cin => \LessThan0~11_cout\,
	cout => \LessThan0~13_cout\);

-- Location: LCCOMB_X31_Y28_N30
\LessThan0~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~14_combout\ = (\precio_in[7]~input_o\ & ((\LessThan0~13_cout\) # (!\saldo_in[7]~input_o\))) # (!\precio_in[7]~input_o\ & (\LessThan0~13_cout\ & !\saldo_in[7]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \precio_in[7]~input_o\,
	datad => \saldo_in[7]~input_o\,
	cin => \LessThan0~13_cout\,
	combout => \LessThan0~14_combout\);

-- Location: IOIBUF_X41_Y27_N22
\buy_btn~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_buy_btn,
	o => \buy_btn~input_o\);

-- Location: LCCOMB_X32_Y27_N16
\Add0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~0_combout\ = \Mux3~9_combout\ $ (\Mux2~9_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux3~9_combout\,
	datac => \Mux2~9_combout\,
	combout => \Add0~0_combout\);

-- Location: LCCOMB_X32_Y27_N2
\Decoder0~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~25_combout\ = (\prod_sel[3]~input_o\ & \Decoder0~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \prod_sel[3]~input_o\,
	datad => \Decoder0~8_combout\,
	combout => \Decoder0~25_combout\);

-- Location: FF_X32_Y27_N17
\stock[15][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~0_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~25_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[15][1]~q\);

-- Location: LCCOMB_X31_Y27_N24
\Decoder0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~2_combout\ = (!\prod_sel[1]~input_o\ & (\prod_sel[0]~input_o\ & (\prod_sel[2]~input_o\ & \Decoder0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[1]~input_o\,
	datab => \prod_sel[0]~input_o\,
	datac => \prod_sel[2]~input_o\,
	datad => \Decoder0~1_combout\,
	combout => \Decoder0~2_combout\);

-- Location: LCCOMB_X31_Y27_N30
\Decoder0~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~22_combout\ = (\prod_sel[3]~input_o\ & \Decoder0~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \prod_sel[3]~input_o\,
	datad => \Decoder0~2_combout\,
	combout => \Decoder0~22_combout\);

-- Location: FF_X32_Y27_N11
\stock[13][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~0_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[13][1]~q\);

-- Location: LCCOMB_X31_Y27_N2
\Decoder0~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~12_combout\ = (!\prod_sel[1]~input_o\ & (\prod_sel[0]~input_o\ & (!\prod_sel[2]~input_o\ & \Decoder0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[1]~input_o\,
	datab => \prod_sel[0]~input_o\,
	datac => \prod_sel[2]~input_o\,
	datad => \Decoder0~1_combout\,
	combout => \Decoder0~12_combout\);

-- Location: LCCOMB_X32_Y28_N2
\Decoder0~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~13_combout\ = (\prod_sel[3]~input_o\ & \Decoder0~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \prod_sel[3]~input_o\,
	datad => \Decoder0~12_combout\,
	combout => \Decoder0~13_combout\);

-- Location: FF_X32_Y28_N29
\stock[9][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~0_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[9][1]~q\);

-- Location: LCCOMB_X33_Y27_N4
\stock[11][1]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[11][1]~feeder_combout\ = \Add0~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Add0~0_combout\,
	combout => \stock[11][1]~feeder_combout\);

-- Location: LCCOMB_X33_Y27_N12
\Decoder0~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~16_combout\ = (\prod_sel[0]~input_o\ & (!\prod_sel[2]~input_o\ & (\prod_sel[1]~input_o\ & \Decoder0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[0]~input_o\,
	datab => \prod_sel[2]~input_o\,
	datac => \prod_sel[1]~input_o\,
	datad => \Decoder0~1_combout\,
	combout => \Decoder0~16_combout\);

-- Location: LCCOMB_X33_Y27_N14
\Decoder0~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~17_combout\ = (\prod_sel[3]~input_o\ & \Decoder0~16_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \prod_sel[3]~input_o\,
	datad => \Decoder0~16_combout\,
	combout => \Decoder0~17_combout\);

-- Location: FF_X33_Y27_N5
\stock[11][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[11][1]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[11][1]~q\);

-- Location: LCCOMB_X32_Y28_N28
\Mux2~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux2~7_combout\ = (\prod_sel[2]~input_o\ & (\prod_sel[1]~input_o\)) # (!\prod_sel[2]~input_o\ & ((\prod_sel[1]~input_o\ & ((!\stock[11][1]~q\))) # (!\prod_sel[1]~input_o\ & (!\stock[9][1]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100111001101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[2]~input_o\,
	datab => \prod_sel[1]~input_o\,
	datac => \stock[9][1]~q\,
	datad => \stock[11][1]~q\,
	combout => \Mux2~7_combout\);

-- Location: LCCOMB_X32_Y27_N10
\Mux2~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux2~8_combout\ = (\prod_sel[2]~input_o\ & ((\Mux2~7_combout\ & (!\stock[15][1]~q\)) # (!\Mux2~7_combout\ & ((!\stock[13][1]~q\))))) # (!\prod_sel[2]~input_o\ & (((\Mux2~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[2]~input_o\,
	datab => \stock[15][1]~q\,
	datac => \stock[13][1]~q\,
	datad => \Mux2~7_combout\,
	combout => \Mux2~8_combout\);

-- Location: LCCOMB_X36_Y27_N6
\stock[14][1]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[14][1]~feeder_combout\ = \Add0~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Add0~0_combout\,
	combout => \stock[14][1]~feeder_combout\);

-- Location: LCCOMB_X32_Y27_N18
\Decoder0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~4_combout\ = (!\prod_sel[0]~input_o\ & (\prod_sel[1]~input_o\ & (\prod_sel[2]~input_o\ & \Decoder0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[0]~input_o\,
	datab => \prod_sel[1]~input_o\,
	datac => \prod_sel[2]~input_o\,
	datad => \Decoder0~1_combout\,
	combout => \Decoder0~4_combout\);

-- Location: LCCOMB_X36_Y27_N14
\Decoder0~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~23_combout\ = (\prod_sel[3]~input_o\ & \Decoder0~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \prod_sel[3]~input_o\,
	datad => \Decoder0~4_combout\,
	combout => \Decoder0~23_combout\);

-- Location: FF_X36_Y27_N7
\stock[14][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[14][1]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~23_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[14][1]~q\);

-- Location: LCCOMB_X33_Y27_N2
\Decoder0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~6_combout\ = (!\prod_sel[0]~input_o\ & (\prod_sel[2]~input_o\ & (!\prod_sel[1]~input_o\ & \Decoder0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[0]~input_o\,
	datab => \prod_sel[2]~input_o\,
	datac => \prod_sel[1]~input_o\,
	datad => \Decoder0~1_combout\,
	combout => \Decoder0~6_combout\);

-- Location: LCCOMB_X35_Y27_N24
\Decoder0~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~24_combout\ = (\prod_sel[3]~input_o\ & \Decoder0~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \prod_sel[3]~input_o\,
	datad => \Decoder0~6_combout\,
	combout => \Decoder0~24_combout\);

-- Location: FF_X35_Y27_N19
\stock[12][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~0_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[12][1]~q\);

-- Location: LCCOMB_X33_Y27_N28
\Decoder0~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~14_combout\ = (!\prod_sel[0]~input_o\ & (!\prod_sel[2]~input_o\ & (!\prod_sel[1]~input_o\ & \Decoder0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[0]~input_o\,
	datab => \prod_sel[2]~input_o\,
	datac => \prod_sel[1]~input_o\,
	datad => \Decoder0~1_combout\,
	combout => \Decoder0~14_combout\);

-- Location: LCCOMB_X33_Y27_N18
\Decoder0~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~15_combout\ = (\prod_sel[3]~input_o\ & \Decoder0~14_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \prod_sel[3]~input_o\,
	datad => \Decoder0~14_combout\,
	combout => \Decoder0~15_combout\);

-- Location: FF_X33_Y27_N23
\stock[8][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~0_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[8][1]~q\);

-- Location: LCCOMB_X36_Y27_N12
\stock[10][1]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[10][1]~feeder_combout\ = \Add0~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Add0~0_combout\,
	combout => \stock[10][1]~feeder_combout\);

-- Location: LCCOMB_X31_Y27_N20
\Decoder0~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~10_combout\ = (\prod_sel[1]~input_o\ & (!\prod_sel[0]~input_o\ & (!\prod_sel[2]~input_o\ & \Decoder0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[1]~input_o\,
	datab => \prod_sel[0]~input_o\,
	datac => \prod_sel[2]~input_o\,
	datad => \Decoder0~1_combout\,
	combout => \Decoder0~10_combout\);

-- Location: LCCOMB_X36_Y27_N20
\Decoder0~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~11_combout\ = (\prod_sel[3]~input_o\ & \Decoder0~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \prod_sel[3]~input_o\,
	datad => \Decoder0~10_combout\,
	combout => \Decoder0~11_combout\);

-- Location: FF_X36_Y27_N13
\stock[10][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[10][1]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[10][1]~q\);

-- Location: LCCOMB_X33_Y27_N22
\Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux2~0_combout\ = (\prod_sel[1]~input_o\ & ((\prod_sel[2]~input_o\) # ((!\stock[10][1]~q\)))) # (!\prod_sel[1]~input_o\ & (!\prod_sel[2]~input_o\ & (!\stock[8][1]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100110101011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[1]~input_o\,
	datab => \prod_sel[2]~input_o\,
	datac => \stock[8][1]~q\,
	datad => \stock[10][1]~q\,
	combout => \Mux2~0_combout\);

-- Location: LCCOMB_X35_Y27_N18
\Mux2~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux2~1_combout\ = (\prod_sel[2]~input_o\ & ((\Mux2~0_combout\ & (!\stock[14][1]~q\)) # (!\Mux2~0_combout\ & ((!\stock[12][1]~q\))))) # (!\prod_sel[2]~input_o\ & (((\Mux2~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stock[14][1]~q\,
	datab => \prod_sel[2]~input_o\,
	datac => \stock[12][1]~q\,
	datad => \Mux2~0_combout\,
	combout => \Mux2~1_combout\);

-- Location: LCCOMB_X30_Y27_N12
\stock[5][1]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[5][1]~feeder_combout\ = \Add0~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Add0~0_combout\,
	combout => \stock[5][1]~feeder_combout\);

-- Location: LCCOMB_X30_Y27_N8
\Decoder0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~3_combout\ = (!\prod_sel[3]~input_o\ & \Decoder0~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \prod_sel[3]~input_o\,
	datad => \Decoder0~2_combout\,
	combout => \Decoder0~3_combout\);

-- Location: FF_X30_Y27_N13
\stock[5][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[5][1]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[5][1]~q\);

-- Location: FF_X31_Y27_N17
\stock[7][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~0_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[7][1]~q\);

-- Location: LCCOMB_X30_Y27_N10
\Decoder0~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~19_combout\ = (!\prod_sel[3]~input_o\ & \Decoder0~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \prod_sel[3]~input_o\,
	datad => \Decoder0~12_combout\,
	combout => \Decoder0~19_combout\);

-- Location: FF_X30_Y27_N15
\stock[1][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~0_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[1][1]~q\);

-- Location: LCCOMB_X29_Y27_N12
\stock[3][1]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[3][1]~feeder_combout\ = \Add0~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Add0~0_combout\,
	combout => \stock[3][1]~feeder_combout\);

-- Location: LCCOMB_X29_Y27_N26
\Decoder0~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~21_combout\ = (!\prod_sel[3]~input_o\ & \Decoder0~16_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \prod_sel[3]~input_o\,
	datad => \Decoder0~16_combout\,
	combout => \Decoder0~21_combout\);

-- Location: FF_X29_Y27_N13
\stock[3][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[3][1]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[3][1]~q\);

-- Location: LCCOMB_X30_Y27_N14
\Mux2~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux2~2_combout\ = (\prod_sel[1]~input_o\ & ((\prod_sel[2]~input_o\) # ((!\stock[3][1]~q\)))) # (!\prod_sel[1]~input_o\ & (!\prod_sel[2]~input_o\ & (!\stock[1][1]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100110101011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[1]~input_o\,
	datab => \prod_sel[2]~input_o\,
	datac => \stock[1][1]~q\,
	datad => \stock[3][1]~q\,
	combout => \Mux2~2_combout\);

-- Location: LCCOMB_X31_Y27_N16
\Mux2~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux2~3_combout\ = (\prod_sel[2]~input_o\ & ((\Mux2~2_combout\ & ((!\stock[7][1]~q\))) # (!\Mux2~2_combout\ & (!\stock[5][1]~q\)))) # (!\prod_sel[2]~input_o\ & (((\Mux2~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stock[5][1]~q\,
	datab => \prod_sel[2]~input_o\,
	datac => \stock[7][1]~q\,
	datad => \Mux2~2_combout\,
	combout => \Mux2~3_combout\);

-- Location: LCCOMB_X28_Y27_N0
\stock[4][1]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[4][1]~feeder_combout\ = \Add0~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Add0~0_combout\,
	combout => \stock[4][1]~feeder_combout\);

-- Location: LCCOMB_X28_Y27_N2
\Decoder0~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~7_combout\ = (!\prod_sel[3]~input_o\ & \Decoder0~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \prod_sel[3]~input_o\,
	datad => \Decoder0~6_combout\,
	combout => \Decoder0~7_combout\);

-- Location: FF_X28_Y27_N1
\stock[4][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[4][1]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[4][1]~q\);

-- Location: LCCOMB_X28_Y27_N24
\Decoder0~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~5_combout\ = (!\prod_sel[3]~input_o\ & \Decoder0~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \prod_sel[3]~input_o\,
	datad => \Decoder0~4_combout\,
	combout => \Decoder0~5_combout\);

-- Location: FF_X28_Y27_N27
\stock[6][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~0_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[6][1]~q\);

-- Location: LCCOMB_X29_Y27_N4
\Decoder0~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~20_combout\ = (!\prod_sel[3]~input_o\ & \Decoder0~14_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \prod_sel[3]~input_o\,
	datad => \Decoder0~14_combout\,
	combout => \Decoder0~20_combout\);

-- Location: FF_X29_Y27_N19
\stock[0][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~0_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[0][1]~q\);

-- Location: LCCOMB_X31_Y27_N6
\stock[2][1]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[2][1]~feeder_combout\ = \Add0~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Add0~0_combout\,
	combout => \stock[2][1]~feeder_combout\);

-- Location: LCCOMB_X31_Y27_N4
\Decoder0~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~18_combout\ = (!\prod_sel[3]~input_o\ & \Decoder0~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \prod_sel[3]~input_o\,
	datad => \Decoder0~10_combout\,
	combout => \Decoder0~18_combout\);

-- Location: FF_X31_Y27_N7
\stock[2][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[2][1]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[2][1]~q\);

-- Location: LCCOMB_X29_Y27_N18
\Mux2~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux2~4_combout\ = (\prod_sel[1]~input_o\ & ((\prod_sel[2]~input_o\) # ((!\stock[2][1]~q\)))) # (!\prod_sel[1]~input_o\ & (!\prod_sel[2]~input_o\ & (!\stock[0][1]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100110101011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[1]~input_o\,
	datab => \prod_sel[2]~input_o\,
	datac => \stock[0][1]~q\,
	datad => \stock[2][1]~q\,
	combout => \Mux2~4_combout\);

-- Location: LCCOMB_X28_Y27_N26
\Mux2~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux2~5_combout\ = (\prod_sel[2]~input_o\ & ((\Mux2~4_combout\ & ((!\stock[6][1]~q\))) # (!\Mux2~4_combout\ & (!\stock[4][1]~q\)))) # (!\prod_sel[2]~input_o\ & (((\Mux2~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[2]~input_o\,
	datab => \stock[4][1]~q\,
	datac => \stock[6][1]~q\,
	datad => \Mux2~4_combout\,
	combout => \Mux2~5_combout\);

-- Location: LCCOMB_X32_Y27_N0
\Mux2~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux2~6_combout\ = (\prod_sel[0]~input_o\ & ((\prod_sel[3]~input_o\) # ((\Mux2~3_combout\)))) # (!\prod_sel[0]~input_o\ & (!\prod_sel[3]~input_o\ & ((\Mux2~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[0]~input_o\,
	datab => \prod_sel[3]~input_o\,
	datac => \Mux2~3_combout\,
	datad => \Mux2~5_combout\,
	combout => \Mux2~6_combout\);

-- Location: LCCOMB_X32_Y27_N26
\Mux2~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux2~9_combout\ = (\prod_sel[3]~input_o\ & ((\Mux2~6_combout\ & (\Mux2~8_combout\)) # (!\Mux2~6_combout\ & ((\Mux2~1_combout\))))) # (!\prod_sel[3]~input_o\ & (((\Mux2~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux2~8_combout\,
	datab => \prod_sel[3]~input_o\,
	datac => \Mux2~1_combout\,
	datad => \Mux2~6_combout\,
	combout => \Mux2~9_combout\);

-- Location: LCCOMB_X35_Y27_N6
\Add0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~1_combout\ = \Mux1~9_combout\ $ (((!\Mux3~9_combout\ & !\Mux2~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux1~9_combout\,
	datab => \Mux3~9_combout\,
	datad => \Mux2~9_combout\,
	combout => \Add0~1_combout\);

-- Location: FF_X35_Y27_N31
\stock[15][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~1_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~25_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[15][2]~q\);

-- Location: FF_X36_Y27_N25
\stock[14][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~1_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~23_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[14][2]~q\);

-- Location: FF_X36_Y27_N3
\stock[10][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~1_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[10][2]~q\);

-- Location: LCCOMB_X33_Y27_N8
\stock[11][2]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[11][2]~feeder_combout\ = \Add0~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Add0~1_combout\,
	combout => \stock[11][2]~feeder_combout\);

-- Location: FF_X33_Y27_N9
\stock[11][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[11][2]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[11][2]~q\);

-- Location: LCCOMB_X36_Y27_N2
\Mux1~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux1~7_combout\ = (\prod_sel[2]~input_o\ & (\prod_sel[0]~input_o\)) # (!\prod_sel[2]~input_o\ & ((\prod_sel[0]~input_o\ & ((\stock[11][2]~q\))) # (!\prod_sel[0]~input_o\ & (\stock[10][2]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[2]~input_o\,
	datab => \prod_sel[0]~input_o\,
	datac => \stock[10][2]~q\,
	datad => \stock[11][2]~q\,
	combout => \Mux1~7_combout\);

-- Location: LCCOMB_X36_Y27_N24
\Mux1~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux1~8_combout\ = (\prod_sel[2]~input_o\ & ((\Mux1~7_combout\ & (\stock[15][2]~q\)) # (!\Mux1~7_combout\ & ((\stock[14][2]~q\))))) # (!\prod_sel[2]~input_o\ & (((\Mux1~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[2]~input_o\,
	datab => \stock[15][2]~q\,
	datac => \stock[14][2]~q\,
	datad => \Mux1~7_combout\,
	combout => \Mux1~8_combout\);

-- Location: LCCOMB_X32_Y28_N6
\stock[9][2]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[9][2]~feeder_combout\ = \Add0~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Add0~1_combout\,
	combout => \stock[9][2]~feeder_combout\);

-- Location: FF_X32_Y28_N7
\stock[9][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[9][2]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[9][2]~q\);

-- Location: FF_X32_Y27_N9
\stock[13][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~1_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[13][2]~q\);

-- Location: FF_X33_Y27_N7
\stock[8][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~1_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[8][2]~q\);

-- Location: LCCOMB_X35_Y27_N28
\stock[12][2]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[12][2]~feeder_combout\ = \Add0~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Add0~1_combout\,
	combout => \stock[12][2]~feeder_combout\);

-- Location: FF_X35_Y27_N29
\stock[12][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[12][2]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[12][2]~q\);

-- Location: LCCOMB_X33_Y27_N6
\Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux1~0_combout\ = (\prod_sel[0]~input_o\ & (\prod_sel[2]~input_o\)) # (!\prod_sel[0]~input_o\ & ((\prod_sel[2]~input_o\ & ((\stock[12][2]~q\))) # (!\prod_sel[2]~input_o\ & (\stock[8][2]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[0]~input_o\,
	datab => \prod_sel[2]~input_o\,
	datac => \stock[8][2]~q\,
	datad => \stock[12][2]~q\,
	combout => \Mux1~0_combout\);

-- Location: LCCOMB_X32_Y27_N8
\Mux1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux1~1_combout\ = (\prod_sel[0]~input_o\ & ((\Mux1~0_combout\ & ((\stock[13][2]~q\))) # (!\Mux1~0_combout\ & (\stock[9][2]~q\)))) # (!\prod_sel[0]~input_o\ & (((\Mux1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[0]~input_o\,
	datab => \stock[9][2]~q\,
	datac => \stock[13][2]~q\,
	datad => \Mux1~0_combout\,
	combout => \Mux1~1_combout\);

-- Location: LCCOMB_X28_Y27_N28
\stock[6][2]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[6][2]~feeder_combout\ = \Add0~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Add0~1_combout\,
	combout => \stock[6][2]~feeder_combout\);

-- Location: FF_X28_Y27_N29
\stock[6][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[6][2]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[6][2]~q\);

-- Location: FF_X31_Y27_N27
\stock[7][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~1_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[7][2]~q\);

-- Location: FF_X31_Y27_N29
\stock[2][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~1_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[2][2]~q\);

-- Location: LCCOMB_X29_Y27_N24
\stock[3][2]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[3][2]~feeder_combout\ = \Add0~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Add0~1_combout\,
	combout => \stock[3][2]~feeder_combout\);

-- Location: FF_X29_Y27_N25
\stock[3][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[3][2]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[3][2]~q\);

-- Location: LCCOMB_X31_Y27_N28
\Mux1~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux1~2_combout\ = (\prod_sel[2]~input_o\ & (\prod_sel[0]~input_o\)) # (!\prod_sel[2]~input_o\ & ((\prod_sel[0]~input_o\ & ((\stock[3][2]~q\))) # (!\prod_sel[0]~input_o\ & (\stock[2][2]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[2]~input_o\,
	datab => \prod_sel[0]~input_o\,
	datac => \stock[2][2]~q\,
	datad => \stock[3][2]~q\,
	combout => \Mux1~2_combout\);

-- Location: LCCOMB_X31_Y27_N26
\Mux1~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux1~3_combout\ = (\prod_sel[2]~input_o\ & ((\Mux1~2_combout\ & ((\stock[7][2]~q\))) # (!\Mux1~2_combout\ & (\stock[6][2]~q\)))) # (!\prod_sel[2]~input_o\ & (((\Mux1~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stock[6][2]~q\,
	datab => \prod_sel[2]~input_o\,
	datac => \stock[7][2]~q\,
	datad => \Mux1~2_combout\,
	combout => \Mux1~3_combout\);

-- Location: LCCOMB_X30_Y27_N0
\stock[1][2]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[1][2]~feeder_combout\ = \Add0~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Add0~1_combout\,
	combout => \stock[1][2]~feeder_combout\);

-- Location: FF_X30_Y27_N1
\stock[1][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[1][2]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[1][2]~q\);

-- Location: FF_X30_Y27_N23
\stock[5][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~1_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[5][2]~q\);

-- Location: FF_X29_Y27_N15
\stock[0][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~1_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[0][2]~q\);

-- Location: LCCOMB_X28_Y27_N18
\stock[4][2]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[4][2]~feeder_combout\ = \Add0~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Add0~1_combout\,
	combout => \stock[4][2]~feeder_combout\);

-- Location: FF_X28_Y27_N19
\stock[4][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[4][2]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[4][2]~q\);

-- Location: LCCOMB_X29_Y27_N14
\Mux1~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux1~4_combout\ = (\prod_sel[0]~input_o\ & (\prod_sel[2]~input_o\)) # (!\prod_sel[0]~input_o\ & ((\prod_sel[2]~input_o\ & ((\stock[4][2]~q\))) # (!\prod_sel[2]~input_o\ & (\stock[0][2]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[0]~input_o\,
	datab => \prod_sel[2]~input_o\,
	datac => \stock[0][2]~q\,
	datad => \stock[4][2]~q\,
	combout => \Mux1~4_combout\);

-- Location: LCCOMB_X30_Y27_N22
\Mux1~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux1~5_combout\ = (\prod_sel[0]~input_o\ & ((\Mux1~4_combout\ & ((\stock[5][2]~q\))) # (!\Mux1~4_combout\ & (\stock[1][2]~q\)))) # (!\prod_sel[0]~input_o\ & (((\Mux1~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[0]~input_o\,
	datab => \stock[1][2]~q\,
	datac => \stock[5][2]~q\,
	datad => \Mux1~4_combout\,
	combout => \Mux1~5_combout\);

-- Location: LCCOMB_X31_Y27_N8
\Mux1~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux1~6_combout\ = (\prod_sel[1]~input_o\ & ((\prod_sel[3]~input_o\) # ((\Mux1~3_combout\)))) # (!\prod_sel[1]~input_o\ & (!\prod_sel[3]~input_o\ & ((\Mux1~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[1]~input_o\,
	datab => \prod_sel[3]~input_o\,
	datac => \Mux1~3_combout\,
	datad => \Mux1~5_combout\,
	combout => \Mux1~6_combout\);

-- Location: LCCOMB_X32_Y27_N30
\Mux1~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux1~9_combout\ = (\prod_sel[3]~input_o\ & ((\Mux1~6_combout\ & (\Mux1~8_combout\)) # (!\Mux1~6_combout\ & ((\Mux1~1_combout\))))) # (!\prod_sel[3]~input_o\ & (((\Mux1~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux1~8_combout\,
	datab => \prod_sel[3]~input_o\,
	datac => \Mux1~1_combout\,
	datad => \Mux1~6_combout\,
	combout => \Mux1~9_combout\);

-- Location: LCCOMB_X32_Y27_N14
\Add0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~2_combout\ = \Mux0~9_combout\ $ (((!\Mux1~9_combout\ & (!\Mux3~9_combout\ & !\Mux2~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux1~9_combout\,
	datab => \Mux0~9_combout\,
	datac => \Mux3~9_combout\,
	datad => \Mux2~9_combout\,
	combout => \Add0~2_combout\);

-- Location: FF_X32_Y27_N15
\stock[15][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~2_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~25_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[15][3]~q\);

-- Location: FF_X32_Y27_N21
\stock[13][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~2_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[13][3]~q\);

-- Location: FF_X35_Y27_N13
\stock[12][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~2_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[12][3]~q\);

-- Location: LCCOMB_X36_Y27_N26
\stock[14][3]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[14][3]~feeder_combout\ = \Add0~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Add0~2_combout\,
	combout => \stock[14][3]~feeder_combout\);

-- Location: FF_X36_Y27_N27
\stock[14][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[14][3]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~23_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[14][3]~q\);

-- Location: LCCOMB_X35_Y27_N12
\Mux0~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux0~7_combout\ = (\prod_sel[1]~input_o\ & ((\prod_sel[0]~input_o\) # ((\stock[14][3]~q\)))) # (!\prod_sel[1]~input_o\ & (!\prod_sel[0]~input_o\ & (\stock[12][3]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[1]~input_o\,
	datab => \prod_sel[0]~input_o\,
	datac => \stock[12][3]~q\,
	datad => \stock[14][3]~q\,
	combout => \Mux0~7_combout\);

-- Location: LCCOMB_X32_Y27_N20
\Mux0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux0~8_combout\ = (\prod_sel[0]~input_o\ & ((\Mux0~7_combout\ & (\stock[15][3]~q\)) # (!\Mux0~7_combout\ & ((\stock[13][3]~q\))))) # (!\prod_sel[0]~input_o\ & (((\Mux0~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[0]~input_o\,
	datab => \stock[15][3]~q\,
	datac => \stock[13][3]~q\,
	datad => \Mux0~7_combout\,
	combout => \Mux0~8_combout\);

-- Location: LCCOMB_X36_Y27_N0
\stock[10][3]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[10][3]~feeder_combout\ = \Add0~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Add0~2_combout\,
	combout => \stock[10][3]~feeder_combout\);

-- Location: FF_X36_Y27_N1
\stock[10][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[10][3]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[10][3]~q\);

-- Location: FF_X33_Y27_N1
\stock[11][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~2_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[11][3]~q\);

-- Location: FF_X33_Y27_N11
\stock[8][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~2_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[8][3]~q\);

-- Location: LCCOMB_X32_Y28_N8
\stock[9][3]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[9][3]~feeder_combout\ = \Add0~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Add0~2_combout\,
	combout => \stock[9][3]~feeder_combout\);

-- Location: FF_X32_Y28_N9
\stock[9][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[9][3]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[9][3]~q\);

-- Location: LCCOMB_X33_Y27_N10
\Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux0~0_combout\ = (\prod_sel[0]~input_o\ & ((\prod_sel[1]~input_o\) # ((\stock[9][3]~q\)))) # (!\prod_sel[0]~input_o\ & (!\prod_sel[1]~input_o\ & (\stock[8][3]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[0]~input_o\,
	datab => \prod_sel[1]~input_o\,
	datac => \stock[8][3]~q\,
	datad => \stock[9][3]~q\,
	combout => \Mux0~0_combout\);

-- Location: LCCOMB_X33_Y27_N0
\Mux0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux0~1_combout\ = (\prod_sel[1]~input_o\ & ((\Mux0~0_combout\ & ((\stock[11][3]~q\))) # (!\Mux0~0_combout\ & (\stock[10][3]~q\)))) # (!\prod_sel[1]~input_o\ & (((\Mux0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[1]~input_o\,
	datab => \stock[10][3]~q\,
	datac => \stock[11][3]~q\,
	datad => \Mux0~0_combout\,
	combout => \Mux0~1_combout\);

-- Location: LCCOMB_X31_Y27_N0
\stock[2][3]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[2][3]~feeder_combout\ = \Add0~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Add0~2_combout\,
	combout => \stock[2][3]~feeder_combout\);

-- Location: FF_X31_Y27_N1
\stock[2][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[2][3]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[2][3]~q\);

-- Location: FF_X29_Y27_N11
\stock[3][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~2_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[3][3]~q\);

-- Location: FF_X29_Y27_N1
\stock[0][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~2_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[0][3]~q\);

-- Location: LCCOMB_X30_Y27_N2
\stock[1][3]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[1][3]~feeder_combout\ = \Add0~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Add0~2_combout\,
	combout => \stock[1][3]~feeder_combout\);

-- Location: FF_X30_Y27_N3
\stock[1][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[1][3]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[1][3]~q\);

-- Location: LCCOMB_X29_Y27_N0
\Mux0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux0~4_combout\ = (\prod_sel[0]~input_o\ & ((\prod_sel[1]~input_o\) # ((\stock[1][3]~q\)))) # (!\prod_sel[0]~input_o\ & (!\prod_sel[1]~input_o\ & (\stock[0][3]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[0]~input_o\,
	datab => \prod_sel[1]~input_o\,
	datac => \stock[0][3]~q\,
	datad => \stock[1][3]~q\,
	combout => \Mux0~4_combout\);

-- Location: LCCOMB_X29_Y27_N10
\Mux0~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux0~5_combout\ = (\prod_sel[1]~input_o\ & ((\Mux0~4_combout\ & ((\stock[3][3]~q\))) # (!\Mux0~4_combout\ & (\stock[2][3]~q\)))) # (!\prod_sel[1]~input_o\ & (((\Mux0~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[1]~input_o\,
	datab => \stock[2][3]~q\,
	datac => \stock[3][3]~q\,
	datad => \Mux0~4_combout\,
	combout => \Mux0~5_combout\);

-- Location: LCCOMB_X28_Y27_N12
\stock[6][3]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[6][3]~feeder_combout\ = \Add0~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Add0~2_combout\,
	combout => \stock[6][3]~feeder_combout\);

-- Location: FF_X28_Y27_N13
\stock[6][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[6][3]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[6][3]~q\);

-- Location: FF_X31_Y27_N19
\stock[7][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~2_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[7][3]~q\);

-- Location: FF_X28_Y27_N11
\stock[4][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Add0~2_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[4][3]~q\);

-- Location: LCCOMB_X30_Y27_N16
\stock[5][3]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[5][3]~feeder_combout\ = \Add0~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Add0~2_combout\,
	combout => \stock[5][3]~feeder_combout\);

-- Location: FF_X30_Y27_N17
\stock[5][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[5][3]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[5][3]~q\);

-- Location: LCCOMB_X28_Y27_N10
\Mux0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux0~2_combout\ = (\prod_sel[0]~input_o\ & ((\prod_sel[1]~input_o\) # ((\stock[5][3]~q\)))) # (!\prod_sel[0]~input_o\ & (!\prod_sel[1]~input_o\ & (\stock[4][3]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[0]~input_o\,
	datab => \prod_sel[1]~input_o\,
	datac => \stock[4][3]~q\,
	datad => \stock[5][3]~q\,
	combout => \Mux0~2_combout\);

-- Location: LCCOMB_X31_Y27_N18
\Mux0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux0~3_combout\ = (\prod_sel[1]~input_o\ & ((\Mux0~2_combout\ & ((\stock[7][3]~q\))) # (!\Mux0~2_combout\ & (\stock[6][3]~q\)))) # (!\prod_sel[1]~input_o\ & (((\Mux0~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[1]~input_o\,
	datab => \stock[6][3]~q\,
	datac => \stock[7][3]~q\,
	datad => \Mux0~2_combout\,
	combout => \Mux0~3_combout\);

-- Location: LCCOMB_X31_Y27_N14
\Mux0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux0~6_combout\ = (\prod_sel[2]~input_o\ & ((\prod_sel[3]~input_o\) # ((\Mux0~3_combout\)))) # (!\prod_sel[2]~input_o\ & (!\prod_sel[3]~input_o\ & (\Mux0~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[2]~input_o\,
	datab => \prod_sel[3]~input_o\,
	datac => \Mux0~5_combout\,
	datad => \Mux0~3_combout\,
	combout => \Mux0~6_combout\);

-- Location: LCCOMB_X32_Y27_N12
\Mux0~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux0~9_combout\ = (\prod_sel[3]~input_o\ & ((\Mux0~6_combout\ & (\Mux0~8_combout\)) # (!\Mux0~6_combout\ & ((\Mux0~1_combout\))))) # (!\prod_sel[3]~input_o\ & (((\Mux0~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[3]~input_o\,
	datab => \Mux0~8_combout\,
	datac => \Mux0~1_combout\,
	datad => \Mux0~6_combout\,
	combout => \Mux0~9_combout\);

-- Location: LCCOMB_X32_Y27_N6
\Decoder0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~0_combout\ = (\Mux1~9_combout\) # ((\Mux3~9_combout\) # (\Mux0~9_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux1~9_combout\,
	datac => \Mux3~9_combout\,
	datad => \Mux0~9_combout\,
	combout => \Decoder0~0_combout\);

-- Location: LCCOMB_X32_Y27_N28
\Decoder0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~1_combout\ = (!\LessThan0~14_combout\ & (\buy_btn~input_o\ & ((\Mux2~9_combout\) # (\Decoder0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan0~14_combout\,
	datab => \buy_btn~input_o\,
	datac => \Mux2~9_combout\,
	datad => \Decoder0~0_combout\,
	combout => \Decoder0~1_combout\);

-- Location: LCCOMB_X32_Y27_N24
\Decoder0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~8_combout\ = (\prod_sel[0]~input_o\ & (\prod_sel[1]~input_o\ & (\prod_sel[2]~input_o\ & \Decoder0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[0]~input_o\,
	datab => \prod_sel[1]~input_o\,
	datac => \prod_sel[2]~input_o\,
	datad => \Decoder0~1_combout\,
	combout => \Decoder0~8_combout\);

-- Location: LCCOMB_X31_Y27_N10
\Decoder0~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~9_combout\ = (!\prod_sel[3]~input_o\ & \Decoder0~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \prod_sel[3]~input_o\,
	datad => \Decoder0~8_combout\,
	combout => \Decoder0~9_combout\);

-- Location: FF_X31_Y27_N13
\stock[7][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[7][0]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[7][0]~q\);

-- Location: FF_X30_Y27_N25
\stock[5][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Mux3~9_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[5][0]~q\);

-- Location: FF_X28_Y27_N23
\stock[4][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Mux3~9_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[4][0]~q\);

-- Location: LCCOMB_X28_Y27_N20
\stock[6][0]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[6][0]~feeder_combout\ = \Mux3~9_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Mux3~9_combout\,
	combout => \stock[6][0]~feeder_combout\);

-- Location: FF_X28_Y27_N21
\stock[6][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[6][0]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[6][0]~q\);

-- Location: LCCOMB_X28_Y27_N22
\Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux3~0_combout\ = (\prod_sel[0]~input_o\ & (\prod_sel[1]~input_o\)) # (!\prod_sel[0]~input_o\ & ((\prod_sel[1]~input_o\ & ((!\stock[6][0]~q\))) # (!\prod_sel[1]~input_o\ & (!\stock[4][0]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100111001101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[0]~input_o\,
	datab => \prod_sel[1]~input_o\,
	datac => \stock[4][0]~q\,
	datad => \stock[6][0]~q\,
	combout => \Mux3~0_combout\);

-- Location: LCCOMB_X30_Y27_N24
\Mux3~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux3~1_combout\ = (\prod_sel[0]~input_o\ & ((\Mux3~0_combout\ & (!\stock[7][0]~q\)) # (!\Mux3~0_combout\ & ((!\stock[5][0]~q\))))) # (!\prod_sel[0]~input_o\ & (((\Mux3~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[0]~input_o\,
	datab => \stock[7][0]~q\,
	datac => \stock[5][0]~q\,
	datad => \Mux3~0_combout\,
	combout => \Mux3~1_combout\);

-- Location: FF_X32_Y27_N23
\stock[15][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Mux3~9_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~25_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[15][0]~q\);

-- Location: FF_X32_Y27_N5
\stock[13][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Mux3~9_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[13][0]~q\);

-- Location: FF_X35_Y27_N17
\stock[12][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Mux3~9_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[12][0]~q\);

-- Location: LCCOMB_X36_Y27_N18
\stock[14][0]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[14][0]~feeder_combout\ = \Mux3~9_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Mux3~9_combout\,
	combout => \stock[14][0]~feeder_combout\);

-- Location: FF_X36_Y27_N19
\stock[14][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[14][0]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~23_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[14][0]~q\);

-- Location: LCCOMB_X35_Y27_N16
\Mux3~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux3~7_combout\ = (\prod_sel[1]~input_o\ & ((\prod_sel[0]~input_o\) # ((!\stock[14][0]~q\)))) # (!\prod_sel[1]~input_o\ & (!\prod_sel[0]~input_o\ & (!\stock[12][0]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100110101011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[1]~input_o\,
	datab => \prod_sel[0]~input_o\,
	datac => \stock[12][0]~q\,
	datad => \stock[14][0]~q\,
	combout => \Mux3~7_combout\);

-- Location: LCCOMB_X32_Y27_N4
\Mux3~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux3~8_combout\ = (\prod_sel[0]~input_o\ & ((\Mux3~7_combout\ & (!\stock[15][0]~q\)) # (!\Mux3~7_combout\ & ((!\stock[13][0]~q\))))) # (!\prod_sel[0]~input_o\ & (((\Mux3~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[0]~input_o\,
	datab => \stock[15][0]~q\,
	datac => \stock[13][0]~q\,
	datad => \Mux3~7_combout\,
	combout => \Mux3~8_combout\);

-- Location: LCCOMB_X36_Y27_N4
\stock[10][0]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[10][0]~feeder_combout\ = \Mux3~9_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Mux3~9_combout\,
	combout => \stock[10][0]~feeder_combout\);

-- Location: FF_X36_Y27_N5
\stock[10][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[10][0]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[10][0]~q\);

-- Location: FF_X33_Y27_N31
\stock[11][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Mux3~9_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[11][0]~q\);

-- Location: FF_X33_Y27_N21
\stock[8][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Mux3~9_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[8][0]~q\);

-- Location: LCCOMB_X32_Y28_N30
\stock[9][0]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[9][0]~feeder_combout\ = \Mux3~9_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Mux3~9_combout\,
	combout => \stock[9][0]~feeder_combout\);

-- Location: FF_X32_Y28_N31
\stock[9][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[9][0]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[9][0]~q\);

-- Location: LCCOMB_X33_Y27_N20
\Mux3~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux3~2_combout\ = (\prod_sel[0]~input_o\ & ((\prod_sel[1]~input_o\) # ((!\stock[9][0]~q\)))) # (!\prod_sel[0]~input_o\ & (!\prod_sel[1]~input_o\ & (!\stock[8][0]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100110101011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[0]~input_o\,
	datab => \prod_sel[1]~input_o\,
	datac => \stock[8][0]~q\,
	datad => \stock[9][0]~q\,
	combout => \Mux3~2_combout\);

-- Location: LCCOMB_X33_Y27_N30
\Mux3~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux3~3_combout\ = (\prod_sel[1]~input_o\ & ((\Mux3~2_combout\ & ((!\stock[11][0]~q\))) # (!\Mux3~2_combout\ & (!\stock[10][0]~q\)))) # (!\prod_sel[1]~input_o\ & (((\Mux3~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[1]~input_o\,
	datab => \stock[10][0]~q\,
	datac => \stock[11][0]~q\,
	datad => \Mux3~2_combout\,
	combout => \Mux3~3_combout\);

-- Location: LCCOMB_X31_Y27_N22
\stock[2][0]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[2][0]~feeder_combout\ = \Mux3~9_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Mux3~9_combout\,
	combout => \stock[2][0]~feeder_combout\);

-- Location: FF_X31_Y27_N23
\stock[2][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[2][0]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[2][0]~q\);

-- Location: FF_X29_Y27_N7
\stock[3][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Mux3~9_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[3][0]~q\);

-- Location: FF_X29_Y27_N21
\stock[0][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \Mux3~9_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[0][0]~q\);

-- Location: LCCOMB_X30_Y27_N18
\stock[1][0]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \stock[1][0]~feeder_combout\ = \Mux3~9_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Mux3~9_combout\,
	combout => \stock[1][0]~feeder_combout\);

-- Location: FF_X30_Y27_N19
\stock[1][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \stock[1][0]~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \stock[1][0]~q\);

-- Location: LCCOMB_X29_Y27_N20
\Mux3~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux3~4_combout\ = (\prod_sel[0]~input_o\ & ((\prod_sel[1]~input_o\) # ((!\stock[1][0]~q\)))) # (!\prod_sel[0]~input_o\ & (!\prod_sel[1]~input_o\ & (!\stock[0][0]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100110101011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[0]~input_o\,
	datab => \prod_sel[1]~input_o\,
	datac => \stock[0][0]~q\,
	datad => \stock[1][0]~q\,
	combout => \Mux3~4_combout\);

-- Location: LCCOMB_X29_Y27_N6
\Mux3~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux3~5_combout\ = (\prod_sel[1]~input_o\ & ((\Mux3~4_combout\ & ((!\stock[3][0]~q\))) # (!\Mux3~4_combout\ & (!\stock[2][0]~q\)))) # (!\prod_sel[1]~input_o\ & (((\Mux3~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stock[2][0]~q\,
	datab => \prod_sel[1]~input_o\,
	datac => \stock[3][0]~q\,
	datad => \Mux3~4_combout\,
	combout => \Mux3~5_combout\);

-- Location: LCCOMB_X33_Y27_N24
\Mux3~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux3~6_combout\ = (\prod_sel[2]~input_o\ & (\prod_sel[3]~input_o\)) # (!\prod_sel[2]~input_o\ & ((\prod_sel[3]~input_o\ & (\Mux3~3_combout\)) # (!\prod_sel[3]~input_o\ & ((\Mux3~5_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \prod_sel[2]~input_o\,
	datab => \prod_sel[3]~input_o\,
	datac => \Mux3~3_combout\,
	datad => \Mux3~5_combout\,
	combout => \Mux3~6_combout\);

-- Location: LCCOMB_X32_Y27_N22
\Mux3~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux3~9_combout\ = (\prod_sel[2]~input_o\ & ((\Mux3~6_combout\ & ((\Mux3~8_combout\))) # (!\Mux3~6_combout\ & (\Mux3~1_combout\)))) # (!\prod_sel[2]~input_o\ & (((\Mux3~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux3~1_combout\,
	datab => \prod_sel[2]~input_o\,
	datac => \Mux3~8_combout\,
	datad => \Mux3~6_combout\,
	combout => \Mux3~9_combout\);

-- Location: LCCOMB_X31_Y28_N0
\cambio_reg[0]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cambio_reg[0]~8_combout\ = (\precio_in[0]~input_o\ & (\saldo_in[0]~input_o\ $ (VCC))) # (!\precio_in[0]~input_o\ & ((\saldo_in[0]~input_o\) # (GND)))
-- \cambio_reg[0]~9\ = CARRY((\saldo_in[0]~input_o\) # (!\precio_in[0]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011011011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \precio_in[0]~input_o\,
	datab => \saldo_in[0]~input_o\,
	datad => VCC,
	combout => \cambio_reg[0]~8_combout\,
	cout => \cambio_reg[0]~9\);

-- Location: FF_X32_Y28_N5
\cambio_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \cambio_reg[0]~8_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	ena => \Decoder0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cambio_reg(0));

-- Location: LCCOMB_X31_Y28_N2
\cambio_reg[1]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cambio_reg[1]~10_combout\ = (\saldo_in[1]~input_o\ & ((\precio_in[1]~input_o\ & (!\cambio_reg[0]~9\)) # (!\precio_in[1]~input_o\ & (\cambio_reg[0]~9\ & VCC)))) # (!\saldo_in[1]~input_o\ & ((\precio_in[1]~input_o\ & ((\cambio_reg[0]~9\) # (GND))) # 
-- (!\precio_in[1]~input_o\ & (!\cambio_reg[0]~9\))))
-- \cambio_reg[1]~11\ = CARRY((\saldo_in[1]~input_o\ & (\precio_in[1]~input_o\ & !\cambio_reg[0]~9\)) # (!\saldo_in[1]~input_o\ & ((\precio_in[1]~input_o\) # (!\cambio_reg[0]~9\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_in[1]~input_o\,
	datab => \precio_in[1]~input_o\,
	datad => VCC,
	cin => \cambio_reg[0]~9\,
	combout => \cambio_reg[1]~10_combout\,
	cout => \cambio_reg[1]~11\);

-- Location: FF_X31_Y28_N3
\cambio_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cambio_reg[1]~10_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cambio_reg(1));

-- Location: LCCOMB_X31_Y28_N4
\cambio_reg[2]~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cambio_reg[2]~12_combout\ = ((\saldo_in[2]~input_o\ $ (\precio_in[2]~input_o\ $ (\cambio_reg[1]~11\)))) # (GND)
-- \cambio_reg[2]~13\ = CARRY((\saldo_in[2]~input_o\ & ((!\cambio_reg[1]~11\) # (!\precio_in[2]~input_o\))) # (!\saldo_in[2]~input_o\ & (!\precio_in[2]~input_o\ & !\cambio_reg[1]~11\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_in[2]~input_o\,
	datab => \precio_in[2]~input_o\,
	datad => VCC,
	cin => \cambio_reg[1]~11\,
	combout => \cambio_reg[2]~12_combout\,
	cout => \cambio_reg[2]~13\);

-- Location: FF_X31_Y28_N5
\cambio_reg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cambio_reg[2]~12_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cambio_reg(2));

-- Location: LCCOMB_X31_Y28_N6
\cambio_reg[3]~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cambio_reg[3]~14_combout\ = (\precio_in[3]~input_o\ & ((\saldo_in[3]~input_o\ & (!\cambio_reg[2]~13\)) # (!\saldo_in[3]~input_o\ & ((\cambio_reg[2]~13\) # (GND))))) # (!\precio_in[3]~input_o\ & ((\saldo_in[3]~input_o\ & (\cambio_reg[2]~13\ & VCC)) # 
-- (!\saldo_in[3]~input_o\ & (!\cambio_reg[2]~13\))))
-- \cambio_reg[3]~15\ = CARRY((\precio_in[3]~input_o\ & ((!\cambio_reg[2]~13\) # (!\saldo_in[3]~input_o\))) # (!\precio_in[3]~input_o\ & (!\saldo_in[3]~input_o\ & !\cambio_reg[2]~13\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \precio_in[3]~input_o\,
	datab => \saldo_in[3]~input_o\,
	datad => VCC,
	cin => \cambio_reg[2]~13\,
	combout => \cambio_reg[3]~14_combout\,
	cout => \cambio_reg[3]~15\);

-- Location: FF_X31_Y28_N7
\cambio_reg[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cambio_reg[3]~14_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cambio_reg(3));

-- Location: LCCOMB_X31_Y28_N8
\cambio_reg[4]~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cambio_reg[4]~16_combout\ = ((\saldo_in[4]~input_o\ $ (\precio_in[4]~input_o\ $ (\cambio_reg[3]~15\)))) # (GND)
-- \cambio_reg[4]~17\ = CARRY((\saldo_in[4]~input_o\ & ((!\cambio_reg[3]~15\) # (!\precio_in[4]~input_o\))) # (!\saldo_in[4]~input_o\ & (!\precio_in[4]~input_o\ & !\cambio_reg[3]~15\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_in[4]~input_o\,
	datab => \precio_in[4]~input_o\,
	datad => VCC,
	cin => \cambio_reg[3]~15\,
	combout => \cambio_reg[4]~16_combout\,
	cout => \cambio_reg[4]~17\);

-- Location: FF_X31_Y28_N9
\cambio_reg[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cambio_reg[4]~16_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cambio_reg(4));

-- Location: LCCOMB_X31_Y28_N10
\cambio_reg[5]~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cambio_reg[5]~18_combout\ = (\precio_in[5]~input_o\ & ((\saldo_in[5]~input_o\ & (!\cambio_reg[4]~17\)) # (!\saldo_in[5]~input_o\ & ((\cambio_reg[4]~17\) # (GND))))) # (!\precio_in[5]~input_o\ & ((\saldo_in[5]~input_o\ & (\cambio_reg[4]~17\ & VCC)) # 
-- (!\saldo_in[5]~input_o\ & (!\cambio_reg[4]~17\))))
-- \cambio_reg[5]~19\ = CARRY((\precio_in[5]~input_o\ & ((!\cambio_reg[4]~17\) # (!\saldo_in[5]~input_o\))) # (!\precio_in[5]~input_o\ & (!\saldo_in[5]~input_o\ & !\cambio_reg[4]~17\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \precio_in[5]~input_o\,
	datab => \saldo_in[5]~input_o\,
	datad => VCC,
	cin => \cambio_reg[4]~17\,
	combout => \cambio_reg[5]~18_combout\,
	cout => \cambio_reg[5]~19\);

-- Location: FF_X31_Y28_N11
\cambio_reg[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cambio_reg[5]~18_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cambio_reg(5));

-- Location: LCCOMB_X31_Y28_N12
\cambio_reg[6]~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cambio_reg[6]~20_combout\ = ((\precio_in[6]~input_o\ $ (\saldo_in[6]~input_o\ $ (\cambio_reg[5]~19\)))) # (GND)
-- \cambio_reg[6]~21\ = CARRY((\precio_in[6]~input_o\ & (\saldo_in[6]~input_o\ & !\cambio_reg[5]~19\)) # (!\precio_in[6]~input_o\ & ((\saldo_in[6]~input_o\) # (!\cambio_reg[5]~19\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \precio_in[6]~input_o\,
	datab => \saldo_in[6]~input_o\,
	datad => VCC,
	cin => \cambio_reg[5]~19\,
	combout => \cambio_reg[6]~20_combout\,
	cout => \cambio_reg[6]~21\);

-- Location: FF_X31_Y28_N13
\cambio_reg[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cambio_reg[6]~20_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cambio_reg(6));

-- Location: LCCOMB_X31_Y28_N14
\cambio_reg[7]~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cambio_reg[7]~22_combout\ = \precio_in[7]~input_o\ $ (\cambio_reg[6]~21\ $ (!\saldo_in[7]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \precio_in[7]~input_o\,
	datad => \saldo_in[7]~input_o\,
	cin => \cambio_reg[6]~21\,
	combout => \cambio_reg[7]~22_combout\);

-- Location: FF_X31_Y28_N15
\cambio_reg[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cambio_reg[7]~22_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Decoder0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cambio_reg(7));

-- Location: LCCOMB_X35_Y27_N26
\Equal0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = (!\Mux3~9_combout\ & (!\Mux0~9_combout\ & (!\Mux1~9_combout\ & !\Mux2~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux3~9_combout\,
	datab => \Mux0~9_combout\,
	datac => \Mux1~9_combout\,
	datad => \Mux2~9_combout\,
	combout => \Equal0~0_combout\);

-- Location: LCCOMB_X35_Y27_N30
\process_0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \process_0~0_combout\ = (!\Equal0~0_combout\ & !\LessThan0~14_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000100010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~0_combout\,
	datab => \LessThan0~14_combout\,
	combout => \process_0~0_combout\);

ww_stock_out(0) <= \stock_out[0]~output_o\;

ww_stock_out(1) <= \stock_out[1]~output_o\;

ww_stock_out(2) <= \stock_out[2]~output_o\;

ww_stock_out(3) <= \stock_out[3]~output_o\;

ww_cambio_out(0) <= \cambio_out[0]~output_o\;

ww_cambio_out(1) <= \cambio_out[1]~output_o\;

ww_cambio_out(2) <= \cambio_out[2]~output_o\;

ww_cambio_out(3) <= \cambio_out[3]~output_o\;

ww_cambio_out(4) <= \cambio_out[4]~output_o\;

ww_cambio_out(5) <= \cambio_out[5]~output_o\;

ww_cambio_out(6) <= \cambio_out[6]~output_o\;

ww_cambio_out(7) <= \cambio_out[7]~output_o\;

ww_led_alert <= \led_alert~output_o\;

ww_led_disp <= \led_disp~output_o\;

ww_ready <= \ready~output_o\;
END structure;


