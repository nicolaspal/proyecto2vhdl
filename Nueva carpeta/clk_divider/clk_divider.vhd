library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity clk_divider is
    port(
        clk      : in  std_logic;
        reset    : in  std_logic;
        tick_1s  : out std_logic
    );
end entity;

architecture rtl of clk_divider is
    constant MAX_COUNT : integer := 50000000 - 1; -- 50MHz / 1Hz
    signal counter     : integer range 0 to MAX_COUNT := 0;
    signal tick_reg    : std_logic := '0';
begin
    process(clk, reset)
    begin
        if reset='1' then
            counter <= 0;
            tick_reg <= '0';
        elsif rising_edge(clk) then
            if counter = MAX_COUNT then
                counter <= 0;
                tick_reg <= '1';
            else
                counter <= counter + 1;
                tick_reg <= '0';
            end if;
        end if;
    end process;

    tick_1s <= tick_reg;
end rtl;
