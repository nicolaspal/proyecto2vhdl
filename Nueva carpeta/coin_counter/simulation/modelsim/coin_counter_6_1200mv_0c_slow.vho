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

-- DATE "09/30/2025 15:19:01"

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

ENTITY 	coin_counter IS
    PORT (
	clk : IN std_logic;
	reset : IN std_logic;
	coin5 : IN std_logic;
	coin10 : IN std_logic;
	saldo_out : OUT IEEE.NUMERIC_STD.unsigned(7 DOWNTO 0)
	);
END coin_counter;

-- Design Ports Information
-- saldo_out[0]	=>  Location: PIN_V3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- saldo_out[1]	=>  Location: PIN_P7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- saldo_out[2]	=>  Location: PIN_P6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- saldo_out[3]	=>  Location: PIN_R5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- saldo_out[4]	=>  Location: PIN_T4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- saldo_out[5]	=>  Location: PIN_R6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- saldo_out[6]	=>  Location: PIN_V4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- saldo_out[7]	=>  Location: PIN_T5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- coin5	=>  Location: PIN_AA1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_G2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset	=>  Location: PIN_G1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- coin10	=>  Location: PIN_AA2,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF coin_counter IS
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
SIGNAL ww_coin5 : std_logic;
SIGNAL ww_coin10 : std_logic;
SIGNAL ww_saldo_out : std_logic_vector(7 DOWNTO 0);
SIGNAL \clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \reset~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \saldo_out[0]~output_o\ : std_logic;
SIGNAL \saldo_out[1]~output_o\ : std_logic;
SIGNAL \saldo_out[2]~output_o\ : std_logic;
SIGNAL \saldo_out[3]~output_o\ : std_logic;
SIGNAL \saldo_out[4]~output_o\ : std_logic;
SIGNAL \saldo_out[5]~output_o\ : std_logic;
SIGNAL \saldo_out[6]~output_o\ : std_logic;
SIGNAL \saldo_out[7]~output_o\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \coin5~input_o\ : std_logic;
SIGNAL \Add0~0_combout\ : std_logic;
SIGNAL \saldo_reg[1]~9_cout\ : std_logic;
SIGNAL \saldo_reg[1]~10_combout\ : std_logic;
SIGNAL \reset~input_o\ : std_logic;
SIGNAL \reset~inputclkctrl_outclk\ : std_logic;
SIGNAL \coin10~input_o\ : std_logic;
SIGNAL \saldo_reg[6]~24\ : std_logic;
SIGNAL \saldo_reg[7]~25_combout\ : std_logic;
SIGNAL \saldo_reg[1]~12_combout\ : std_logic;
SIGNAL \saldo_reg[1]~13_combout\ : std_logic;
SIGNAL \saldo_reg[1]~14_combout\ : std_logic;
SIGNAL \saldo_reg[1]~11\ : std_logic;
SIGNAL \saldo_reg[2]~15_combout\ : std_logic;
SIGNAL \saldo_reg[2]~16\ : std_logic;
SIGNAL \saldo_reg[3]~17_combout\ : std_logic;
SIGNAL \saldo_reg[3]~18\ : std_logic;
SIGNAL \saldo_reg[4]~19_combout\ : std_logic;
SIGNAL \saldo_reg[4]~20\ : std_logic;
SIGNAL \saldo_reg[5]~21_combout\ : std_logic;
SIGNAL \saldo_reg[5]~22\ : std_logic;
SIGNAL \saldo_reg[6]~23_combout\ : std_logic;
SIGNAL \process_0~0_combout\ : std_logic;
SIGNAL \process_0~1_combout\ : std_logic;
SIGNAL \process_0~2_combout\ : std_logic;
SIGNAL \saldo_reg[0]~7_combout\ : std_logic;
SIGNAL saldo_reg : std_logic_vector(7 DOWNTO 0);
SIGNAL \ALT_INV_reset~inputclkctrl_outclk\ : std_logic;

BEGIN

