LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;  -- por si quieres usar conversiones

ENTITY tb_separador_digitos IS
END ENTITY;

ARCHITECTURE behavior OF tb_separador_digitos IS

    -- Señales para conectar con el DUT
    SIGNAL N_tb        : std_logic_vector(6 downto 0);
    SIGNAL DECENAS_tb  : std_logic_vector(3 downto 0);
    SIGNAL UNIDADES_tb : std_logic_vector(3 downto 0);

BEGIN

    -- Instanciación del DUT
    DUT: ENTITY work.digit_separator
        PORT MAP (
            N        => N_tb,
            DECENAS  => DECENAS_tb,
            UNIDADES => UNIDADES_tb
        );

    -- Proceso de estimulación
    stim_proc: PROCESS
    BEGIN

        -- Primer valor
        N_tb <= "0000011"; -- 3 decimal
        WAIT FOR 10 ns;

        -- Segundo valor
        N_tb <= "0001010"; -- 10 decimal
        WAIT FOR 10 ns;

        -- Tercer valor
        N_tb <= "0100101"; -- 37 decimal
        WAIT FOR 10 ns;

        -- Cuarto valor
        N_tb <= "0110010"; -- 50 decimal
        WAIT FOR 10 ns;

        -- Quinto valor
        N_tb <= "0111111"; -- 63 decimal
        WAIT FOR 10 ns;

        -- Finalizar simulación
        WAIT;
    END PROCESS;

END ARCHITECTURE behavior;
