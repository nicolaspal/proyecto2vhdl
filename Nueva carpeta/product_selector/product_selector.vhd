	library ieee;
	use ieee.std_logic_1164.all;
	use ieee.numeric_std.all;

	entity product_selector is
		 port(
			  sw         : in  std_logic_vector(3 downto 0);
			  precio_out : out unsigned(7 downto 0);
			  prod_out   : out unsigned(3 downto 0)
		 );
	end entity;

	architecture rtl of product_selector is
		 -- ROM interna con los precios fijos
		 type rom_type is array (0 to 15) of unsigned(7 downto 0);
		 constant price_rom : rom_type := (
			  0  => to_unsigned(5,8),
			  1  => to_unsigned(10,8),
			  2  => to_unsigned(15,8),
			  3  => to_unsigned(20,8),
			  4  => to_unsigned(25,8),
			  5  => to_unsigned(30,8),
			  6  => to_unsigned(35,8),
			  7  => to_unsigned(40,8),
			  8  => to_unsigned(45,8),
			  9  => to_unsigned(50,8),
			  10 => to_unsigned(55,8),
			  11 => to_unsigned(60,8),
			  12 => to_unsigned(65,8),
			  13 => to_unsigned(70,8),
			  14 => to_unsigned(75,8),
			  15 => to_unsigned(80,8)
		 );
	begin
		 process(sw)
			  variable idx : integer;
		 begin
			  idx := to_integer(unsigned(sw));
			  prod_out   <= unsigned(sw);
			  precio_out <= price_rom(idx);
		 end process;
	end rtl;
