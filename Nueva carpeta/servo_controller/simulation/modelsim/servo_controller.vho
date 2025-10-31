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

-- DATE "10/29/2025 19:13:27"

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

ENTITY 	servo_controller IS
    PORT (
	clk : IN std_logic;
	reset : IN std_logic;
	enable : IN std_logic;
	servo_pwm : OUT std_logic
	);
END servo_controller;

-- Design Ports Information
-- servo_pwm	=>  Location: PIN_J22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_G2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset	=>  Location: PIN_G1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- enable	=>  Location: PIN_J15,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF servo_controller IS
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
SIGNAL ww_enable : std_logic;
SIGNAL ww_servo_pwm : std_logic;
SIGNAL \clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \reset~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \servo_pwm~output_o\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \counter[0]~20_combout\ : std_logic;
SIGNAL \reset~input_o\ : std_logic;
SIGNAL \reset~inputclkctrl_outclk\ : std_logic;
SIGNAL \counter[16]~53\ : std_logic;
SIGNAL \counter[17]~54_combout\ : std_logic;
SIGNAL \counter[17]~55\ : std_logic;
SIGNAL \counter[18]~56_combout\ : std_logic;
SIGNAL \counter[18]~57\ : std_logic;
SIGNAL \counter[19]~58_combout\ : std_logic;
SIGNAL \LessThan1~0_combout\ : std_logic;
SIGNAL \LessThan2~13_combout\ : std_logic;
SIGNAL \LessThan1~1_combout\ : std_logic;
SIGNAL \LessThan1~2_combout\ : std_logic;
SIGNAL \LessThan1~3_combout\ : std_logic;
SIGNAL \counter[0]~21\ : std_logic;
SIGNAL \counter[1]~22_combout\ : std_logic;
SIGNAL \counter[1]~23\ : std_logic;
SIGNAL \counter[2]~24_combout\ : std_logic;
SIGNAL \counter[2]~25\ : std_logic;
SIGNAL \counter[3]~26_combout\ : std_logic;
SIGNAL \counter[3]~27\ : std_logic;
SIGNAL \counter[4]~28_combout\ : std_logic;
SIGNAL \counter[4]~29\ : std_logic;
SIGNAL \counter[5]~30_combout\ : std_logic;
SIGNAL \counter[5]~31\ : std_logic;
SIGNAL \counter[6]~32_combout\ : std_logic;
SIGNAL \counter[6]~33\ : std_logic;
SIGNAL \counter[7]~34_combout\ : std_logic;
SIGNAL \counter[7]~35\ : std_logic;
SIGNAL \counter[8]~36_combout\ : std_logic;
SIGNAL \counter[8]~37\ : std_logic;
SIGNAL \counter[9]~38_combout\ : std_logic;
SIGNAL \counter[9]~39\ : std_logic;
SIGNAL \counter[10]~40_combout\ : std_logic;
SIGNAL \counter[10]~41\ : std_logic;
SIGNAL \counter[11]~42_combout\ : std_logic;
SIGNAL \counter[11]~43\ : std_logic;
SIGNAL \counter[12]~44_combout\ : std_logic;
SIGNAL \counter[12]~45\ : std_logic;
SIGNAL \counter[13]~46_combout\ : std_logic;
SIGNAL \counter[13]~47\ : std_logic;
SIGNAL \counter[14]~48_combout\ : std_logic;
SIGNAL \counter[14]~49\ : std_logic;
SIGNAL \counter[15]~50_combout\ : std_logic;
SIGNAL \counter[15]~51\ : std_logic;
SIGNAL \counter[16]~52_combout\ : std_logic;
SIGNAL \LessThan2~0_combout\ : std_logic;
SIGNAL \enable~input_o\ : std_logic;
SIGNAL \is_active~1_combout\ : std_logic;
SIGNAL \Add0~0_combout\ : std_logic;
SIGNAL \Add0~3\ : std_logic;
SIGNAL \Add0~4_combout\ : std_logic;
SIGNAL \active_timer[2]~27_combout\ : std_logic;
SIGNAL \Add0~5\ : std_logic;
SIGNAL \Add0~6_combout\ : std_logic;
SIGNAL \active_timer[3]~26_combout\ : std_logic;
SIGNAL \Add0~7\ : std_logic;
SIGNAL \Add0~8_combout\ : std_logic;
SIGNAL \active_timer[4]~25_combout\ : std_logic;
SIGNAL \Add0~9\ : std_logic;
SIGNAL \Add0~10_combout\ : std_logic;
SIGNAL \active_timer[5]~24_combout\ : std_logic;
SIGNAL \Add0~11\ : std_logic;
SIGNAL \Add0~12_combout\ : std_logic;
SIGNAL \active_timer[6]~23_combout\ : std_logic;
SIGNAL \Add0~13\ : std_logic;
SIGNAL \Add0~14_combout\ : std_logic;
SIGNAL \active_timer[7]~22_combout\ : std_logic;
SIGNAL \Add0~15\ : std_logic;
SIGNAL \Add0~16_combout\ : std_logic;
SIGNAL \active_timer[8]~21_combout\ : std_logic;
SIGNAL \Add0~17\ : std_logic;
SIGNAL \Add0~18_combout\ : std_logic;
SIGNAL \active_timer[9]~20_combout\ : std_logic;
SIGNAL \Add0~19\ : std_logic;
SIGNAL \Add0~20_combout\ : std_logic;
SIGNAL \active_timer[10]~19_combout\ : std_logic;
SIGNAL \Add0~21\ : std_logic;
SIGNAL \Add0~22_combout\ : std_logic;
SIGNAL \active_timer[11]~18_combout\ : std_logic;
SIGNAL \Add0~23\ : std_logic;
SIGNAL \Add0~24_combout\ : std_logic;
SIGNAL \active_timer[12]~17_combout\ : std_logic;
SIGNAL \Add0~25\ : std_logic;
SIGNAL \Add0~26_combout\ : std_logic;
SIGNAL \active_timer[13]~16_combout\ : std_logic;
SIGNAL \Add0~27\ : std_logic;
SIGNAL \Add0~28_combout\ : std_logic;
SIGNAL \active_timer[14]~15_combout\ : std_logic;
SIGNAL \Add0~29\ : std_logic;
SIGNAL \Add0~30_combout\ : std_logic;
SIGNAL \active_timer[15]~14_combout\ : std_logic;
SIGNAL \Add0~31\ : std_logic;
SIGNAL \Add0~32_combout\ : std_logic;
SIGNAL \active_timer[16]~13_combout\ : std_logic;
SIGNAL \Add0~33\ : std_logic;
SIGNAL \Add0~34_combout\ : std_logic;
SIGNAL \active_timer[17]~12_combout\ : std_logic;
SIGNAL \Add0~35\ : std_logic;
SIGNAL \Add0~36_combout\ : std_logic;
SIGNAL \active_timer[18]~11_combout\ : std_logic;
SIGNAL \Add0~37\ : std_logic;
SIGNAL \Add0~38_combout\ : std_logic;
SIGNAL \active_timer[19]~10_combout\ : std_logic;
SIGNAL \Add0~39\ : std_logic;
SIGNAL \Add0~40_combout\ : std_logic;
SIGNAL \active_timer[20]~9_combout\ : std_logic;
SIGNAL \Add0~41\ : std_logic;
SIGNAL \Add0~42_combout\ : std_logic;
SIGNAL \active_timer[21]~8_combout\ : std_logic;
SIGNAL \Add0~43\ : std_logic;
SIGNAL \Add0~44_combout\ : std_logic;
SIGNAL \active_timer[22]~7_combout\ : std_logic;
SIGNAL \LessThan0~1_combout\ : std_logic;
SIGNAL \Add0~45\ : std_logic;
SIGNAL \Add0~46_combout\ : std_logic;
SIGNAL \active_timer[23]~6_combout\ : std_logic;
SIGNAL \active_timer[25]~0_combout\ : std_logic;
SIGNAL \Add0~47\ : std_logic;
SIGNAL \Add0~48_combout\ : std_logic;
SIGNAL \active_timer[24]~5_combout\ : std_logic;
SIGNAL \Add0~49\ : std_logic;
SIGNAL \Add0~50_combout\ : std_logic;
SIGNAL \active_timer[25]~4_combout\ : std_logic;
SIGNAL \active_timer[26]~1_combout\ : std_logic;
SIGNAL \Add0~51\ : std_logic;
SIGNAL \Add0~52_combout\ : std_logic;
SIGNAL \active_timer[26]~2_combout\ : std_logic;
SIGNAL \LessThan0~0_combout\ : std_logic;
SIGNAL \LessThan0~3_combout\ : std_logic;
SIGNAL \LessThan0~2_combout\ : std_logic;
SIGNAL \LessThan0~4_combout\ : std_logic;
SIGNAL \LessThan0~5_combout\ : std_logic;
SIGNAL \active_timer[25]~3_combout\ : std_logic;
SIGNAL \active_timer[0]~29_combout\ : std_logic;
SIGNAL \Add0~1\ : std_logic;
SIGNAL \Add0~2_combout\ : std_logic;
SIGNAL \active_timer[1]~28_combout\ : std_logic;
SIGNAL \LessThan0~6_combout\ : std_logic;
SIGNAL \LessThan0~7_combout\ : std_logic;
SIGNAL \LessThan0~8_combout\ : std_logic;
SIGNAL \is_active~0_combout\ : std_logic;
SIGNAL \is_active~q\ : std_logic;
SIGNAL \pulse_width[13]~2_combout\ : std_logic;
SIGNAL \LessThan2~9_combout\ : std_logic;
SIGNAL \LessThan2~10_combout\ : std_logic;
SIGNAL \LessThan2~11_combout\ : std_logic;
SIGNAL \LessThan2~1_combout\ : std_logic;
SIGNAL \LessThan2~2_combout\ : std_logic;
SIGNAL \LessThan2~6_combout\ : std_logic;
SIGNAL \LessThan2~7_combout\ : std_logic;
SIGNAL \LessThan2~3_combout\ : std_logic;
SIGNAL \LessThan2~4_combout\ : std_logic;
SIGNAL \LessThan2~5_combout\ : std_logic;
SIGNAL \LessThan2~8_combout\ : std_logic;
SIGNAL \LessThan2~12_combout\ : std_logic;
SIGNAL \pwm_out~q\ : std_logic;
SIGNAL pulse_width : std_logic_vector(16 DOWNTO 0);
SIGNAL counter : std_logic_vector(19 DOWNTO 0);
SIGNAL active_timer : std_logic_vector(26 DOWNTO 0);
SIGNAL \ALT_INV_reset~inputclkctrl_outclk\ : std_logic;

