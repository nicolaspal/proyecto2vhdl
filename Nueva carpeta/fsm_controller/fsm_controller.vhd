library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity fsm_controller is
    port(
        clk         : in  std_logic;
        reset       : in  std_logic;
        tick_1s     : in  std_logic;
        buy_btn     : in  std_logic;
        saldo_in    : in  unsigned(7 downto 0);
        precio_in   : in  unsigned(7 downto 0);
        stock_in    : in  unsigned(3 downto 0);
        cambio_out  : out unsigned(7 downto 0);
        led_alert   : out std_logic;
        led_disp    : out std_logic;
        ready       : out std_logic;
        show_cambio : out std_logic
    );
end entity;

architecture rtl of fsm_controller is
    type state_type is (IDLE, CHECK_BAL, DISPENSE, WAIT_30S, SHOW_CHANGE);
    signal state : state_type := IDLE;

    signal cambio_reg : unsigned(7 downto 0) := (others=>'0');
    signal timer_30s  : integer range 0 to 30 := 0;
begin
    process(clk, reset)
    begin
        if reset='1' then
            state <= IDLE;
            cambio_reg <= (others=>'0');
            timer_30s <= 0;
        elsif rising_edge(clk) then
            case state is
                when IDLE =>
                    if buy_btn='1' then
                        state <= CHECK_BAL;
                    end if;

                when CHECK_BAL =>
                    if saldo_in >= precio_in and stock_in > 0 then
                        cambio_reg <= saldo_in - precio_in;
                        timer_30s <= 30;
                        state <= DISPENSE;
                    else
                        state <= IDLE;
                    end if;

                when DISPENSE =>
                    state <= WAIT_30S;

                when WAIT_30S =>
                    if tick_1s='1' then
                        if timer_30s > 0 then
                            timer_30s <= timer_30s - 1;
                        end if;
                        if timer_30s = 1 then
                            state <= SHOW_CHANGE;
                        end if;
                    end if;

                when SHOW_CHANGE =>
                    state <= IDLE;
            end case;
        end if;
    end process;

    cambio_out <= cambio_reg;

    led_alert  <= '1' when stock_in = 0 else '0';
    led_disp   <= '1' when state = WAIT_30S else '0';
    ready      <= '1' when (saldo_in >= precio_in and stock_in > 0) else '0';
    show_cambio <= '1' when state = SHOW_CHANGE else '0';
end rtl;
