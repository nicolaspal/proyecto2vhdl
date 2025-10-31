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

-- DATE "10/28/2025 16:48:23"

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

ENTITY 	fsm_controller IS
    PORT (
	clk : IN std_logic;
	reset : IN std_logic;
	tick_1s : IN std_logic;
	buy_btn : IN std_logic;
	saldo_in : IN IEEE.NUMERIC_STD.unsigned(7 DOWNTO 0);
	precio_in : IN IEEE.NUMERIC_STD.unsigned(7 DOWNTO 0);
	stock_in : IN IEEE.NUMERIC_STD.unsigned(3 DOWNTO 0);
	cambio_out : OUT IEEE.NUMERIC_STD.unsigned(7 DOWNTO 0);
	led_alert : OUT std_logic;
	led_disp : OUT std_logic;
	ready : OUT std_logic;
	show_cambio : OUT std_logic
	);
END fsm_controller;

-- Design Ports Information
-- cambio_out[0]	=>  Location: PIN_AA2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cambio_out[1]	=>  Location: PIN_R8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cambio_out[2]	=>  Location: PIN_T8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cambio_out[3]	=>  Location: PIN_V3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cambio_out[4]	=>  Location: PIN_P7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cambio_out[5]	=>  Location: PIN_V4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cambio_out[6]	=>  Location: PIN_M7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cambio_out[7]	=>  Location: PIN_T4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led_alert	=>  Location: PIN_P5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led_disp	=>  Location: PIN_V5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ready	=>  Location: PIN_P6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- show_cambio	=>  Location: PIN_R5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- stock_in[0]	=>  Location: PIN_N8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- stock_in[1]	=>  Location: PIN_W2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- stock_in[2]	=>  Location: PIN_W1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- stock_in[3]	=>  Location: PIN_M8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- saldo_in[7]	=>  Location: PIN_Y2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- precio_in[7]	=>  Location: PIN_T7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- saldo_in[6]	=>  Location: PIN_R10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- precio_in[6]	=>  Location: PIN_R7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- saldo_in[5]	=>  Location: PIN_V6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- precio_in[5]	=>  Location: PIN_R11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- saldo_in[4]	=>  Location: PIN_U8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- precio_in[4]	=>  Location: PIN_AA1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- saldo_in[3]	=>  Location: PIN_R6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- precio_in[3]	=>  Location: PIN_Y4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- saldo_in[2]	=>  Location: PIN_N7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- precio_in[2]	=>  Location: PIN_T9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- saldo_in[1]	=>  Location: PIN_T3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- precio_in[1]	=>  Location: PIN_T5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- saldo_in[0]	=>  Location: PIN_Y1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- precio_in[0]	=>  Location: PIN_P8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_G2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset	=>  Location: PIN_G1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- tick_1s	=>  Location: PIN_U7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- buy_btn	=>  Location: PIN_R9,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF fsm_controller IS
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
SIGNAL ww_tick_1s : std_logic;
SIGNAL ww_buy_btn : std_logic;
SIGNAL ww_saldo_in : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_precio_in : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_stock_in : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_cambio_out : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_led_alert : std_logic;
SIGNAL ww_led_disp : std_logic;
SIGNAL ww_ready : std_logic;
SIGNAL ww_show_cambio : std_logic;
SIGNAL \clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \reset~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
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
SIGNAL \show_cambio~output_o\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \precio_in[0]~input_o\ : std_logic;
SIGNAL \saldo_in[0]~input_o\ : std_logic;
SIGNAL \cambio_reg[0]~8_combout\ : std_logic;
SIGNAL \reset~input_o\ : std_logic;
SIGNAL \reset~inputclkctrl_outclk\ : std_logic;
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
SIGNAL \precio_in[2]~input_o\ : std_logic;
SIGNAL \saldo_in[2]~input_o\ : std_logic;
SIGNAL \saldo_in[1]~input_o\ : std_logic;
SIGNAL \precio_in[1]~input_o\ : std_logic;
SIGNAL \LessThan0~1_cout\ : std_logic;
SIGNAL \LessThan0~3_cout\ : std_logic;
SIGNAL \LessThan0~5_cout\ : std_logic;
SIGNAL \LessThan0~7_cout\ : std_logic;
SIGNAL \LessThan0~9_cout\ : std_logic;
SIGNAL \LessThan0~11_cout\ : std_logic;
SIGNAL \LessThan0~13_cout\ : std_logic;
SIGNAL \LessThan0~14_combout\ : std_logic;
SIGNAL \stock_in[0]~input_o\ : std_logic;
SIGNAL \stock_in[1]~input_o\ : std_logic;
SIGNAL \stock_in[3]~input_o\ : std_logic;
SIGNAL \stock_in[2]~input_o\ : std_logic;
SIGNAL \Equal1~0_combout\ : std_logic;
SIGNAL \buy_btn~input_o\ : std_logic;
SIGNAL \state.DISPENSE~q\ : std_logic;
SIGNAL \tick_1s~input_o\ : std_logic;
SIGNAL \timer_30s[0]~6_combout\ : std_logic;
SIGNAL \~GND~combout\ : std_logic;
SIGNAL \timer_30s[0]~7\ : std_logic;
SIGNAL \timer_30s[1]~10_combout\ : std_logic;
SIGNAL \timer_30s[1]~11\ : std_logic;
SIGNAL \timer_30s[2]~12_combout\ : std_logic;
SIGNAL \timer_30s[2]~13\ : std_logic;
SIGNAL \timer_30s[3]~14_combout\ : std_logic;
SIGNAL \timer_30s[3]~15\ : std_logic;
SIGNAL \timer_30s[4]~16_combout\ : std_logic;
SIGNAL \timer_30s[0]~5_combout\ : std_logic;
SIGNAL \timer_30s[0]~8_combout\ : std_logic;
SIGNAL \timer_30s[0]~9_combout\ : std_logic;
SIGNAL \state~14_combout\ : std_logic;
SIGNAL \Selector3~0_combout\ : std_logic;
SIGNAL \state.WAIT_30S~q\ : std_logic;
SIGNAL \Selector4~0_combout\ : std_logic;
SIGNAL \state.SHOW_CHANGE~q\ : std_logic;
SIGNAL \Selector0~0_combout\ : std_logic;
SIGNAL \Selector0~1_combout\ : std_logic;
SIGNAL \state.IDLE~q\ : std_logic;
SIGNAL \Selector1~0_combout\ : std_logic;
SIGNAL \state.CHECK_BAL~feeder_combout\ : std_logic;
SIGNAL \state.CHECK_BAL~q\ : std_logic;
SIGNAL \Selector2~0_combout\ : std_logic;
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
SIGNAL \process_0~0_combout\ : std_logic;
SIGNAL timer_30s : std_logic_vector(4 DOWNTO 0);
SIGNAL cambio_reg : std_logic_vector(7 DOWNTO 0);
SIGNAL \ALT_INV_reset~inputclkctrl_outclk\ : std_logic;
SIGNAL \ALT_INV_state.WAIT_30S~q\ : std_logic;