ww_clk <= clk;
ww_reset <= reset;
ww_coin5 <= coin5;
ww_coin10 <= coin10;
saldo_out <= IEEE.NUMERIC_STD.UNSIGNED(ww_saldo_out);
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk~input_o\);

\reset~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \reset~input_o\);
\ALT_INV_reset~inputclkctrl_outclk\ <= NOT \reset~inputclkctrl_outclk\;

-- Location: IOOBUF_X0_Y4_N2
\saldo_out[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => saldo_reg(0),
	devoe => ww_devoe,
	o => \saldo_out[0]~output_o\);

-- Location: IOOBUF_X0_Y5_N2
\saldo_out[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => saldo_reg(1),
	devoe => ww_devoe,
	o => \saldo_out[1]~output_o\);

-- Location: IOOBUF_X0_Y4_N9
\saldo_out[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => saldo_reg(2),
	devoe => ww_devoe,
	o => \saldo_out[2]~output_o\);

-- Location: IOOBUF_X0_Y4_N16
\saldo_out[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => saldo_reg(3),
	devoe => ww_devoe,
	o => \saldo_out[3]~output_o\);

-- Location: IOOBUF_X0_Y4_N23
\saldo_out[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => saldo_reg(4),
	devoe => ww_devoe,
	o => \saldo_out[4]~output_o\);

-- Location: IOOBUF_X0_Y3_N9
\saldo_out[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => saldo_reg(5),
	devoe => ww_devoe,
	o => \saldo_out[5]~output_o\);

-- Location: IOOBUF_X0_Y5_N23
\saldo_out[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => saldo_reg(6),
	devoe => ww_devoe,
	o => \saldo_out[6]~output_o\);

-- Location: IOOBUF_X0_Y3_N2
\saldo_out[7]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => saldo_reg(7),
	devoe => ww_devoe,
	o => \saldo_out[7]~output_o\);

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

-- Location: IOIBUF_X0_Y5_N15
\coin5~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_coin5,
	o => \coin5~input_o\);

-- Location: LCCOMB_X1_Y4_N8
\Add0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~0_combout\ = (saldo_reg(0) & \process_0~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => saldo_reg(0),
	datad => \process_0~2_combout\,
	combout => \Add0~0_combout\);

-- Location: LCCOMB_X1_Y4_N12
\saldo_reg[1]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_reg[1]~9_cout\ = CARRY((\process_0~2_combout\ & \Add0~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \process_0~2_combout\,
	datab => \Add0~0_combout\,
	datad => VCC,
	cout => \saldo_reg[1]~9_cout\);

-- Location: LCCOMB_X1_Y4_N14
\saldo_reg[1]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_reg[1]~10_combout\ = (saldo_reg(1) & ((\process_0~2_combout\ & (!\saldo_reg[1]~9_cout\)) # (!\process_0~2_combout\ & (\saldo_reg[1]~9_cout\ & VCC)))) # (!saldo_reg(1) & ((\process_0~2_combout\ & ((\saldo_reg[1]~9_cout\) # (GND))) # 
-- (!\process_0~2_combout\ & (!\saldo_reg[1]~9_cout\))))
-- \saldo_reg[1]~11\ = CARRY((saldo_reg(1) & (\process_0~2_combout\ & !\saldo_reg[1]~9_cout\)) # (!saldo_reg(1) & ((\process_0~2_combout\) # (!\saldo_reg[1]~9_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => saldo_reg(1),
	datab => \process_0~2_combout\,
	datad => VCC,
	cin => \saldo_reg[1]~9_cout\,
	combout => \saldo_reg[1]~10_combout\,
	cout => \saldo_reg[1]~11\);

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

-- Location: IOIBUF_X0_Y5_N8
\coin10~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_coin10,
	o => \coin10~input_o\);

