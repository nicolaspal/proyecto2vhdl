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

-- DATE "09/30/2025 15:20:17"

-- 
-- Device: Altera EP3C16F484C6 Package FBGA484
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY CYCLONEIII;
LIBRARY IEEE;
USE CYCLONEIII.CYCLONEIII_COMPONENTS.ALL;
USE IEEE.NUMERIC_STD.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	product_selector IS
    PORT (
	sw : IN std_logic_vector(3 DOWNTO 0);
	precio_out : OUT IEEE.NUMERIC_STD.unsigned(7 DOWNTO 0);
	prod_out : OUT IEEE.NUMERIC_STD.unsigned(3 DOWNTO 0)
	);
END product_selector;

-- Design Ports Information
-- precio_out[0]	=>  Location: PIN_L6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- precio_out[1]	=>  Location: PIN_T8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- precio_out[2]	=>  Location: PIN_V1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- precio_out[3]	=>  Location: PIN_R1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- precio_out[4]	=>  Location: PIN_W2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- precio_out[5]	=>  Location: PIN_R2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- precio_out[6]	=>  Location: PIN_G4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- precio_out[7]	=>  Location: PIN_W13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- prod_out[0]	=>  Location: PIN_K8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- prod_out[1]	=>  Location: PIN_M6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- prod_out[2]	=>  Location: PIN_P2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- prod_out[3]	=>  Location: PIN_P5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sw[0]	=>  Location: PIN_L8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sw[1]	=>  Location: PIN_M1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sw[2]	=>  Location: PIN_M3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sw[3]	=>  Location: PIN_P7,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF product_selector IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_sw : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_precio_out : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_prod_out : std_logic_vector(3 DOWNTO 0);
SIGNAL \precio_out[0]~output_o\ : std_logic;
SIGNAL \precio_out[1]~output_o\ : std_logic;
SIGNAL \precio_out[2]~output_o\ : std_logic;
SIGNAL \precio_out[3]~output_o\ : std_logic;
SIGNAL \precio_out[4]~output_o\ : std_logic;
SIGNAL \precio_out[5]~output_o\ : std_logic;
SIGNAL \precio_out[6]~output_o\ : std_logic;
SIGNAL \precio_out[7]~output_o\ : std_logic;
SIGNAL \prod_out[0]~output_o\ : std_logic;
SIGNAL \prod_out[1]~output_o\ : std_logic;
SIGNAL \prod_out[2]~output_o\ : std_logic;
SIGNAL \prod_out[3]~output_o\ : std_logic;
SIGNAL \sw[0]~input_o\ : std_logic;
SIGNAL \sw[1]~input_o\ : std_logic;
SIGNAL \Mux5~0_combout\ : std_logic;
SIGNAL \sw[2]~input_o\ : std_logic;
SIGNAL \Mux4~0_combout\ : std_logic;
SIGNAL \sw[3]~input_o\ : std_logic;
SIGNAL \Mux3~0_combout\ : std_logic;
SIGNAL \Mux2~0_combout\ : std_logic;
SIGNAL \Mux1~0_combout\ : std_logic;
SIGNAL \Mux0~0_combout\ : std_logic;
SIGNAL \ALT_INV_sw[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_Mux4~0_combout\ : std_logic;

BEGIN

ww_sw <= sw;
precio_out <= IEEE.NUMERIC_STD.UNSIGNED(ww_precio_out);
prod_out <= IEEE.NUMERIC_STD.UNSIGNED(ww_prod_out);
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\ALT_INV_sw[0]~input_o\ <= NOT \sw[0]~input_o\;
\ALT_INV_Mux4~0_combout\ <= NOT \Mux4~0_combout\;

-- Location: IOOBUF_X0_Y13_N2
\precio_out[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_sw[0]~input_o\,
	devoe => ww_devoe,
	o => \precio_out[0]~output_o\);

-- Location: IOOBUF_X1_Y0_N23
\precio_out[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux5~0_combout\,
	devoe => ww_devoe,
	o => \precio_out[1]~output_o\);

-- Location: IOOBUF_X0_Y8_N2
\precio_out[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Mux4~0_combout\,
	devoe => ww_devoe,
	o => \precio_out[2]~output_o\);

-- Location: IOOBUF_X0_Y10_N9
\precio_out[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux3~0_combout\,
	devoe => ww_devoe,
	o => \precio_out[3]~output_o\);

-- Location: IOOBUF_X0_Y7_N16
\precio_out[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux2~0_combout\,
	devoe => ww_devoe,
	o => \precio_out[4]~output_o\);

-- Location: IOOBUF_X0_Y10_N2
\precio_out[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux1~0_combout\,
	devoe => ww_devoe,
	o => \precio_out[5]~output_o\);

-- Location: IOOBUF_X0_Y23_N9
\precio_out[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux0~0_combout\,
	devoe => ww_devoe,
	o => \precio_out[6]~output_o\);

-- Location: IOOBUF_X26_Y0_N30
\precio_out[7]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \precio_out[7]~output_o\);

