library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity coin_counter is
    port(
        clk       : in  std_logic;
        reset     : in  std_logic;
        coin5     : in  std_logic;
        coin10    : in  std_logic;
        clear_after_buy : in std_logic;  -- Nueva: resetea tras compra
        saldo_out : out unsigned(7 downto 0)
    );
end entity;

architecture rtl of coin_counter is
    signal saldo_reg : unsigned(7 downto 0) := (others => '0');
    signal clear_prev : std_logic := '0';
begin
    process(clk, reset)
    begin
        if reset='1' then
            saldo_reg <= (others => '0');
            clear_prev <= '0';
        elsif rising_edge(clk) then
            -- Detectar flanco de subida de clear_after_buy (inicio de compra)
            clear_prev <= clear_after_buy;
            
            if clear_after_buy='1' and clear_prev='0' then
                -- Resetear saldo cuando se confirma compra
                saldo_reg <= (others => '0');
            elsif coin5='1' and saldo_reg <= 90 then
                saldo_reg <= saldo_reg + 5;
            elsif coin10='1' and saldo_reg <= 85 then
                saldo_reg <= saldo_reg + 10;
            end if;
        end if;
    end process;
    saldo_out <= saldo_reg;
end rtl;