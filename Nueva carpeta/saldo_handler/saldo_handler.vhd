library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity saldo_handler is
    port(
        clk         : in  std_logic;
        reset       : in  std_logic;
        saldo_in    : in  unsigned(7 downto 0);
        cambio_in   : in  unsigned(7 downto 0);
        show_cambio : in  std_logic;
        refresh_display : in std_logic;  -- Nueva: SW(8) para forzar mostrar saldo
        saldo_units : out unsigned(3 downto 0);
        saldo_tens  : out unsigned(3 downto 0)
    );
end entity;

architecture rtl of saldo_handler is
    signal mostrar_cambio : std_logic := '0';
    signal value : unsigned(7 downto 0);
begin
    process(clk, reset)
        variable v : integer;
    begin
        if reset='1' then
            mostrar_cambio <= '0';
        elsif rising_edge(clk) then
            -- Si show_cambio se activa, mostrar cambio
            if show_cambio='1' then
                mostrar_cambio <= '1';
            end if;
            
            -- Si show_cambio se desactiva o se presiona refresh, volver a saldo
            if show_cambio='0' or refresh_display='1' then
                mostrar_cambio <= '0';
            end if;
        end if;
    end process;
    
    -- Seleccionar qué mostrar
    value <= cambio_in when mostrar_cambio='1' else saldo_in;
    
    -- Convertir a BCD
    process(value)
        variable v : integer;
    begin
        v := to_integer(value);
        if v < 0 then v := 0; end if;
        if v > 95 then v := 95; end if;
        saldo_units <= to_unsigned(v mod 10, 4);
        saldo_tens  <= to_unsigned((v/10) mod 10, 4);
    end process;
end rtl;