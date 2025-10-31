library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity stock_manager is
    port(
        clk        : in  std_logic;
        reset      : in  std_logic;
        tick_1s    : in  std_logic;
        prod_sel   : in  unsigned(3 downto 0);
        saldo_in   : in  unsigned(7 downto 0);
        precio_in  : in  unsigned(7 downto 0);
        buy_btn    : in  std_logic;
        stock_out  : out unsigned(3 downto 0);
        cambio_out : out unsigned(7 downto 0);
        led_disp   : out std_logic;
        ready      : out std_logic;
        show_cambio: out std_logic;
        buzzer_no_stock : out std_logic;
        dispense_prod0  : out std_logic;  -- Nueva: activar servo prod 0
        dispense_prod9  : out std_logic   -- Nueva: activar servo prod 9
    );
end entity;

architecture rtl of stock_manager is
    type ram_type is array (0 to 15) of unsigned(3 downto 0);
    signal stock_ram : ram_type := (others => to_unsigned(3,4));

    signal cambio_reg      : unsigned(7 downto 0) := (others => '0');
    signal stock_actual    : unsigned(3 downto 0) := (others => '0');
    signal disp_active     : std_logic := '0';
    signal show_cambio_reg : std_logic := '0';
    signal timer_30s       : integer range 0 to 30 := 0;
    signal cambio_timer    : integer range 0 to 3 := 0;
    signal ready_reg       : std_logic := '0';
    signal buzzer_reg      : std_logic := '0';  -- Señal registrada del buzzer
    
    signal dispense0_reg   : std_logic := '0';  -- Control dispensado prod 0
    signal dispense9_reg   : std_logic := '0';  -- Control dispensado prod 9
    signal dispense_pulse_count : integer range 0 to 10 := 0;  -- Contador para pulso corto

    type state_type is (IDLE, WAITING, DISP);
    signal state : state_type := IDLE;

begin

    process(clk, reset)
        variable addr : integer;
    begin
        if reset = '1' then
            stock_ram       <= (others => to_unsigned(3,4));
            stock_actual    <= to_unsigned(3,4);
            cambio_reg      <= (others => '0');
            disp_active     <= '0';
            show_cambio_reg <= '0';
            timer_30s       <= 0;
            cambio_timer    <= 0;
            state           <= IDLE;
            ready_reg       <= '0';
            buzzer_reg      <= '0';
            dispense0_reg   <= '0';
            dispense9_reg   <= '0';
            dispense_pulse_count <= 0;

        elsif rising_edge(clk) then
            addr := to_integer(prod_sel);

            -- Leer stock actual del producto seleccionado
            stock_actual <= stock_ram(addr);
            
            -- CRÍTICO: Activar buzzer INMEDIATAMENTE si stock = 0
            -- Usar directamente stock_ram para respuesta inmediata
            if stock_ram(addr) = 0 then
                buzzer_reg <= '1';
            else
                buzzer_reg <= '0';
            end if;
            
            -- Calcular ready (puede comprar si hay saldo Y stock)
            if (saldo_in >= precio_in and stock_ram(addr) > 0) then
                ready_reg <= '1';
            else
                ready_reg <= '0';
            end if;
            
            -- Control de pulso corto para servos (apagar después de algunos ciclos)
            if dispense_pulse_count > 0 then
                dispense_pulse_count <= dispense_pulse_count - 1;
                if dispense_pulse_count = 1 then
                    dispense0_reg <= '0';
                    dispense9_reg <= '0';
                end if;
            end if;

            case state is

                when IDLE =>
                    -- Permitir compra si hay saldo, precio y stock
                    if buy_btn = '1' and saldo_in >= precio_in and stock_ram(addr) > 0 then
                        stock_ram(addr) <= stock_ram(addr) - 1;
                        cambio_reg      <= saldo_in - precio_in;
                        show_cambio_reg <= '1';
                        cambio_timer    <= 2;
                        timer_30s       <= 30;
                        disp_active     <= '0';
                        
                        -- Iniciar dispensado de servos según producto
                        dispense0_reg   <= '0';
                        dispense9_reg   <= '0';
                        
                        state           <= WAITING;
                    end if;

                when WAITING =>
                    if tick_1s = '1' then
                        -- Control de cambio (2 s)
                        if cambio_timer > 0 then
                            cambio_timer <= cambio_timer - 1;
                            if cambio_timer = 1 then
                                show_cambio_reg <= '0';  -- Vuelve a mostrar saldo
                            end if;
                        end if;

                        -- Control de 30 s
                        if timer_30s > 1 then
                            timer_30s <= timer_30s - 1;
                        elsif timer_30s = 1 then
                            -- Cuando llega a 1, decrementar a 0 y activar dispensado
                            timer_30s <= 0;
                            disp_active <= '1';  -- Enciende LED de dispensado
                            
                            -- Activar servos con PULSO CORTO según el producto comprado
                            if prod_sel = 0 then
                                dispense0_reg <= '1';
                                dispense_pulse_count <= 5;  -- Pulso de 5 ciclos de reloj
                            elsif prod_sel = 9 then
                                dispense9_reg <= '1';
                                dispense_pulse_count <= 5;  -- Pulso de 5 ciclos de reloj
                            end if;
                            
                            state <= DISP;
                        end if;
                    end if;
                    
                    -- CRÍTICO: Permitir nueva compra mientras está en WAITING
                    -- si el usuario ya agregó suficiente saldo nuevamente
                    if buy_btn = '1' and saldo_in >= precio_in and stock_ram(addr) > 0 then
                        stock_ram(addr) <= stock_ram(addr) - 1;
                        cambio_reg      <= saldo_in - precio_in;
                        show_cambio_reg <= '1';
                        cambio_timer    <= 2;
                        timer_30s       <= 30;  -- Reiniciar timer de 30s
                        disp_active     <= '0';  -- Apagar LED de dispensado
                        
                        -- Resetear servos para nueva compra
                        dispense0_reg   <= '0';
                        dispense9_reg   <= '0';
                        -- Permanecer en WAITING
                    end if;

                when DISP =>
                    -- Mantener señales de dispensado activas en estado DISP
                    -- (se apagan cuando se hace nueva compra o vuelve a WAITING)
                    
                    -- El LED de dispensado permanece encendido
                    -- Permite hacer otra compra sin necesidad de liberar el botón
                    if buy_btn = '1' and saldo_in >= precio_in and stock_ram(addr) > 0 then
                        stock_ram(addr) <= stock_ram(addr) - 1;
                        cambio_reg      <= saldo_in - precio_in;
                        show_cambio_reg <= '1';
                        cambio_timer    <= 2;
                        timer_30s       <= 30;  -- Reiniciar timer de 30s
                        disp_active     <= '0';  -- Apagar LED, vuelve a esperar
                        
                        -- Resetear servos para nueva compra
                        dispense0_reg   <= '0';
                        dispense9_reg   <= '0';
                        
                        state <= WAITING;
                    end if;

            end case;
        end if;
    end process;

    stock_out   <= stock_actual;
    cambio_out  <= cambio_reg;
    led_disp    <= disp_active;
    ready       <= ready_reg;
    show_cambio <= show_cambio_reg;
    buzzer_no_stock <= buzzer_reg;  -- Salida del buzzer
    dispense_prod0  <= dispense0_reg;  -- Control servo prod 0
    dispense_prod9  <= dispense9_reg;  -- Control servo prod 9

end rtl;