BEGIN

ww_clk <= clk;
ww_reset <= reset;
ww_tick_1s <= tick_1s;
ww_buy_btn <= buy_btn;
ww_saldo_in <= IEEE.STD_LOGIC_1164.STD_LOGIC_VECTOR(saldo_in);
ww_precio_in <= IEEE.STD_LOGIC_1164.STD_LOGIC_VECTOR(precio_in);
ww_stock_in <= IEEE.STD_LOGIC_1164.STD_LOGIC_VECTOR(stock_in);
cambio_out <= IEEE.NUMERIC_STD.UNSIGNED(ww_cambio_out);
led_alert <= ww_led_alert;
led_disp <= ww_led_disp;
ready <= ww_ready;
show_cambio <= ww_show_cambio;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk~input_o\);

\reset~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \reset~input_o\);
\ALT_INV_reset~inputclkctrl_outclk\ <= NOT \reset~inputclkctrl_outclk\;
\ALT_INV_state.WAIT_30S~q\ <= NOT \state.WAIT_30S~q\;

-- Location: IOOBUF_X0_Y5_N9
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

-- Location: IOOBUF_X0_Y2_N23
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

-- Location: IOOBUF_X1_Y0_N23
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

-- Location: IOOBUF_X0_Y4_N2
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

-- Location: IOOBUF_X0_Y5_N2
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

-- Location: IOOBUF_X0_Y5_N23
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

-- Location: IOOBUF_X0_Y8_N23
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

-- Location: IOOBUF_X0_Y4_N23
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