-- Location: IOOBUF_X0_Y22_N9
\prod_out[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \sw[0]~input_o\,
	devoe => ww_devoe,
	o => \prod_out[0]~output_o\);

-- Location: IOOBUF_X0_Y13_N9
\prod_out[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \sw[1]~input_o\,
	devoe => ww_devoe,
	o => \prod_out[1]~output_o\);

-- Location: IOOBUF_X0_Y11_N16
\prod_out[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \sw[2]~input_o\,
	devoe => ww_devoe,
	o => \prod_out[2]~output_o\);

-- Location: IOOBUF_X0_Y8_N9
\prod_out[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \sw[3]~input_o\,
	devoe => ww_devoe,
	o => \prod_out[3]~output_o\);

-- Location: IOIBUF_X0_Y22_N1
\sw[0]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_sw(0),
	o => \sw[0]~input_o\);

-- Location: IOIBUF_X0_Y13_N22
\sw[1]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_sw(1),
	o => \sw[1]~input_o\);

-- Location: LCCOMB_X1_Y10_N8
\Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux5~0_combout\ = \sw[1]~input_o\ $ (\sw[0]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sw[1]~input_o\,
	datad => \sw[0]~input_o\,
	combout => \Mux5~0_combout\);

-- Location: IOIBUF_X0_Y12_N8
\sw[2]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_sw(2),
	o => \sw[2]~input_o\);

-- Location: LCCOMB_X1_Y10_N2
\Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux4~0_combout\ = \sw[2]~input_o\ $ (((!\sw[1]~input_o\ & \sw[0]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sw[1]~input_o\,
	datac => \sw[2]~input_o\,
	datad => \sw[0]~input_o\,
	combout => \Mux4~0_combout\);

-- Location: IOIBUF_X0_Y5_N1
\sw[3]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_sw(3),
	o => \sw[3]~input_o\);

-- Location: LCCOMB_X1_Y10_N4
\Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux3~0_combout\ = \sw[3]~input_o\ $ (((\sw[1]~input_o\ & (\sw[2]~input_o\ $ (!\sw[0]~input_o\))) # (!\sw[1]~input_o\ & ((\sw[2]~input_o\) # (\sw[0]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sw[1]~input_o\,
	datab => \sw[3]~input_o\,
	datac => \sw[2]~input_o\,
	datad => \sw[0]~input_o\,
	combout => \Mux3~0_combout\);

-- Location: LCCOMB_X1_Y10_N6
\Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux2~0_combout\ = (\sw[1]~input_o\ & ((\sw[3]~input_o\ & ((\sw[0]~input_o\) # (!\sw[2]~input_o\))) # (!\sw[3]~input_o\ & (!\sw[2]~input_o\ & \sw[0]~input_o\)))) # (!\sw[1]~input_o\ & ((\sw[3]~input_o\ & (!\sw[2]~input_o\ & \sw[0]~input_o\)) # 
-- (!\sw[3]~input_o\ & (\sw[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001111000011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sw[1]~input_o\,
	datab => \sw[3]~input_o\,
	datac => \sw[2]~input_o\,
	datad => \sw[0]~input_o\,
	combout => \Mux2~0_combout\);

-- Location: LCCOMB_X1_Y10_N16
\Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux1~0_combout\ = (\sw[2]~input_o\ & (!\sw[3]~input_o\ & \sw[1]~input_o\)) # (!\sw[2]~input_o\ & (\sw[3]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sw[2]~input_o\,
	datac => \sw[3]~input_o\,
	datad => \sw[1]~input_o\,
	combout => \Mux1~0_combout\);

-- Location: LCCOMB_X1_Y10_N26
\Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux0~0_combout\ = (\sw[2]~input_o\ & \sw[3]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sw[2]~input_o\,
	datac => \sw[3]~input_o\,
	combout => \Mux0~0_combout\);

ww_precio_out(0) <= \precio_out[0]~output_o\;

ww_precio_out(1) <= \precio_out[1]~output_o\;

ww_precio_out(2) <= \precio_out[2]~output_o\;

ww_precio_out(3) <= \precio_out[3]~output_o\;

ww_precio_out(4) <= \precio_out[4]~output_o\;

ww_precio_out(5) <= \precio_out[5]~output_o\;

ww_precio_out(6) <= \precio_out[6]~output_o\;

ww_precio_out(7) <= \precio_out[7]~output_o\;

ww_prod_out(0) <= \prod_out[0]~output_o\;

ww_prod_out(1) <= \prod_out[1]~output_o\;

ww_prod_out(2) <= \prod_out[2]~output_o\;

ww_prod_out(3) <= \prod_out[3]~output_o\;
END structure;


