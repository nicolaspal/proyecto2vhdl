library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity servo_controller is
    port(
        clk       : in  std_logic;  -- 50 MHz
        reset     : in  std_logic;
        enable    : in  std_logic;  -- Activar movimiento
        servo_pwm : out std_logic   -- Señal PWM al servo
    );
end entity;

architecture rtl of servo_controller is
    -- Periodo PWM = 20ms (50Hz) para servos estándar
    constant PWM_PERIOD : integer := 1000000;  -- 20ms a 50MHz
    
    -- Anchos de pulso para Futaba S3003:
    -- 0.5ms (25000 counts) = 0° máximo izquierda
    -- 1.5ms (75000 counts) = 90° centro
    -- 2.5ms (125000 counts) = 180° máximo derecha
    constant PULSE_0DEG   : integer := 25000;   -- 0.5ms = 0°
    constant PULSE_90DEG  : integer := 75000;   -- 1.5ms = 90°
    constant PULSE_180DEG : integer := 125000;  -- 2.5ms = 180°
    
    signal counter      : integer range 0 to PWM_PERIOD := 0;
    signal pulse_width  : integer range 0 to PULSE_180DEG := 0;
    signal pwm_active   : std_logic := '0';  -- Control de activación PWM
    
    -- Timer para movimiento del servo (mantener 180° por 2 segundos)
    signal hold_timer   : integer range 0 to 100000000 := 0;
    
    -- Detector de flanco para enable
    signal enable_prev  : std_logic := '0';
    
    -- Estados del servo
    type servo_state_type is (OFF, MOVING_TO_180, HOLDING_180, MOVING_TO_0, HOLDING_0);
    signal servo_state : servo_state_type := OFF;
    
begin

    process(clk, reset)
    begin
        if reset = '1' then
            counter      <= 0;
            pulse_width  <= 0;
            pwm_active   <= '0';   -- PWM desactivado
            hold_timer   <= 0;
            enable_prev  <= '0';
            servo_state  <= OFF;
            
        elsif rising_edge(clk) then
            -- Guardar valor anterior de enable para detectar flancos
            enable_prev <= enable;
            
            case servo_state is
                
                -- Estado OFF: PWM completamente desactivado
                when OFF =>
                    pwm_active  <= '0';   -- Sin señal PWM
                    pulse_width <= 0;
                    
                    -- Detectar flanco de subida de enable (inicio de compra)
                    if enable = '1' and enable_prev = '0' then
                        servo_state  <= MOVING_TO_180;
                        pwm_active   <= '1';           -- Activar PWM
                        pulse_width  <= PULSE_180DEG;  -- Mover a 180°
                        hold_timer   <= 100000000;     -- Mantener 2 segundos
                    end if;
                
                -- Estado MOVING_TO_180: Moviendo a 180° completo
                when MOVING_TO_180 =>
                    pwm_active  <= '1';
                    pulse_width <= PULSE_180DEG;  -- Mantener en 180°
                    
                    if hold_timer > 0 then
                        hold_timer <= hold_timer - 1;
                    else
                        servo_state  <= HOLDING_180;
                        hold_timer   <= 50000000;  -- Esperar 1 seg en 180°
                    end if;
                
                -- Estado HOLDING_180: Mantener en 180° por 1 segundo más
                when HOLDING_180 =>
                    pwm_active  <= '1';
                    pulse_width <= PULSE_180DEG;
                    
                    if hold_timer > 0 then
                        hold_timer <= hold_timer - 1;
                    else
                        servo_state  <= MOVING_TO_0;
                        pulse_width  <= PULSE_0DEG;  -- Comenzar a volver a 0°
                        hold_timer   <= 100000000;   -- Dar tiempo para moverse (2 seg)
                    end if;
                
                -- Estado MOVING_TO_0: Volver a 0°
                when MOVING_TO_0 =>
                    pwm_active  <= '1';
                    pulse_width <= PULSE_0DEG;  -- Mantener en 0°
                    
                    if hold_timer > 0 then
                        hold_timer <= hold_timer - 1;
                    else
                        servo_state <= HOLDING_0;
                        hold_timer  <= 50000000;  -- Mantener 1 seg en 0°
                    end if;
                
                -- Estado HOLDING_0: Mantener en 0° y luego apagar
                when HOLDING_0 =>
                    pwm_active  <= '1';
                    pulse_width <= PULSE_0DEG;
                    
                    if hold_timer > 0 then
                        hold_timer <= hold_timer - 1;
                    else
                        pwm_active  <= '0';  -- APAGAR PWM completamente
                        servo_state <= OFF;
                    end if;
                    
            end case;
            
            -- Generador PWM (solo activo cuando pwm_active = '1')
            if pwm_active = '1' then
                if counter < PWM_PERIOD then
                    counter <= counter + 1;
                else
                    counter <= 0;
                end if;
            else
                counter <= 0;  -- Contador en 0 cuando está apagado
            end if;
            
        end if;
    end process;
    
    -- Salida PWM: Solo genera pulsos cuando está activo
    servo_pwm <= '1' when (pwm_active = '1' and counter < pulse_width) else '0';

end rtl;