-- Location: LCCOMB_X1_Y4_N24
\saldo_reg[6]~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_reg[6]~23_combout\ = (saldo_reg(6) & (\saldo_reg[5]~22\ $ (GND))) # (!saldo_reg(6) & (!\saldo_reg[5]~22\ & VCC))
-- \saldo_reg[6]~24\ = CARRY((saldo_reg(6) & !\saldo_reg[5]~22\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => saldo_reg(6),
	datad => VCC,
	cin => \saldo_reg[5]~22\,
	combout => \saldo_reg[6]~23_combout\,
	cout => \saldo_reg[6]~24\);

-- Location: LCCOMB_X1_Y4_N26
\saldo_reg[7]~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_reg[7]~25_combout\ = saldo_reg(7) $ (\saldo_reg[6]~24\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => saldo_reg(7),
	cin => \saldo_reg[6]~24\,
	combout => \saldo_reg[7]~25_combout\);

-- Location: FF_X1_Y4_N27
\saldo_reg[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \saldo_reg[7]~25_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \saldo_reg[1]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => saldo_reg(7));

-- Location: LCCOMB_X1_Y4_N2
\saldo_reg[1]~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_reg[1]~12_combout\ = (saldo_reg(3)) # ((saldo_reg(1) & saldo_reg(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => saldo_reg(1),
	datac => saldo_reg(2),
	datad => saldo_reg(3),
	combout => \saldo_reg[1]~12_combout\);

-- Location: LCCOMB_X1_Y4_N0
\saldo_reg[1]~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_reg[1]~13_combout\ = (saldo_reg(6) & ((saldo_reg(5)) # ((\saldo_reg[1]~12_combout\ & saldo_reg(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => saldo_reg(5),
	datab => saldo_reg(6),
	datac => \saldo_reg[1]~12_combout\,
	datad => saldo_reg(4),
	combout => \saldo_reg[1]~13_combout\);

-- Location: LCCOMB_X1_Y4_N30
\saldo_reg[1]~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_reg[1]~14_combout\ = (\process_0~2_combout\) # ((\coin10~input_o\ & (!saldo_reg(7) & !\saldo_reg[1]~13_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \coin10~input_o\,
	datab => \process_0~2_combout\,
	datac => saldo_reg(7),
	datad => \saldo_reg[1]~13_combout\,
	combout => \saldo_reg[1]~14_combout\);

-- Location: FF_X1_Y4_N15
\saldo_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \saldo_reg[1]~10_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \saldo_reg[1]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => saldo_reg(1));

-- Location: LCCOMB_X1_Y4_N16
\saldo_reg[2]~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_reg[2]~15_combout\ = ((saldo_reg(2) $ (\process_0~2_combout\ $ (!\saldo_reg[1]~11\)))) # (GND)
-- \saldo_reg[2]~16\ = CARRY((saldo_reg(2) & ((\process_0~2_combout\) # (!\saldo_reg[1]~11\))) # (!saldo_reg(2) & (\process_0~2_combout\ & !\saldo_reg[1]~11\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => saldo_reg(2),
	datab => \process_0~2_combout\,
	datad => VCC,
	cin => \saldo_reg[1]~11\,
	combout => \saldo_reg[2]~15_combout\,
	cout => \saldo_reg[2]~16\);

-- Location: FF_X1_Y4_N17
\saldo_reg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \saldo_reg[2]~15_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \saldo_reg[1]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => saldo_reg(2));

-- Location: LCCOMB_X1_Y4_N18
\saldo_reg[3]~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_reg[3]~17_combout\ = (saldo_reg(3) & ((\process_0~2_combout\ & (!\saldo_reg[2]~16\)) # (!\process_0~2_combout\ & (\saldo_reg[2]~16\ & VCC)))) # (!saldo_reg(3) & ((\process_0~2_combout\ & ((\saldo_reg[2]~16\) # (GND))) # (!\process_0~2_combout\ & 
-- (!\saldo_reg[2]~16\))))
-- \saldo_reg[3]~18\ = CARRY((saldo_reg(3) & (\process_0~2_combout\ & !\saldo_reg[2]~16\)) # (!saldo_reg(3) & ((\process_0~2_combout\) # (!\saldo_reg[2]~16\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => saldo_reg(3),
	datab => \process_0~2_combout\,
	datad => VCC,
	cin => \saldo_reg[2]~16\,
	combout => \saldo_reg[3]~17_combout\,
	cout => \saldo_reg[3]~18\);