-- Location: IOOBUF_X0_Y8_N9
\led_alert~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Equal1~0_combout\,
	devoe => ww_devoe,
	o => \led_alert~output_o\);

-- Location: IOOBUF_X3_Y0_N30
\led_disp~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \state.WAIT_30S~q\,
	devoe => ww_devoe,
	o => \led_disp~output_o\);

-- Location: IOOBUF_X0_Y4_N9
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

-- Location: IOOBUF_X0_Y4_N16
\show_cambio~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \state.SHOW_CHANGE~q\,
	devoe => ww_devoe,
	o => \show_cambio~output_o\);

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

-- Location: IOIBUF_X0_Y2_N15
\precio_in[0]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_precio_in(0),
	o => \precio_in[0]~input_o\);

-- Location: IOIBUF_X0_Y6_N8
\saldo_in[0]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_saldo_in(0),
	o => \saldo_in[0]~input_o\);

-- Location: LCCOMB_X1_Y4_N12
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

-- Location: IOIBUF_X0_Y2_N8
\precio_in[7]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_precio_in(7),
	o => \precio_in[7]~input_o\);

-- Location: IOIBUF_X0_Y6_N1
\saldo_in[7]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_saldo_in(7),
	o => \saldo_in[7]~input_o\);

-- Location: IOIBUF_X0_Y2_N1
\precio_in[6]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_precio_in(6),
	o => \precio_in[6]~input_o\);

-- Location: IOIBUF_X1_Y0_N15
\saldo_in[6]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_saldo_in(6),
	o => \saldo_in[6]~input_o\);

-- Location: IOIBUF_X3_Y0_N1
\precio_in[5]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_precio_in(5),
	o => \precio_in[5]~input_o\);

-- Location: IOIBUF_X1_Y0_N1
\saldo_in[5]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_saldo_in(5),
	o => \saldo_in[5]~input_o\);

-- Location: IOIBUF_X3_Y0_N15
\saldo_in[4]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_saldo_in(4),
	o => \saldo_in[4]~input_o\);

-- Location: IOIBUF_X0_Y5_N15
\precio_in[4]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_precio_in(4),
	o => \precio_in[4]~input_o\);

-- Location: IOIBUF_X3_Y0_N8
\precio_in[3]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_precio_in(3),
	o => \precio_in[3]~input_o\);

-- Location: IOIBUF_X0_Y3_N8
\saldo_in[3]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_saldo_in(3),
	o => \saldo_in[3]~input_o\);

-- Location: IOIBUF_X1_Y0_N8
\precio_in[2]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_precio_in(2),
	o => \precio_in[2]~input_o\);

-- Location: IOIBUF_X0_Y6_N22
\saldo_in[2]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_saldo_in(2),
	o => \saldo_in[2]~input_o\);

-- Location: IOIBUF_X0_Y6_N15
\saldo_in[1]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_saldo_in(1),
	o => \saldo_in[1]~input_o\);

-- Location: IOIBUF_X0_Y3_N1
\precio_in[1]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_precio_in(1),
	o => \precio_in[1]~input_o\);

-- Location: LCCOMB_X1_Y3_N10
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

-- Location: LCCOMB_X1_Y3_N12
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

-- Location: LCCOMB_X1_Y3_N14
\LessThan0~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~5_cout\ = CARRY((\precio_in[2]~input_o\ & ((!\LessThan0~3_cout\) # (!\saldo_in[2]~input_o\))) # (!\precio_in[2]~input_o\ & (!\saldo_in[2]~input_o\ & !\LessThan0~3_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \precio_in[2]~input_o\,
	datab => \saldo_in[2]~input_o\,
	datad => VCC,
	cin => \LessThan0~3_cout\,
	cout => \LessThan0~5_cout\);

-- Location: LCCOMB_X1_Y3_N16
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

-- Location: LCCOMB_X1_Y3_N18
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

-- Location: LCCOMB_X1_Y3_N20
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

-- Location: LCCOMB_X1_Y3_N22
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

-- Location: LCCOMB_X1_Y3_N24
\LessThan0~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~14_combout\ = (\precio_in[7]~input_o\ & ((\LessThan0~13_cout\) # (!\saldo_in[7]~input_o\))) # (!\precio_in[7]~input_o\ & (\LessThan0~13_cout\ & !\saldo_in[7]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011111010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \precio_in[7]~input_o\,
	datad => \saldo_in[7]~input_o\,
	cin => \LessThan0~13_cout\,
	combout => \LessThan0~14_combout\);

-- Location: IOIBUF_X0_Y7_N8
\stock_in[0]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_stock_in(0),
	o => \stock_in[0]~input_o\);

-- Location: IOIBUF_X0_Y7_N15
\stock_in[1]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_stock_in(1),
	o => \stock_in[1]~input_o\);

-- Location: IOIBUF_X0_Y7_N1
\stock_in[3]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_stock_in(3),
	o => \stock_in[3]~input_o\);