BEGIN

ww_clk <= clk;
ww_reset <= reset;
ww_enable <= enable;
servo_pwm <= ww_servo_pwm;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk~input_o\);

\reset~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \reset~input_o\);
\ALT_INV_reset~inputclkctrl_outclk\ <= NOT \reset~inputclkctrl_outclk\;

-- Location: IOOBUF_X41_Y19_N2
\servo_pwm~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \pwm_out~q\,
	devoe => ww_devoe,
	o => \servo_pwm~output_o\);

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

-- Location: LCCOMB_X32_Y20_N12
\counter[0]~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \counter[0]~20_combout\ = counter(0) $ (VCC)
-- \counter[0]~21\ = CARRY(counter(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => counter(0),
	datad => VCC,
	combout => \counter[0]~20_combout\,
	cout => \counter[0]~21\);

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

-- Location: LCCOMB_X32_Y19_N12
\counter[16]~52\ : cycloneiii_lcell_comb
-- Equation(s):
-- \counter[16]~52_combout\ = (counter(16) & (\counter[15]~51\ $ (GND))) # (!counter(16) & (!\counter[15]~51\ & VCC))
-- \counter[16]~53\ = CARRY((counter(16) & !\counter[15]~51\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => counter(16),
	datad => VCC,
	cin => \counter[15]~51\,
	combout => \counter[16]~52_combout\,
	cout => \counter[16]~53\);

-- Location: LCCOMB_X32_Y19_N14
\counter[17]~54\ : cycloneiii_lcell_comb
-- Equation(s):
-- \counter[17]~54_combout\ = (counter(17) & (!\counter[16]~53\)) # (!counter(17) & ((\counter[16]~53\) # (GND)))
-- \counter[17]~55\ = CARRY((!\counter[16]~53\) # (!counter(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => counter(17),
	datad => VCC,
	cin => \counter[16]~53\,
	combout => \counter[17]~54_combout\,
	cout => \counter[17]~55\);

-- Location: FF_X32_Y19_N15
\counter[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \counter[17]~54_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sclr => \LessThan1~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => counter(17));

-- Location: LCCOMB_X32_Y19_N16
\counter[18]~56\ : cycloneiii_lcell_comb
-- Equation(s):
-- \counter[18]~56_combout\ = (counter(18) & (\counter[17]~55\ $ (GND))) # (!counter(18) & (!\counter[17]~55\ & VCC))
-- \counter[18]~57\ = CARRY((counter(18) & !\counter[17]~55\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => counter(18),
	datad => VCC,
	cin => \counter[17]~55\,
	combout => \counter[18]~56_combout\,
	cout => \counter[18]~57\);

-- Location: FF_X32_Y19_N17
\counter[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \counter[18]~56_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sclr => \LessThan1~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => counter(18));

-- Location: LCCOMB_X32_Y19_N18
\counter[19]~58\ : cycloneiii_lcell_comb
-- Equation(s):
-- \counter[19]~58_combout\ = \counter[18]~57\ $ (counter(19))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => counter(19),
	cin => \counter[18]~57\,
	combout => \counter[19]~58_combout\);

-- Location: FF_X32_Y19_N19
\counter[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \counter[19]~58_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sclr => \LessThan1~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => counter(19));

-- Location: LCCOMB_X32_Y19_N22
\LessThan1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan1~0_combout\ = (((!counter(18)) # (!counter(17))) # (!counter(19))) # (!counter(16))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => counter(16),
	datab => counter(19),
	datac => counter(17),
	datad => counter(18),
	combout => \LessThan1~0_combout\);

-- Location: LCCOMB_X32_Y19_N28
\LessThan2~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan2~13_combout\ = (!counter(12) & !counter(11))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => counter(12),
	datad => counter(11),
	combout => \LessThan2~13_combout\);

-- Location: LCCOMB_X32_Y20_N0
\LessThan1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan1~1_combout\ = ((!counter(7) & (!counter(6) & !counter(8)))) # (!counter(9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => counter(7),
	datab => counter(6),
	datac => counter(9),
	datad => counter(8),
	combout => \LessThan1~1_combout\);

-- Location: LCCOMB_X32_Y19_N26
\LessThan1~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan1~2_combout\ = (!counter(13) & (\LessThan2~13_combout\ & (\LessThan1~1_combout\ & !counter(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => counter(13),
	datab => \LessThan2~13_combout\,
	datac => \LessThan1~1_combout\,
	datad => counter(10),
	combout => \LessThan1~2_combout\);

-- Location: LCCOMB_X32_Y19_N20
\LessThan1~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan1~3_combout\ = (!\LessThan1~0_combout\ & ((counter(15)) # ((counter(14) & !\LessThan1~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan1~0_combout\,
	datab => counter(14),
	datac => \LessThan1~2_combout\,
	datad => counter(15),
	combout => \LessThan1~3_combout\);

-- Location: FF_X32_Y20_N13
\counter[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \counter[0]~20_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sclr => \LessThan1~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => counter(0));

-- Location: LCCOMB_X32_Y20_N14
\counter[1]~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \counter[1]~22_combout\ = (counter(1) & (!\counter[0]~21\)) # (!counter(1) & ((\counter[0]~21\) # (GND)))
-- \counter[1]~23\ = CARRY((!\counter[0]~21\) # (!counter(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => counter(1),
	datad => VCC,
	cin => \counter[0]~21\,
	combout => \counter[1]~22_combout\,
	cout => \counter[1]~23\);

-- Location: FF_X32_Y20_N15
\counter[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \counter[1]~22_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sclr => \LessThan1~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => counter(1));

-- Location: LCCOMB_X32_Y20_N16
\counter[2]~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \counter[2]~24_combout\ = (counter(2) & (\counter[1]~23\ $ (GND))) # (!counter(2) & (!\counter[1]~23\ & VCC))
-- \counter[2]~25\ = CARRY((counter(2) & !\counter[1]~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => counter(2),
	datad => VCC,
	cin => \counter[1]~23\,
	combout => \counter[2]~24_combout\,
	cout => \counter[2]~25\);

-- Location: FF_X32_Y20_N17
\counter[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \counter[2]~24_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sclr => \LessThan1~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => counter(2));

-- Location: LCCOMB_X32_Y20_N18
\counter[3]~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \counter[3]~26_combout\ = (counter(3) & (!\counter[2]~25\)) # (!counter(3) & ((\counter[2]~25\) # (GND)))
-- \counter[3]~27\ = CARRY((!\counter[2]~25\) # (!counter(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => counter(3),
	datad => VCC,
	cin => \counter[2]~25\,
	combout => \counter[3]~26_combout\,
	cout => \counter[3]~27\);

-- Location: FF_X32_Y20_N19
\counter[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \counter[3]~26_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sclr => \LessThan1~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => counter(3));

-- Location: LCCOMB_X32_Y20_N20
\counter[4]~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \counter[4]~28_combout\ = (counter(4) & (\counter[3]~27\ $ (GND))) # (!counter(4) & (!\counter[3]~27\ & VCC))
-- \counter[4]~29\ = CARRY((counter(4) & !\counter[3]~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => counter(4),
	datad => VCC,
	cin => \counter[3]~27\,
	combout => \counter[4]~28_combout\,
	cout => \counter[4]~29\);

-- Location: FF_X32_Y20_N21
\counter[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \counter[4]~28_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sclr => \LessThan1~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => counter(4));

-- Location: LCCOMB_X32_Y20_N22
\counter[5]~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \counter[5]~30_combout\ = (counter(5) & (!\counter[4]~29\)) # (!counter(5) & ((\counter[4]~29\) # (GND)))
-- \counter[5]~31\ = CARRY((!\counter[4]~29\) # (!counter(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => counter(5),
	datad => VCC,
	cin => \counter[4]~29\,
	combout => \counter[5]~30_combout\,
	cout => \counter[5]~31\);

-- Location: FF_X32_Y20_N23
\counter[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \counter[5]~30_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sclr => \LessThan1~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => counter(5));

-- Location: LCCOMB_X32_Y20_N24
\counter[6]~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \counter[6]~32_combout\ = (counter(6) & (\counter[5]~31\ $ (GND))) # (!counter(6) & (!\counter[5]~31\ & VCC))
-- \counter[6]~33\ = CARRY((counter(6) & !\counter[5]~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => counter(6),
	datad => VCC,
	cin => \counter[5]~31\,
	combout => \counter[6]~32_combout\,
	cout => \counter[6]~33\);

-- Location: FF_X32_Y20_N25
\counter[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \counter[6]~32_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sclr => \LessThan1~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => counter(6));

-- Location: LCCOMB_X32_Y20_N26
\counter[7]~34\ : cycloneiii_lcell_comb
-- Equation(s):
-- \counter[7]~34_combout\ = (counter(7) & (!\counter[6]~33\)) # (!counter(7) & ((\counter[6]~33\) # (GND)))
-- \counter[7]~35\ = CARRY((!\counter[6]~33\) # (!counter(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => counter(7),
	datad => VCC,
	cin => \counter[6]~33\,
	combout => \counter[7]~34_combout\,
	cout => \counter[7]~35\);

-- Location: FF_X32_Y20_N27
\counter[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \counter[7]~34_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sclr => \LessThan1~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => counter(7));

-- Location: LCCOMB_X32_Y20_N28
\counter[8]~36\ : cycloneiii_lcell_comb
-- Equation(s):
-- \counter[8]~36_combout\ = (counter(8) & (\counter[7]~35\ $ (GND))) # (!counter(8) & (!\counter[7]~35\ & VCC))
-- \counter[8]~37\ = CARRY((counter(8) & !\counter[7]~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => counter(8),
	datad => VCC,
	cin => \counter[7]~35\,
	combout => \counter[8]~36_combout\,
	cout => \counter[8]~37\);

-- Location: FF_X32_Y20_N29
\counter[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \counter[8]~36_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sclr => \LessThan1~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => counter(8));

-- Location: LCCOMB_X32_Y20_N30
\counter[9]~38\ : cycloneiii_lcell_comb
-- Equation(s):
-- \counter[9]~38_combout\ = (counter(9) & (!\counter[8]~37\)) # (!counter(9) & ((\counter[8]~37\) # (GND)))
-- \counter[9]~39\ = CARRY((!\counter[8]~37\) # (!counter(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => counter(9),
	datad => VCC,
	cin => \counter[8]~37\,
	combout => \counter[9]~38_combout\,
	cout => \counter[9]~39\);

-- Location: FF_X32_Y20_N31
\counter[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \counter[9]~38_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sclr => \LessThan1~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => counter(9));

-- Location: LCCOMB_X32_Y19_N0
\counter[10]~40\ : cycloneiii_lcell_comb
-- Equation(s):
-- \counter[10]~40_combout\ = (counter(10) & (\counter[9]~39\ $ (GND))) # (!counter(10) & (!\counter[9]~39\ & VCC))
-- \counter[10]~41\ = CARRY((counter(10) & !\counter[9]~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => counter(10),
	datad => VCC,
	cin => \counter[9]~39\,
	combout => \counter[10]~40_combout\,
	cout => \counter[10]~41\);

-- Location: FF_X32_Y19_N1
\counter[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \counter[10]~40_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sclr => \LessThan1~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => counter(10));

-- Location: LCCOMB_X32_Y19_N2
\counter[11]~42\ : cycloneiii_lcell_comb
-- Equation(s):
-- \counter[11]~42_combout\ = (counter(11) & (!\counter[10]~41\)) # (!counter(11) & ((\counter[10]~41\) # (GND)))
-- \counter[11]~43\ = CARRY((!\counter[10]~41\) # (!counter(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => counter(11),
	datad => VCC,
	cin => \counter[10]~41\,
	combout => \counter[11]~42_combout\,
	cout => \counter[11]~43\);

-- Location: FF_X32_Y19_N3
\counter[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \counter[11]~42_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sclr => \LessThan1~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => counter(11));

-- Location: LCCOMB_X32_Y19_N4
\counter[12]~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \counter[12]~44_combout\ = (counter(12) & (\counter[11]~43\ $ (GND))) # (!counter(12) & (!\counter[11]~43\ & VCC))
-- \counter[12]~45\ = CARRY((counter(12) & !\counter[11]~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => counter(12),
	datad => VCC,
	cin => \counter[11]~43\,
	combout => \counter[12]~44_combout\,
	cout => \counter[12]~45\);

-- Location: FF_X32_Y19_N5
\counter[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \counter[12]~44_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sclr => \LessThan1~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => counter(12));

-- Location: LCCOMB_X32_Y19_N6
\counter[13]~46\ : cycloneiii_lcell_comb
-- Equation(s):
-- \counter[13]~46_combout\ = (counter(13) & (!\counter[12]~45\)) # (!counter(13) & ((\counter[12]~45\) # (GND)))
-- \counter[13]~47\ = CARRY((!\counter[12]~45\) # (!counter(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => counter(13),
	datad => VCC,
	cin => \counter[12]~45\,
	combout => \counter[13]~46_combout\,
	cout => \counter[13]~47\);

-- Location: FF_X32_Y19_N7
\counter[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \counter[13]~46_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sclr => \LessThan1~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => counter(13));

-- Location: LCCOMB_X32_Y19_N8
\counter[14]~48\ : cycloneiii_lcell_comb
-- Equation(s):
-- \counter[14]~48_combout\ = (counter(14) & (\counter[13]~47\ $ (GND))) # (!counter(14) & (!\counter[13]~47\ & VCC))
-- \counter[14]~49\ = CARRY((counter(14) & !\counter[13]~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => counter(14),
	datad => VCC,
	cin => \counter[13]~47\,
	combout => \counter[14]~48_combout\,
	cout => \counter[14]~49\);

-- Location: FF_X32_Y19_N9
\counter[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \counter[14]~48_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sclr => \LessThan1~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => counter(14));

-- Location: LCCOMB_X32_Y19_N10
\counter[15]~50\ : cycloneiii_lcell_comb
-- Equation(s):
-- \counter[15]~50_combout\ = (counter(15) & (!\counter[14]~49\)) # (!counter(15) & ((\counter[14]~49\) # (GND)))
-- \counter[15]~51\ = CARRY((!\counter[14]~49\) # (!counter(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => counter(15),
	datad => VCC,
	cin => \counter[14]~49\,
	combout => \counter[15]~50_combout\,
	cout => \counter[15]~51\);

-- Location: FF_X32_Y19_N11
\counter[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \counter[15]~50_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sclr => \LessThan1~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => counter(15));

-- Location: FF_X32_Y19_N13
\counter[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \counter[16]~52_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sclr => \LessThan1~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => counter(16));

-- Location: LCCOMB_X32_Y19_N24
\LessThan2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan2~0_combout\ = (!counter(19) & (!counter(17) & !counter(18)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => counter(19),
	datac => counter(17),
	datad => counter(18),
	combout => \LessThan2~0_combout\);

-- Location: IOIBUF_X41_Y19_N22
\enable~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_enable,
	o => \enable~input_o\);

-- Location: LCCOMB_X29_Y19_N22
\is_active~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \is_active~1_combout\ = (\enable~input_o\ & !\is_active~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \enable~input_o\,
	datad => \is_active~q\,
	combout => \is_active~1_combout\);

-- Location: LCCOMB_X31_Y20_N6
\Add0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~0_combout\ = active_timer(0) $ (VCC)
-- \Add0~1\ = CARRY(active_timer(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => active_timer(0),
	datad => VCC,
	combout => \Add0~0_combout\,
	cout => \Add0~1\);

-- Location: LCCOMB_X31_Y20_N8
\Add0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~2_combout\ = (active_timer(1) & (\Add0~1\ & VCC)) # (!active_timer(1) & (!\Add0~1\))
-- \Add0~3\ = CARRY((!active_timer(1) & !\Add0~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => active_timer(1),
	datad => VCC,
	cin => \Add0~1\,
	combout => \Add0~2_combout\,
	cout => \Add0~3\);

-- Location: LCCOMB_X31_Y20_N10
\Add0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~4_combout\ = (active_timer(2) & ((GND) # (!\Add0~3\))) # (!active_timer(2) & (\Add0~3\ $ (GND)))
-- \Add0~5\ = CARRY((active_timer(2)) # (!\Add0~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => active_timer(2),
	datad => VCC,
	cin => \Add0~3\,
	combout => \Add0~4_combout\,
	cout => \Add0~5\);

-- Location: LCCOMB_X31_Y20_N4
\active_timer[2]~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[2]~27_combout\ = (\active_timer[25]~3_combout\ & (\Add0~4_combout\)) # (!\active_timer[25]~3_combout\ & (((active_timer(2) & !\is_active~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \active_timer[25]~3_combout\,
	datab => \Add0~4_combout\,
	datac => active_timer(2),
	datad => \is_active~1_combout\,
	combout => \active_timer[2]~27_combout\);

-- Location: FF_X31_Y20_N5
\active_timer[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[2]~27_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(2));

-- Location: LCCOMB_X31_Y20_N12
\Add0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~6_combout\ = (active_timer(3) & (\Add0~5\ & VCC)) # (!active_timer(3) & (!\Add0~5\))
-- \Add0~7\ = CARRY((!active_timer(3) & !\Add0~5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => active_timer(3),
	datad => VCC,
	cin => \Add0~5\,
	combout => \Add0~6_combout\,
	cout => \Add0~7\);

-- Location: LCCOMB_X30_Y20_N22
\active_timer[3]~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[3]~26_combout\ = (\active_timer[25]~3_combout\ & (((\Add0~6_combout\)))) # (!\active_timer[25]~3_combout\ & (!\is_active~1_combout\ & ((active_timer(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \is_active~1_combout\,
	datab => \Add0~6_combout\,
	datac => active_timer(3),
	datad => \active_timer[25]~3_combout\,
	combout => \active_timer[3]~26_combout\);

-- Location: FF_X30_Y20_N23
\active_timer[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[3]~26_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(3));

-- Location: LCCOMB_X31_Y20_N14
\Add0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~8_combout\ = (active_timer(4) & ((GND) # (!\Add0~7\))) # (!active_timer(4) & (\Add0~7\ $ (GND)))
-- \Add0~9\ = CARRY((active_timer(4)) # (!\Add0~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => active_timer(4),
	datad => VCC,
	cin => \Add0~7\,
	combout => \Add0~8_combout\,
	cout => \Add0~9\);

-- Location: LCCOMB_X30_Y20_N8
\active_timer[4]~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[4]~25_combout\ = (\active_timer[25]~3_combout\ & (((\Add0~8_combout\)))) # (!\active_timer[25]~3_combout\ & (!\is_active~1_combout\ & (active_timer(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \is_active~1_combout\,
	datab => \active_timer[25]~3_combout\,
	datac => active_timer(4),
	datad => \Add0~8_combout\,
	combout => \active_timer[4]~25_combout\);

-- Location: FF_X30_Y20_N9
\active_timer[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[4]~25_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(4));

-- Location: LCCOMB_X31_Y20_N16
\Add0~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~10_combout\ = (active_timer(5) & (\Add0~9\ & VCC)) # (!active_timer(5) & (!\Add0~9\))
-- \Add0~11\ = CARRY((!active_timer(5) & !\Add0~9\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => active_timer(5),
	datad => VCC,
	cin => \Add0~9\,
	combout => \Add0~10_combout\,
	cout => \Add0~11\);

-- Location: LCCOMB_X30_Y20_N2
\active_timer[5]~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[5]~24_combout\ = (\active_timer[25]~3_combout\ & (((\Add0~10_combout\)))) # (!\active_timer[25]~3_combout\ & (!\is_active~1_combout\ & (active_timer(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \is_active~1_combout\,
	datab => \active_timer[25]~3_combout\,
	datac => active_timer(5),
	datad => \Add0~10_combout\,
	combout => \active_timer[5]~24_combout\);

-- Location: FF_X30_Y20_N3
\active_timer[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[5]~24_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(5));

-- Location: LCCOMB_X31_Y20_N18
\Add0~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~12_combout\ = (active_timer(6) & ((GND) # (!\Add0~11\))) # (!active_timer(6) & (\Add0~11\ $ (GND)))
-- \Add0~13\ = CARRY((active_timer(6)) # (!\Add0~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => active_timer(6),
	datad => VCC,
	cin => \Add0~11\,
	combout => \Add0~12_combout\,
	cout => \Add0~13\);

-- Location: LCCOMB_X30_Y20_N12
\active_timer[6]~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[6]~23_combout\ = (\active_timer[25]~3_combout\ & (((\Add0~12_combout\)))) # (!\active_timer[25]~3_combout\ & (!\is_active~1_combout\ & (active_timer(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \is_active~1_combout\,
	datab => \active_timer[25]~3_combout\,
	datac => active_timer(6),
	datad => \Add0~12_combout\,
	combout => \active_timer[6]~23_combout\);

-- Location: FF_X30_Y20_N13
\active_timer[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[6]~23_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(6));

-- Location: LCCOMB_X31_Y20_N20
\Add0~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~14_combout\ = (active_timer(7) & (\Add0~13\ & VCC)) # (!active_timer(7) & (!\Add0~13\))
-- \Add0~15\ = CARRY((!active_timer(7) & !\Add0~13\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => active_timer(7),
	datad => VCC,
	cin => \Add0~13\,
	combout => \Add0~14_combout\,
	cout => \Add0~15\);

-- Location: LCCOMB_X31_Y20_N2
\active_timer[7]~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[7]~22_combout\ = (\active_timer[25]~3_combout\ & (\Add0~14_combout\)) # (!\active_timer[25]~3_combout\ & (((active_timer(7) & !\is_active~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \active_timer[25]~3_combout\,
	datab => \Add0~14_combout\,
	datac => active_timer(7),
	datad => \is_active~1_combout\,
	combout => \active_timer[7]~22_combout\);

-- Location: FF_X31_Y20_N3
\active_timer[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[7]~22_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(7));

-- Location: LCCOMB_X31_Y20_N22
\Add0~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~16_combout\ = (active_timer(8) & ((GND) # (!\Add0~15\))) # (!active_timer(8) & (\Add0~15\ $ (GND)))
-- \Add0~17\ = CARRY((active_timer(8)) # (!\Add0~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => active_timer(8),
	datad => VCC,
	cin => \Add0~15\,
	combout => \Add0~16_combout\,
	cout => \Add0~17\);

-- Location: LCCOMB_X31_Y20_N0
\active_timer[8]~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[8]~21_combout\ = (\active_timer[25]~3_combout\ & (\Add0~16_combout\)) # (!\active_timer[25]~3_combout\ & (((active_timer(8)) # (\is_active~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101110111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~16_combout\,
	datab => \active_timer[25]~3_combout\,
	datac => active_timer(8),
	datad => \is_active~1_combout\,
	combout => \active_timer[8]~21_combout\);

-- Location: FF_X31_Y20_N1
\active_timer[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[8]~21_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(8));

-- Location: LCCOMB_X31_Y20_N24
\Add0~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~18_combout\ = (active_timer(9) & (\Add0~17\ & VCC)) # (!active_timer(9) & (!\Add0~17\))
-- \Add0~19\ = CARRY((!active_timer(9) & !\Add0~17\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => active_timer(9),
	datad => VCC,
	cin => \Add0~17\,
	combout => \Add0~18_combout\,
	cout => \Add0~19\);

-- Location: LCCOMB_X32_Y20_N4
\active_timer[9]~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[9]~20_combout\ = (\active_timer[25]~3_combout\ & (((\Add0~18_combout\)))) # (!\active_timer[25]~3_combout\ & (!\is_active~1_combout\ & (active_timer(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \active_timer[25]~3_combout\,
	datab => \is_active~1_combout\,
	datac => active_timer(9),
	datad => \Add0~18_combout\,
	combout => \active_timer[9]~20_combout\);

-- Location: FF_X32_Y20_N5
\active_timer[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[9]~20_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(9));

-- Location: LCCOMB_X31_Y20_N26
\Add0~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~20_combout\ = (active_timer(10) & ((GND) # (!\Add0~19\))) # (!active_timer(10) & (\Add0~19\ $ (GND)))
-- \Add0~21\ = CARRY((active_timer(10)) # (!\Add0~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => active_timer(10),
	datad => VCC,
	cin => \Add0~19\,
	combout => \Add0~20_combout\,
	cout => \Add0~21\);

-- Location: LCCOMB_X32_Y20_N10
\active_timer[10]~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[10]~19_combout\ = (\active_timer[25]~3_combout\ & (\Add0~20_combout\)) # (!\active_timer[25]~3_combout\ & (((!\is_active~1_combout\ & active_timer(10)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~20_combout\,
	datab => \is_active~1_combout\,
	datac => active_timer(10),
	datad => \active_timer[25]~3_combout\,
	combout => \active_timer[10]~19_combout\);

-- Location: FF_X32_Y20_N11
\active_timer[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[10]~19_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(10));

-- Location: LCCOMB_X31_Y20_N28
\Add0~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~22_combout\ = (active_timer(11) & (\Add0~21\ & VCC)) # (!active_timer(11) & (!\Add0~21\))
-- \Add0~23\ = CARRY((!active_timer(11) & !\Add0~21\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => active_timer(11),
	datad => VCC,
	cin => \Add0~21\,
	combout => \Add0~22_combout\,
	cout => \Add0~23\);

-- Location: LCCOMB_X30_Y20_N0
\active_timer[11]~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[11]~18_combout\ = (\active_timer[25]~3_combout\ & (((\Add0~22_combout\)))) # (!\active_timer[25]~3_combout\ & (!\is_active~1_combout\ & (active_timer(11))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \is_active~1_combout\,
	datab => \active_timer[25]~3_combout\,
	datac => active_timer(11),
	datad => \Add0~22_combout\,
	combout => \active_timer[11]~18_combout\);

-- Location: FF_X30_Y20_N1
\active_timer[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[11]~18_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(11));

-- Location: LCCOMB_X31_Y20_N30
\Add0~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~24_combout\ = (active_timer(12) & ((GND) # (!\Add0~23\))) # (!active_timer(12) & (\Add0~23\ $ (GND)))
-- \Add0~25\ = CARRY((active_timer(12)) # (!\Add0~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => active_timer(12),
	datad => VCC,
	cin => \Add0~23\,
	combout => \Add0~24_combout\,
	cout => \Add0~25\);

-- Location: LCCOMB_X30_Y20_N10
\active_timer[12]~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[12]~17_combout\ = (\active_timer[25]~3_combout\ & (\Add0~24_combout\)) # (!\active_timer[25]~3_combout\ & (((!\is_active~1_combout\ & active_timer(12)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~24_combout\,
	datab => \is_active~1_combout\,
	datac => active_timer(12),
	datad => \active_timer[25]~3_combout\,
	combout => \active_timer[12]~17_combout\);

-- Location: FF_X30_Y20_N11
\active_timer[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[12]~17_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(12));

-- Location: LCCOMB_X31_Y19_N0
\Add0~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~26_combout\ = (active_timer(13) & (\Add0~25\ & VCC)) # (!active_timer(13) & (!\Add0~25\))
-- \Add0~27\ = CARRY((!active_timer(13) & !\Add0~25\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => active_timer(13),
	datad => VCC,
	cin => \Add0~25\,
	combout => \Add0~26_combout\,
	cout => \Add0~27\);

-- Location: LCCOMB_X30_Y20_N20
\active_timer[13]~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[13]~16_combout\ = (\active_timer[25]~3_combout\ & (((\Add0~26_combout\)))) # (!\active_timer[25]~3_combout\ & ((\is_active~1_combout\) # ((active_timer(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111000110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \is_active~1_combout\,
	datab => \active_timer[25]~3_combout\,
	datac => active_timer(13),
	datad => \Add0~26_combout\,
	combout => \active_timer[13]~16_combout\);

-- Location: FF_X30_Y20_N21
\active_timer[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[13]~16_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(13));

-- Location: LCCOMB_X31_Y19_N2
\Add0~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~28_combout\ = (active_timer(14) & ((GND) # (!\Add0~27\))) # (!active_timer(14) & (\Add0~27\ $ (GND)))
-- \Add0~29\ = CARRY((active_timer(14)) # (!\Add0~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => active_timer(14),
	datad => VCC,
	cin => \Add0~27\,
	combout => \Add0~28_combout\,
	cout => \Add0~29\);

-- Location: LCCOMB_X30_Y20_N26
\active_timer[14]~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[14]~15_combout\ = (\active_timer[25]~3_combout\ & (((\Add0~28_combout\)))) # (!\active_timer[25]~3_combout\ & ((\is_active~1_combout\) # ((active_timer(14)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111000110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \is_active~1_combout\,
	datab => \active_timer[25]~3_combout\,
	datac => active_timer(14),
	datad => \Add0~28_combout\,
	combout => \active_timer[14]~15_combout\);

-- Location: FF_X30_Y20_N27
\active_timer[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[14]~15_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(14));

-- Location: LCCOMB_X31_Y19_N4
\Add0~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~30_combout\ = (active_timer(15) & (\Add0~29\ & VCC)) # (!active_timer(15) & (!\Add0~29\))
-- \Add0~31\ = CARRY((!active_timer(15) & !\Add0~29\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => active_timer(15),
	datad => VCC,
	cin => \Add0~29\,
	combout => \Add0~30_combout\,
	cout => \Add0~31\);

-- Location: LCCOMB_X30_Y20_N14
\active_timer[15]~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[15]~14_combout\ = (\active_timer[25]~3_combout\ & (((\Add0~30_combout\)))) # (!\active_timer[25]~3_combout\ & ((\is_active~1_combout\) # ((active_timer(15)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111000110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \is_active~1_combout\,
	datab => \active_timer[25]~3_combout\,
	datac => active_timer(15),
	datad => \Add0~30_combout\,
	combout => \active_timer[15]~14_combout\);

-- Location: FF_X30_Y20_N15
\active_timer[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[15]~14_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(15));

-- Location: LCCOMB_X31_Y19_N6
\Add0~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~32_combout\ = (active_timer(16) & ((GND) # (!\Add0~31\))) # (!active_timer(16) & (\Add0~31\ $ (GND)))
-- \Add0~33\ = CARRY((active_timer(16)) # (!\Add0~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => active_timer(16),
	datad => VCC,
	cin => \Add0~31\,
	combout => \Add0~32_combout\,
	cout => \Add0~33\);

-- Location: LCCOMB_X30_Y20_N24
\active_timer[16]~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[16]~13_combout\ = (\active_timer[25]~3_combout\ & (((\Add0~32_combout\)))) # (!\active_timer[25]~3_combout\ & ((\is_active~1_combout\) # ((active_timer(16)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111000110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \is_active~1_combout\,
	datab => \active_timer[25]~3_combout\,
	datac => active_timer(16),
	datad => \Add0~32_combout\,
	combout => \active_timer[16]~13_combout\);

-- Location: FF_X30_Y20_N25
\active_timer[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[16]~13_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(16));

-- Location: LCCOMB_X31_Y19_N8
\Add0~34\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~34_combout\ = (active_timer(17) & (\Add0~33\ & VCC)) # (!active_timer(17) & (!\Add0~33\))
-- \Add0~35\ = CARRY((!active_timer(17) & !\Add0~33\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => active_timer(17),
	datad => VCC,
	cin => \Add0~33\,
	combout => \Add0~34_combout\,
	cout => \Add0~35\);

-- Location: LCCOMB_X30_Y20_N18
\active_timer[17]~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[17]~12_combout\ = (\active_timer[25]~3_combout\ & (((\Add0~34_combout\)))) # (!\active_timer[25]~3_combout\ & (!\is_active~1_combout\ & ((active_timer(17)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \is_active~1_combout\,
	datab => \Add0~34_combout\,
	datac => active_timer(17),
	datad => \active_timer[25]~3_combout\,
	combout => \active_timer[17]~12_combout\);

-- Location: FF_X30_Y20_N19
\active_timer[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[17]~12_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(17));

-- Location: LCCOMB_X31_Y19_N10
\Add0~36\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~36_combout\ = (active_timer(18) & ((GND) # (!\Add0~35\))) # (!active_timer(18) & (\Add0~35\ $ (GND)))
-- \Add0~37\ = CARRY((active_timer(18)) # (!\Add0~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => active_timer(18),
	datad => VCC,
	cin => \Add0~35\,
	combout => \Add0~36_combout\,
	cout => \Add0~37\);

-- Location: LCCOMB_X30_Y20_N4
\active_timer[18]~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[18]~11_combout\ = (\active_timer[25]~3_combout\ & (((\Add0~36_combout\)))) # (!\active_timer[25]~3_combout\ & ((\is_active~1_combout\) # ((active_timer(18)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111000110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \is_active~1_combout\,
	datab => \active_timer[25]~3_combout\,
	datac => active_timer(18),
	datad => \Add0~36_combout\,
	combout => \active_timer[18]~11_combout\);

-- Location: FF_X30_Y20_N5
\active_timer[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[18]~11_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(18));

-- Location: LCCOMB_X31_Y19_N12
\Add0~38\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~38_combout\ = (active_timer(19) & (\Add0~37\ & VCC)) # (!active_timer(19) & (!\Add0~37\))
-- \Add0~39\ = CARRY((!active_timer(19) & !\Add0~37\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => active_timer(19),
	datad => VCC,
	cin => \Add0~37\,
	combout => \Add0~38_combout\,
	cout => \Add0~39\);

-- Location: LCCOMB_X30_Y19_N16
\active_timer[19]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[19]~10_combout\ = (\active_timer[25]~3_combout\ & (((\Add0~38_combout\)))) # (!\active_timer[25]~3_combout\ & (!\is_active~1_combout\ & ((active_timer(19)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \is_active~1_combout\,
	datab => \Add0~38_combout\,
	datac => active_timer(19),
	datad => \active_timer[25]~3_combout\,
	combout => \active_timer[19]~10_combout\);

-- Location: FF_X30_Y19_N17
\active_timer[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[19]~10_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(19));

-- Location: LCCOMB_X31_Y19_N14
\Add0~40\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~40_combout\ = (active_timer(20) & ((GND) # (!\Add0~39\))) # (!active_timer(20) & (\Add0~39\ $ (GND)))
-- \Add0~41\ = CARRY((active_timer(20)) # (!\Add0~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => active_timer(20),
	datad => VCC,
	cin => \Add0~39\,
	combout => \Add0~40_combout\,
	cout => \Add0~41\);

-- Location: LCCOMB_X30_Y19_N6
\active_timer[20]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[20]~9_combout\ = (\active_timer[25]~3_combout\ & (((\Add0~40_combout\)))) # (!\active_timer[25]~3_combout\ & ((\is_active~1_combout\) # ((active_timer(20)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \is_active~1_combout\,
	datab => \Add0~40_combout\,
	datac => active_timer(20),
	datad => \active_timer[25]~3_combout\,
	combout => \active_timer[20]~9_combout\);

-- Location: FF_X30_Y19_N7
\active_timer[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[20]~9_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(20));

-- Location: LCCOMB_X31_Y19_N16
\Add0~42\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~42_combout\ = (active_timer(21) & (\Add0~41\ & VCC)) # (!active_timer(21) & (!\Add0~41\))
-- \Add0~43\ = CARRY((!active_timer(21) & !\Add0~41\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => active_timer(21),
	datad => VCC,
	cin => \Add0~41\,
	combout => \Add0~42_combout\,
	cout => \Add0~43\);

-- Location: LCCOMB_X31_Y19_N30
\active_timer[21]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[21]~8_combout\ = (\active_timer[25]~3_combout\ & (((\Add0~42_combout\)))) # (!\active_timer[25]~3_combout\ & ((\is_active~1_combout\) # ((active_timer(21)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111001010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \active_timer[25]~3_combout\,
	datab => \is_active~1_combout\,
	datac => active_timer(21),
	datad => \Add0~42_combout\,
	combout => \active_timer[21]~8_combout\);

-- Location: FF_X31_Y19_N31
\active_timer[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[21]~8_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(21));

-- Location: LCCOMB_X31_Y19_N18
\Add0~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~44_combout\ = (active_timer(22) & ((GND) # (!\Add0~43\))) # (!active_timer(22) & (\Add0~43\ $ (GND)))
-- \Add0~45\ = CARRY((active_timer(22)) # (!\Add0~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => active_timer(22),
	datad => VCC,
	cin => \Add0~43\,
	combout => \Add0~44_combout\,
	cout => \Add0~45\);

-- Location: LCCOMB_X31_Y19_N28
\active_timer[22]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[22]~7_combout\ = (\active_timer[25]~3_combout\ & (((\Add0~44_combout\)))) # (!\active_timer[25]~3_combout\ & ((\is_active~1_combout\) # ((active_timer(22)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111001010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \active_timer[25]~3_combout\,
	datab => \is_active~1_combout\,
	datac => active_timer(22),
	datad => \Add0~44_combout\,
	combout => \active_timer[22]~7_combout\);

-- Location: FF_X31_Y19_N29
\active_timer[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[22]~7_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(22));

-- Location: LCCOMB_X30_Y19_N10
\LessThan0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~1_combout\ = (active_timer(20)) # ((active_timer(19)) # ((active_timer(21)) # (active_timer(22))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => active_timer(20),
	datab => active_timer(19),
	datac => active_timer(21),
	datad => active_timer(22),
	combout => \LessThan0~1_combout\);

-- Location: LCCOMB_X31_Y19_N20
\Add0~46\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~46_combout\ = (active_timer(23) & (\Add0~45\ & VCC)) # (!active_timer(23) & (!\Add0~45\))
-- \Add0~47\ = CARRY((!active_timer(23) & !\Add0~45\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => active_timer(23),
	datad => VCC,
	cin => \Add0~45\,
	combout => \Add0~46_combout\,
	cout => \Add0~47\);

-- Location: LCCOMB_X30_Y19_N30
\active_timer[23]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[23]~6_combout\ = (\active_timer[25]~3_combout\ & (((\Add0~46_combout\)))) # (!\active_timer[25]~3_combout\ & ((\is_active~1_combout\) # ((active_timer(23)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111000110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \is_active~1_combout\,
	datab => \active_timer[25]~3_combout\,
	datac => active_timer(23),
	datad => \Add0~46_combout\,
	combout => \active_timer[23]~6_combout\);

-- Location: FF_X30_Y19_N31
\active_timer[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[23]~6_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(23));

-- Location: LCCOMB_X29_Y19_N12
\active_timer[25]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[25]~0_combout\ = (!\enable~input_o\ & !\is_active~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \enable~input_o\,
	datad => \is_active~q\,
	combout => \active_timer[25]~0_combout\);

-- Location: LCCOMB_X31_Y19_N22
\Add0~48\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~48_combout\ = (active_timer(24) & ((GND) # (!\Add0~47\))) # (!active_timer(24) & (\Add0~47\ $ (GND)))
-- \Add0~49\ = CARRY((active_timer(24)) # (!\Add0~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => active_timer(24),
	datad => VCC,
	cin => \Add0~47\,
	combout => \Add0~48_combout\,
	cout => \Add0~49\);

-- Location: LCCOMB_X30_Y19_N12
\active_timer[24]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[24]~5_combout\ = (\active_timer[25]~3_combout\ & (((\Add0~48_combout\)))) # (!\active_timer[25]~3_combout\ & ((\is_active~1_combout\) # ((active_timer(24)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111000110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \is_active~1_combout\,
	datab => \active_timer[25]~3_combout\,
	datac => active_timer(24),
	datad => \Add0~48_combout\,
	combout => \active_timer[24]~5_combout\);

-- Location: FF_X30_Y19_N13
\active_timer[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[24]~5_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(24));

-- Location: LCCOMB_X31_Y19_N24
\Add0~50\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~50_combout\ = (active_timer(25) & (\Add0~49\ & VCC)) # (!active_timer(25) & (!\Add0~49\))
-- \Add0~51\ = CARRY((!active_timer(25) & !\Add0~49\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => active_timer(25),
	datad => VCC,
	cin => \Add0~49\,
	combout => \Add0~50_combout\,
	cout => \Add0~51\);

-- Location: LCCOMB_X30_Y19_N14
\active_timer[25]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[25]~4_combout\ = (\active_timer[25]~0_combout\ & ((active_timer(25)) # ((\active_timer[25]~3_combout\ & \Add0~50_combout\)))) # (!\active_timer[25]~0_combout\ & (\active_timer[25]~3_combout\ & ((\Add0~50_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \active_timer[25]~0_combout\,
	datab => \active_timer[25]~3_combout\,
	datac => active_timer(25),
	datad => \Add0~50_combout\,
	combout => \active_timer[25]~4_combout\);

-- Location: FF_X30_Y19_N15
\active_timer[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[25]~4_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(25));

-- Location: LCCOMB_X30_Y19_N26
\active_timer[26]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[26]~1_combout\ = (!\is_active~q\ & ((active_timer(26)) # (\enable~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => active_timer(26),
	datac => \enable~input_o\,
	datad => \is_active~q\,
	combout => \active_timer[26]~1_combout\);

-- Location: LCCOMB_X31_Y19_N26
\Add0~52\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~52_combout\ = \Add0~51\ $ (active_timer(26))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => active_timer(26),
	cin => \Add0~51\,
	combout => \Add0~52_combout\);

-- Location: LCCOMB_X30_Y19_N8
\active_timer[26]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[26]~2_combout\ = (\active_timer[26]~1_combout\) # ((\is_active~q\ & (\LessThan0~8_combout\ & \Add0~52_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \is_active~q\,
	datab => \LessThan0~8_combout\,
	datac => \active_timer[26]~1_combout\,
	datad => \Add0~52_combout\,
	combout => \active_timer[26]~2_combout\);

-- Location: FF_X30_Y19_N9
\active_timer[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[26]~2_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(26));

-- Location: LCCOMB_X30_Y19_N20
\LessThan0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~0_combout\ = (active_timer(23)) # ((active_timer(25)) # ((active_timer(26)) # (active_timer(24))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => active_timer(23),
	datab => active_timer(25),
	datac => active_timer(26),
	datad => active_timer(24),
	combout => \LessThan0~0_combout\);

-- Location: LCCOMB_X30_Y20_N30
\LessThan0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~3_combout\ = (active_timer(12)) # ((active_timer(13)) # ((active_timer(14)) # (active_timer(11))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => active_timer(12),
	datab => active_timer(13),
	datac => active_timer(14),
	datad => active_timer(11),
	combout => \LessThan0~3_combout\);

-- Location: LCCOMB_X30_Y20_N28
\LessThan0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~2_combout\ = (active_timer(17)) # ((active_timer(15)) # ((active_timer(18)) # (active_timer(16))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => active_timer(17),
	datab => active_timer(15),
	datac => active_timer(18),
	datad => active_timer(16),
	combout => \LessThan0~2_combout\);

-- Location: LCCOMB_X30_Y19_N4
\LessThan0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~4_combout\ = (\LessThan0~1_combout\) # ((\LessThan0~0_combout\) # ((\LessThan0~3_combout\) # (\LessThan0~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan0~1_combout\,
	datab => \LessThan0~0_combout\,
	datac => \LessThan0~3_combout\,
	datad => \LessThan0~2_combout\,
	combout => \LessThan0~4_combout\);

-- Location: LCCOMB_X32_Y20_N2
\LessThan0~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~5_combout\ = (active_timer(10)) # ((active_timer(9)) # ((active_timer(8)) # (active_timer(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => active_timer(10),
	datab => active_timer(9),
	datac => active_timer(8),
	datad => active_timer(7),
	combout => \LessThan0~5_combout\);

-- Location: LCCOMB_X30_Y19_N0
\active_timer[25]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[25]~3_combout\ = (\is_active~q\ & ((\LessThan0~7_combout\) # ((\LessThan0~4_combout\) # (\LessThan0~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan0~7_combout\,
	datab => \is_active~q\,
	datac => \LessThan0~4_combout\,
	datad => \LessThan0~5_combout\,
	combout => \active_timer[25]~3_combout\);

-- Location: LCCOMB_X30_Y19_N2
\active_timer[0]~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[0]~29_combout\ = (\active_timer[25]~3_combout\ & (\Add0~0_combout\)) # (!\active_timer[25]~3_combout\ & (((!\is_active~1_combout\ & active_timer(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~0_combout\,
	datab => \is_active~1_combout\,
	datac => active_timer(0),
	datad => \active_timer[25]~3_combout\,
	combout => \active_timer[0]~29_combout\);

-- Location: FF_X31_Y20_N9
\active_timer[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \active_timer[0]~29_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(0));

-- Location: LCCOMB_X30_Y20_N6
\active_timer[1]~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \active_timer[1]~28_combout\ = (\active_timer[25]~3_combout\ & (((\Add0~2_combout\)))) # (!\active_timer[25]~3_combout\ & (!\is_active~1_combout\ & ((active_timer(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \is_active~1_combout\,
	datab => \Add0~2_combout\,
	datac => active_timer(1),
	datad => \active_timer[25]~3_combout\,
	combout => \active_timer[1]~28_combout\);

-- Location: FF_X30_Y20_N7
\active_timer[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \active_timer[1]~28_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => active_timer(1));

-- Location: LCCOMB_X30_Y20_N16
\LessThan0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~6_combout\ = (active_timer(3)) # ((active_timer(5)) # ((active_timer(4)) # (active_timer(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => active_timer(3),
	datab => active_timer(5),
	datac => active_timer(4),
	datad => active_timer(6),
	combout => \LessThan0~6_combout\);

-- Location: LCCOMB_X30_Y19_N22
\LessThan0~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~7_combout\ = (active_timer(1)) # ((active_timer(2)) # ((active_timer(0)) # (\LessThan0~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => active_timer(1),
	datab => active_timer(2),
	datac => active_timer(0),
	datad => \LessThan0~6_combout\,
	combout => \LessThan0~7_combout\);

-- Location: LCCOMB_X30_Y19_N28
\LessThan0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~8_combout\ = (\LessThan0~7_combout\) # ((\LessThan0~5_combout\) # (\LessThan0~4_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan0~7_combout\,
	datab => \LessThan0~5_combout\,
	datac => \LessThan0~4_combout\,
	combout => \LessThan0~8_combout\);

-- Location: LCCOMB_X30_Y19_N24
\is_active~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \is_active~0_combout\ = (\is_active~q\ & ((\LessThan0~8_combout\))) # (!\is_active~q\ & (\enable~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \enable~input_o\,
	datac => \is_active~q\,
	datad => \LessThan0~8_combout\,
	combout => \is_active~0_combout\);

-- Location: FF_X30_Y19_N25
is_active : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \is_active~0_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \is_active~q\);

-- Location: LCCOMB_X30_Y19_N18
\pulse_width[13]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \pulse_width[13]~2_combout\ = (\is_active~q\ & (((pulse_width(13) & \LessThan0~8_combout\)))) # (!\is_active~q\ & ((\enable~input_o\) # ((pulse_width(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010001010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \is_active~q\,
	datab => \enable~input_o\,
	datac => pulse_width(13),
	datad => \LessThan0~8_combout\,
	combout => \pulse_width[13]~2_combout\);

-- Location: FF_X30_Y19_N19
\pulse_width[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \pulse_width[13]~2_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => pulse_width(13));

-- Location: LCCOMB_X33_Y19_N22
\LessThan2~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan2~9_combout\ = (!counter(11) & (!counter(12) & (counter(13) $ (pulse_width(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => counter(11),
	datab => counter(13),
	datac => counter(12),
	datad => pulse_width(13),
	combout => \LessThan2~9_combout\);

-- Location: LCCOMB_X33_Y19_N20
\LessThan2~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan2~10_combout\ = (counter(10) & ((counter(13)) # ((pulse_width(13))))) # (!counter(10) & (!\LessThan2~9_combout\ & ((counter(13)) # (pulse_width(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => counter(10),
	datab => counter(13),
	datac => \LessThan2~9_combout\,
	datad => pulse_width(13),
	combout => \LessThan2~10_combout\);

-- Location: LCCOMB_X33_Y19_N14
\LessThan2~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan2~11_combout\ = (counter(14)) # ((\LessThan2~10_combout\) # (\is_active~q\ $ (counter(15))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => counter(14),
	datab => \LessThan2~10_combout\,
	datac => \is_active~q\,
	datad => counter(15),
	combout => \LessThan2~11_combout\);

-- Location: LCCOMB_X33_Y19_N2
\LessThan2~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan2~1_combout\ = (!counter(14) & (!counter(12) & (counter(13) $ (pulse_width(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => counter(14),
	datab => counter(13),
	datac => counter(12),
	datad => pulse_width(13),
	combout => \LessThan2~1_combout\);

-- Location: LCCOMB_X33_Y19_N16
\LessThan2~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan2~2_combout\ = (\LessThan2~1_combout\ & (!counter(11) & (counter(15) $ (!\is_active~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => counter(15),
	datab => \LessThan2~1_combout\,
	datac => \is_active~q\,
	datad => counter(11),
	combout => \LessThan2~2_combout\);

-- Location: LCCOMB_X33_Y19_N8
\LessThan2~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan2~6_combout\ = (!counter(9) & (!counter(12) & (counter(13) $ (pulse_width(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => counter(9),
	datab => counter(13),
	datac => counter(12),
	datad => pulse_width(13),
	combout => \LessThan2~6_combout\);

-- Location: LCCOMB_X33_Y19_N26
\LessThan2~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan2~7_combout\ = (counter(15) & ((counter(11)) # ((counter(14)) # (!\LessThan2~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => counter(15),
	datab => counter(11),
	datac => \LessThan2~6_combout\,
	datad => counter(14),
	combout => \LessThan2~7_combout\);

-- Location: LCCOMB_X32_Y20_N8
\LessThan2~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan2~3_combout\ = (counter(6) & ((pulse_width(13)) # ((counter(4) & counter(5))))) # (!counter(6) & (((counter(5) & pulse_width(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => counter(4),
	datab => counter(6),
	datac => counter(5),
	datad => pulse_width(13),
	combout => \LessThan2~3_combout\);

-- Location: LCCOMB_X32_Y20_N6
\LessThan2~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan2~4_combout\ = (counter(7) & (\LessThan2~3_combout\ & ((counter(3)) # (pulse_width(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => counter(7),
	datab => counter(3),
	datac => \LessThan2~3_combout\,
	datad => pulse_width(13),
	combout => \LessThan2~4_combout\);

-- Location: LCCOMB_X33_Y19_N18
\LessThan2~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan2~5_combout\ = (!counter(8) & (!\LessThan2~4_combout\ & (counter(9) $ (!\is_active~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => counter(9),
	datab => counter(8),
	datac => \is_active~q\,
	datad => \LessThan2~4_combout\,
	combout => \LessThan2~5_combout\);

-- Location: LCCOMB_X33_Y19_N24
\LessThan2~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan2~8_combout\ = (\is_active~q\ & (((\LessThan2~2_combout\ & \LessThan2~5_combout\)) # (!\LessThan2~7_combout\))) # (!\is_active~q\ & (\LessThan2~2_combout\ & ((\LessThan2~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \is_active~q\,
	datab => \LessThan2~2_combout\,
	datac => \LessThan2~7_combout\,
	datad => \LessThan2~5_combout\,
	combout => \LessThan2~8_combout\);

-- Location: LCCOMB_X33_Y19_N0
\LessThan2~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan2~12_combout\ = (\LessThan2~0_combout\ & (((\LessThan2~8_combout\) # (!\LessThan2~11_combout\)) # (!counter(16))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110001001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => counter(16),
	datab => \LessThan2~0_combout\,
	datac => \LessThan2~11_combout\,
	datad => \LessThan2~8_combout\,
	combout => \LessThan2~12_combout\);

-- Location: FF_X33_Y19_N1
pwm_out : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \LessThan2~12_combout\,
	clrn => \ALT_INV_reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \pwm_out~q\);

ww_servo_pwm <= \servo_pwm~output_o\;
END structure;