-- Location: FF_X1_Y4_N19
\saldo_reg[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \saldo_reg[3]~17_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \saldo_reg[1]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => saldo_reg(3));

-- Location: LCCOMB_X1_Y4_N20
\saldo_reg[4]~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_reg[4]~19_combout\ = (saldo_reg(4) & (\saldo_reg[3]~18\ $ (GND))) # (!saldo_reg(4) & (!\saldo_reg[3]~18\ & VCC))
-- \saldo_reg[4]~20\ = CARRY((saldo_reg(4) & !\saldo_reg[3]~18\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => saldo_reg(4),
	datad => VCC,
	cin => \saldo_reg[3]~18\,
	combout => \saldo_reg[4]~19_combout\,
	cout => \saldo_reg[4]~20\);

-- Location: FF_X1_Y4_N21
\saldo_reg[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \saldo_reg[4]~19_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \saldo_reg[1]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => saldo_reg(4));

-- Location: LCCOMB_X1_Y4_N22
\saldo_reg[5]~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_reg[5]~21_combout\ = (saldo_reg(5) & (!\saldo_reg[4]~20\)) # (!saldo_reg(5) & ((\saldo_reg[4]~20\) # (GND)))
-- \saldo_reg[5]~22\ = CARRY((!\saldo_reg[4]~20\) # (!saldo_reg(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => saldo_reg(5),
	datad => VCC,
	cin => \saldo_reg[4]~20\,
	combout => \saldo_reg[5]~21_combout\,
	cout => \saldo_reg[5]~22\);

-- Location: FF_X1_Y4_N23
\saldo_reg[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \saldo_reg[5]~21_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \saldo_reg[1]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => saldo_reg(5));

-- Location: FF_X1_Y4_N25
\saldo_reg[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \saldo_reg[6]~23_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	ena => \saldo_reg[1]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => saldo_reg(6));

-- Location: LCCOMB_X1_Y4_N6
\process_0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \process_0~0_combout\ = (saldo_reg(2)) # ((saldo_reg(0) & saldo_reg(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => saldo_reg(0),
	datac => saldo_reg(1),
	datad => saldo_reg(2),
	combout => \process_0~0_combout\);

-- Location: LCCOMB_X1_Y4_N28
\process_0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \process_0~1_combout\ = (saldo_reg(5)) # ((saldo_reg(4) & (saldo_reg(3) & \process_0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => saldo_reg(5),
	datab => saldo_reg(4),
	datac => saldo_reg(3),
	datad => \process_0~0_combout\,
	combout => \process_0~1_combout\);

-- Location: LCCOMB_X1_Y4_N10
\process_0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \process_0~2_combout\ = (\coin5~input_o\ & (!saldo_reg(7) & ((!\process_0~1_combout\) # (!saldo_reg(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \coin5~input_o\,
	datab => saldo_reg(6),
	datac => saldo_reg(7),
	datad => \process_0~1_combout\,
	combout => \process_0~2_combout\);

-- Location: LCCOMB_X1_Y4_N4
\saldo_reg[0]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \saldo_reg[0]~7_combout\ = \process_0~2_combout\ $ (saldo_reg(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \process_0~2_combout\,
	datac => saldo_reg(0),
	combout => \saldo_reg[0]~7_combout\);

-- Location: FF_X1_Y4_N5
\saldo_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \saldo_reg[0]~7_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => saldo_reg(0));

ww_saldo_out(0) <= \saldo_out[0]~output_o\;

ww_saldo_out(1) <= \saldo_out[1]~output_o\;

ww_saldo_out(2) <= \saldo_out[2]~output_o\;

ww_saldo_out(3) <= \saldo_out[3]~output_o\;

ww_saldo_out(4) <= \saldo_out[4]~output_o\;

ww_saldo_out(5) <= \saldo_out[5]~output_o\;

ww_saldo_out(6) <= \saldo_out[6]~output_o\;

ww_saldo_out(7) <= \saldo_out[7]~output_o\;
END structure;