-- Location: IOIBUF_X0_Y7_N22
\stock_in[2]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_stock_in(2),
	o => \stock_in[2]~input_o\);

-- Location: LCCOMB_X1_Y7_N12
\Equal1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Equal1~0_combout\ = (!\stock_in[0]~input_o\ & (!\stock_in[1]~input_o\ & (!\stock_in[3]~input_o\ & !\stock_in[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \stock_in[0]~input_o\,
	datab => \stock_in[1]~input_o\,
	datac => \stock_in[3]~input_o\,
	datad => \stock_in[2]~input_o\,
	combout => \Equal1~0_combout\);

-- Location: IOIBUF_X1_Y0_N29
\buy_btn~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_buy_btn,
	o => \buy_btn~input_o\);

-- Location: FF_X1_Y4_N3
\state.DISPENSE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Selector2~0_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \state.DISPENSE~q\);

-- Location: IOIBUF_X3_Y0_N22
\tick_1s~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_tick_1s,
	o => \tick_1s~input_o\);

-- Location: LCCOMB_X2_Y4_N18
\timer_30s[0]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \timer_30s[0]~6_combout\ = timer_30s(0) $ (VCC)
-- \timer_30s[0]~7\ = CARRY(timer_30s(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => timer_30s(0),
	datad => VCC,
	combout => \timer_30s[0]~6_combout\,
	cout => \timer_30s[0]~7\);

-- Location: LCCOMB_X2_Y4_N14
\~GND\ : cycloneiii_lcell_comb
-- Equation(s):
-- \~GND~combout\ = GND

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	combout => \~GND~combout\);

