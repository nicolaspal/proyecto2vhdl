library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity top_vending is
    port (
        CLOCK_50  : in  std_logic;
        SW        : in  std_logic_vector(9 downto 0);
        KEY       : in  std_logic_vector(2 downto 0);
        HEX0,HEX1,HEX2,HEX3 : out std_logic_vector(6 downto 0);
        LEDG      : out std_logic_vector(9 downto 0);
        GPIO_0    : out std_logic;  -- Buzzer para sin stock
        GPIO_1    : out std_logic;  -- Servo producto 0
        GPIO_2    : out std_logic   -- Servo producto 9
    );
end entity;

architecture rtl of top_vending is
    signal saldo_bin, cambio_bin, precio_bin : unsigned(7 downto 0);
    signal prod_bin   : unsigned(3 downto 0);
    signal stock_bin  : unsigned(3 downto 0);

    signal saldo_units, saldo_tens : unsigned(3 downto 0);
    signal prod_units, prod_tens   : unsigned(3 downto 0);

    signal coin5_pulse, coin10_pulse, buy_pulse : std_logic;
    signal key_sync, key_prev : std_logic_vector(2 downto 0) := (others => '1');

    signal tick_1s      : std_logic;
    signal show_cambio  : std_logic;
    signal refresh_display : std_logic;  -- SW(8) para refrescar display

    signal led_disp_sig  : std_logic;
    signal ready_sig     : std_logic;
    signal buzzer_sig    : std_logic;  -- Nueva señal para buzzer
    
    signal servo0_sig    : std_logic;  -- Control servo producto 0
    signal servo9_sig    : std_logic;  -- Control servo producto 9
    signal dispense_prod0 : std_logic; -- Señal de dispensado prod 0
    signal dispense_prod9 : std_logic; -- Señal de dispensado prod 9