-- Location: LCCOMB_X2_Y4_N20
\timer_30s[1]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \timer_30s[1]~10_combout\ = (timer_30s(1) & (\timer_30s[0]~7\ & VCC)) # (!timer_30s(1) & (!\timer_30s[0]~7\))
-- \timer_30s[1]~11\ = CARRY((!timer_30s(1) & !\timer_30s[0]~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => timer_30s(1),
	datad => VCC,
	cin => \timer_30s[0]~7\,
	combout => \timer_30s[1]~10_combout\,
	cout => \timer_30s[1]~11\);

-- Location: FF_X2_Y4_N21
\timer_30s[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \timer_30s[1]~10_combout\,
	asdata => VCC,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => \ALT_INV_state.WAIT_30S~q\,
	ena => \timer_30s[0]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_30s(1));

-- Location: LCCOMB_X2_Y4_N22
\timer_30s[2]~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \timer_30s[2]~12_combout\ = (timer_30s(2) & ((GND) # (!\timer_30s[1]~11\))) # (!timer_30s(2) & (\timer_30s[1]~11\ $ (GND)))
-- \timer_30s[2]~13\ = CARRY((timer_30s(2)) # (!\timer_30s[1]~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => timer_30s(2),
	datad => VCC,
	cin => \timer_30s[1]~11\,
	combout => \timer_30s[2]~12_combout\,
	cout => \timer_30s[2]~13\);

-- Location: FF_X2_Y4_N23
\timer_30s[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \timer_30s[2]~12_combout\,
	asdata => VCC,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => \ALT_INV_state.WAIT_30S~q\,
	ena => \timer_30s[0]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_30s(2));

-- Location: LCCOMB_X2_Y4_N24
\timer_30s[3]~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \timer_30s[3]~14_combout\ = (timer_30s(3) & (\timer_30s[2]~13\ & VCC)) # (!timer_30s(3) & (!\timer_30s[2]~13\))
-- \timer_30s[3]~15\ = CARRY((!timer_30s(3) & !\timer_30s[2]~13\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => timer_30s(3),
	datad => VCC,
	cin => \timer_30s[2]~13\,
	combout => \timer_30s[3]~14_combout\,
	cout => \timer_30s[3]~15\);

-- Location: FF_X2_Y4_N25
\timer_30s[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \timer_30s[3]~14_combout\,
	asdata => VCC,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => \ALT_INV_state.WAIT_30S~q\,
	ena => \timer_30s[0]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_30s(3));

-- Location: LCCOMB_X2_Y4_N26
\timer_30s[4]~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \timer_30s[4]~16_combout\ = \timer_30s[3]~15\ $ (timer_30s(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => timer_30s(4),
	cin => \timer_30s[3]~15\,
	combout => \timer_30s[4]~16_combout\);

-- Location: FF_X2_Y4_N27
\timer_30s[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \timer_30s[4]~16_combout\,
	asdata => VCC,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => \ALT_INV_state.WAIT_30S~q\,
	ena => \timer_30s[0]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_30s(4));

-- Location: LCCOMB_X2_Y4_N0
\timer_30s[0]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \timer_30s[0]~5_combout\ = (!timer_30s(2) & (!timer_30s(1) & (!timer_30s(4) & !timer_30s(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => timer_30s(2),
	datab => timer_30s(1),
	datac => timer_30s(4),
	datad => timer_30s(3),
	combout => \timer_30s[0]~5_combout\);

-- Location: LCCOMB_X2_Y4_N2
\timer_30s[0]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \timer_30s[0]~8_combout\ = (((!timer_30s(0) & \timer_30s[0]~5_combout\)) # (!\state.WAIT_30S~q\)) # (!\tick_1s~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111101011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tick_1s~input_o\,
	datab => timer_30s(0),
	datac => \state.WAIT_30S~q\,
	datad => \timer_30s[0]~5_combout\,
	combout => \timer_30s[0]~8_combout\);

-- Location: LCCOMB_X2_Y4_N4
\timer_30s[0]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \timer_30s[0]~9_combout\ = ((!\LessThan0~14_combout\ & (!\Equal1~0_combout\ & \state.CHECK_BAL~q\))) # (!\timer_30s[0]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan0~14_combout\,
	datab => \Equal1~0_combout\,
	datac => \state.CHECK_BAL~q\,
	datad => \timer_30s[0]~8_combout\,
	combout => \timer_30s[0]~9_combout\);

-- Location: FF_X2_Y4_N19
\timer_30s[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \timer_30s[0]~6_combout\,
	asdata => \~GND~combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => \ALT_INV_state.WAIT_30S~q\,
	ena => \timer_30s[0]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => timer_30s(0));

-- Location: LCCOMB_X2_Y4_N30
\state~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \state~14_combout\ = (!timer_30s(0)) # (!\tick_1s~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \tick_1s~input_o\,
	datad => timer_30s(0),
	combout => \state~14_combout\);

-- Location: LCCOMB_X2_Y4_N8
\Selector3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector3~0_combout\ = (\state.DISPENSE~q\) # ((\state.WAIT_30S~q\ & ((\state~14_combout\) # (!\timer_30s[0]~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \state.DISPENSE~q\,
	datab => \state~14_combout\,
	datac => \state.WAIT_30S~q\,
	datad => \timer_30s[0]~5_combout\,
	combout => \Selector3~0_combout\);

-- Location: FF_X2_Y4_N9
\state.WAIT_30S\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Selector3~0_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \state.WAIT_30S~q\);

-- Location: LCCOMB_X2_Y4_N6
\Selector4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector4~0_combout\ = (\state.WAIT_30S~q\ & (timer_30s(0) & (\tick_1s~input_o\ & \timer_30s[0]~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \state.WAIT_30S~q\,
	datab => timer_30s(0),
	datac => \tick_1s~input_o\,
	datad => \timer_30s[0]~5_combout\,
	combout => \Selector4~0_combout\);

-- Location: FF_X2_Y4_N7
\state.SHOW_CHANGE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Selector4~0_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \state.SHOW_CHANGE~q\);

-- Location: LCCOMB_X1_Y4_N28
\Selector0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector0~0_combout\ = (\state.SHOW_CHANGE~q\) # ((!\state.IDLE~q\ & !\buy_btn~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \state.IDLE~q\,
	datac => \buy_btn~input_o\,
	datad => \state.SHOW_CHANGE~q\,
	combout => \Selector0~0_combout\);

-- Location: LCCOMB_X1_Y4_N0
\Selector0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector0~1_combout\ = (!\Selector0~0_combout\ & (((!\LessThan0~14_combout\ & !\Equal1~0_combout\)) # (!\state.CHECK_BAL~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan0~14_combout\,
	datab => \state.CHECK_BAL~q\,
	datac => \Equal1~0_combout\,
	datad => \Selector0~0_combout\,
	combout => \Selector0~1_combout\);

-- Location: FF_X1_Y4_N1
\state.IDLE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Selector0~1_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \state.IDLE~q\);

-- Location: LCCOMB_X1_Y4_N10
\Selector1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector1~0_combout\ = (\buy_btn~input_o\ & !\state.IDLE~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \buy_btn~input_o\,
	datad => \state.IDLE~q\,
	combout => \Selector1~0_combout\);

-- Location: LCCOMB_X2_Y4_N28
\state.CHECK_BAL~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \state.CHECK_BAL~feeder_combout\ = \Selector1~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Selector1~0_combout\,
	combout => \state.CHECK_BAL~feeder_combout\);

-- Location: FF_X2_Y4_N29
\state.CHECK_BAL\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \state.CHECK_BAL~feeder_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \state.CHECK_BAL~q\);

-- Location: LCCOMB_X1_Y4_N2
\Selector2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector2~0_combout\ = (!\LessThan0~14_combout\ & (!\Equal1~0_combout\ & \state.CHECK_BAL~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \LessThan0~14_combout\,
	datac => \Equal1~0_combout\,
	datad => \state.CHECK_BAL~q\,
	combout => \Selector2~0_combout\);

-- Location: FF_X1_Y4_N13
\cambio_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cambio_reg[0]~8_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \Selector2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cambio_reg(0));

-- Location: LCCOMB_X1_Y4_N14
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

-- Location: FF_X1_Y4_N15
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
	ena => \Selector2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cambio_reg(1));

-- Location: LCCOMB_X1_Y4_N16
\cambio_reg[2]~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cambio_reg[2]~12_combout\ = ((\precio_in[2]~input_o\ $ (\saldo_in[2]~input_o\ $ (\cambio_reg[1]~11\)))) # (GND)
-- \cambio_reg[2]~13\ = CARRY((\precio_in[2]~input_o\ & (\saldo_in[2]~input_o\ & !\cambio_reg[1]~11\)) # (!\precio_in[2]~input_o\ & ((\saldo_in[2]~input_o\) # (!\cambio_reg[1]~11\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \precio_in[2]~input_o\,
	datab => \saldo_in[2]~input_o\,
	datad => VCC,
	cin => \cambio_reg[1]~11\,
	combout => \cambio_reg[2]~12_combout\,
	cout => \cambio_reg[2]~13\);

-- Location: FF_X1_Y4_N17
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
	ena => \Selector2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cambio_reg(2));

-- Location: LCCOMB_X1_Y4_N18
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

-- Location: FF_X1_Y4_N19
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
	ena => \Selector2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cambio_reg(3));

-- Location: LCCOMB_X1_Y4_N20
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

-- Location: FF_X1_Y4_N21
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
	ena => \Selector2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cambio_reg(4));

-- Location: LCCOMB_X1_Y4_N22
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

-- Location: FF_X1_Y4_N23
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
	ena => \Selector2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cambio_reg(5));

-- Location: LCCOMB_X1_Y4_N24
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

-- Location: FF_X1_Y4_N25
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
	ena => \Selector2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cambio_reg(6));

-- Location: LCCOMB_X1_Y4_N26
\cambio_reg[7]~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cambio_reg[7]~22_combout\ = \saldo_in[7]~input_o\ $ (\precio_in[7]~input_o\ $ (!\cambio_reg[6]~21\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101101001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \saldo_in[7]~input_o\,
	datab => \precio_in[7]~input_o\,
	cin => \cambio_reg[6]~21\,
	combout => \cambio_reg[7]~22_combout\);

-- Location: FF_X1_Y4_N27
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
	ena => \Selector2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cambio_reg(7));

-- Location: LCCOMB_X1_Y4_N8
\process_0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \process_0~0_combout\ = (!\LessThan0~14_combout\ & !\Equal1~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \LessThan0~14_combout\,
	datac => \Equal1~0_combout\,
	combout => \process_0~0_combout\);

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

ww_show_cambio <= \show_cambio~output_o\;
END structure;