begin
    ----------------------------------------------------------------
    -- Sincronizador de botones
    ----------------------------------------------------------------
    process(CLOCK_50, SW(9))
    begin
        if SW(9)='1' then
            key_prev <= (others=>'1');
            key_sync <= (others=>'1');
        elsif rising_edge(CLOCK_50) then
            key_prev <= key_sync;
            key_sync <= KEY;
        end if;
    end process;

    coin5_pulse <= '1' when (key_prev(0)='1' and key_sync(0)='0') else '0';
    coin10_pulse <= '1' when (key_prev(1)='1' and key_sync(1)='0') else '0';
    buy_pulse <= '1' when (key_prev(2)='1' and key_sync(2)='0') else '0';
    
    -- SW(8) para refrescar display (volver a mostrar saldo)
    refresh_display <= SW(8);

    ----------------------------------------------------------------
    -- Divisor de reloj a 1 Hz
    ----------------------------------------------------------------
    clkdiv: entity work.clk_divider
        port map(
            clk => CLOCK_50,
            reset => SW(9),
            tick_1s => tick_1s
        );

    ----------------------------------------------------------------
    -- Contador de monedas (ahora resetea saldo después de compra)
    ----------------------------------------------------------------
    coins: entity work.coin_counter
        port map(
            clk => CLOCK_50, 
            reset => SW(9),
            coin5 => coin5_pulse, 
            coin10 => coin10_pulse,
            clear_after_buy => show_cambio,  -- nueva señal
            saldo_out => saldo_bin
        );

    ----------------------------------------------------------------
    -- Selector de producto
    ----------------------------------------------------------------
    selector: entity work.product_selector
        port map(sw => SW(3 downto 0), precio_out => precio_bin, prod_out => prod_bin);

    ----------------------------------------------------------------
    -- Stock manager (con señal de buzzer y dispensado por producto)
    ----------------------------------------------------------------
    stocker: entity work.stock_manager
        port map(
            clk => CLOCK_50,
            reset => SW(9),
            tick_1s => tick_1s,
            prod_sel => prod_bin,
            saldo_in => saldo_bin,
            precio_in => precio_bin,
            buy_btn => buy_pulse,
            stock_out => stock_bin,
            cambio_out => cambio_bin,
            led_disp => led_disp_sig,
            ready => ready_sig,
            show_cambio => show_cambio,
            buzzer_no_stock => buzzer_sig,
            dispense_prod0 => dispense_prod0,  -- Nueva señal
            dispense_prod9 => dispense_prod9   -- Nueva señal
        );

    ----------------------------------------------------------------
    -- Manejador de saldo y cambio (ahora con refresh)
    ----------------------------------------------------------------
    saldo_sel: entity work.saldo_handler
        port map(
            clk => CLOCK_50,
            reset => SW(9),
            saldo_in => saldo_bin,
            cambio_in => cambio_bin,
            show_cambio => show_cambio,
            refresh_display => refresh_display,  -- nueva señal
            saldo_units => saldo_units,
            saldo_tens => saldo_tens
        );

    ----------------------------------------------------------------
    -- Generadores PWM para servos
    -- Se activan SOLO cuando se completa la compra de prod 0 o 9
    ----------------------------------------------------------------
    servo0_ctrl: entity work.servo_controller
        port map(
            clk => CLOCK_50,
            reset => SW(9),
            enable => dispense_prod0,  -- Solo por compra
            servo_pwm => servo0_sig
        );
    
    servo9_ctrl: entity work.servo_controller
        port map(
            clk => CLOCK_50,
            reset => SW(9),
            enable => dispense_prod9,  -- Solo por compra
            servo_pwm => servo9_sig
        );

    ----------------------------------------------------------------
    -- Conversión del número de producto a BCD
    ----------------------------------------------------------------
    process(prod_bin)
        variable p : integer;
    begin
        p := to_integer(prod_bin);
        prod_units <= to_unsigned(p mod 10, 4);
        prod_tens  <= to_unsigned((p/10) mod 10, 4);
    end process;

    ----------------------------------------------------------------
    -- Decodificadores 7 segmentos
    ----------------------------------------------------------------
    dec0: entity work.seven_seg_decoder port map(bin_in => saldo_units, seg_out => HEX0);
    dec1: entity work.seven_seg_decoder port map(bin_in => saldo_tens,  seg_out => HEX1);
    dec2: entity work.seven_seg_decoder port map(bin_in => prod_units,  seg_out => HEX2);
    dec3: entity work.seven_seg_decoder port map(bin_in => prod_tens,   seg_out => HEX3);

    ----------------------------------------------------------------
    -- LEDG: diagnóstico y operación
    -- LEDG(0) = buzzer_sig       (sin stock)
    -- LEDG(1) = led_disp_sig     (dispensado después de 30s)
    -- LEDG(2) = ready_sig        (listo para comprar)
    -- LEDG(3) = tick_1s          (1 Hz pulse - heartbeat)
    -- LEDG(4) = show_cambio      (mostrando cambio 2s)
    -- LEDG(5) = buy_pulse        (pulso de compra)
    -- LEDG(9..6) = stock_bin[3..0] (stock en binario)
    --
    -- Stock en binario (LEDG 9,8,7,6):
    -- 0011 (3) = LEDG(7,6) encendidos
    -- 0010 (2) = solo LEDG(7) encendido
    -- 0001 (1) = solo LEDG(6) encendido
    -- 0000 (0) = todos apagados + LEDG(0) enciende
    ----------------------------------------------------------------
    LEDG(0) <= buzzer_sig;
    LEDG(1) <= led_disp_sig;
    LEDG(2) <= ready_sig;
    LEDG(3) <= tick_1s;
    LEDG(4) <= show_cambio;
    LEDG(5) <= buy_pulse;
    LEDG(6) <= stock_bin(0);  -- Bit 0 del stock (LSB)
    LEDG(7) <= stock_bin(1);  -- Bit 1 del stock
    LEDG(8) <= stock_bin(2);  -- Bit 2 del stock
    LEDG(9) <= stock_bin(3);  -- Bit 3 del stock (MSB)
    
    -- Salida del buzzer al pin físico AB16
    GPIO_0 <= buzzer_sig;
    
    -- Salidas de servos
    GPIO_1 <= servo0_sig;  -- Servo producto 0
    GPIO_2 <= servo9_sig;  -- Servo producto 9
    
end rtl;