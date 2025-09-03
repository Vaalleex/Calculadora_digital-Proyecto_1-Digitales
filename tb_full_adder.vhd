LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY tb_full_adder IS
END ENTITY tb_full_adder;

ARCHITECTURE behavior OF tb_full_adder IS
    -- Parámetro de prueba
    CONSTANT N : INTEGER := 6;

    -- Señales del testbench (diferentes a las del DUT)
    SIGNAL tb_A, tb_B : STD_LOGIC_VECTOR(N-1 DOWNTO 0);
    SIGNAL tb_Cin     : STD_LOGIC;
    SIGNAL tb_S       : STD_LOGIC_VECTOR(N-1 DOWNTO 0);
    SIGNAL tb_Cout    : STD_LOGIC;
BEGIN
    -- Instancia del DUT (Design Under Test)
    DUT: ENTITY work.full_adder
        GENERIC MAP (
            n_bits => N
        )
        PORT MAP (
            A_SUM => tb_A,
            B_SUM => tb_B,
            C_SUM => tb_Cin,
            S_SUM => tb_S,
            C_OUT => tb_Cout
        );

    -- Estímulos
    stim_proc: PROCESS
    BEGIN
        -- Caso 1: 0 + 0 + 0
        tb_A   <= "000011"; 
        tb_B   <= "000011"; 
        tb_Cin <= '0';
        WAIT FOR 20 ns;

        -- Caso 2: 5 + 3 + 0 = 8
        tb_A   <= "010111"; -- 5
        tb_B   <= "001100"; -- 3
        tb_Cin <= '0';
        WAIT FOR 20 ns;

        -- Caso 3: 7 + 8 + 0 = 15
        tb_A   <= "011100"; -- 7
        tb_B   <= "100000"; -- 8
        tb_Cin <= '0';
        WAIT FOR 20 ns;

        -- Caso 4: 15 + 1 + 0 = 16 (carry out)
        tb_A   <= "111001"; -- 15
        tb_B   <= "000111"; -- 1
        tb_Cin <= '0';
        WAIT FOR 20 ns;

        -- Caso 5: 10 + 5 + 1 = 16 (carry out)
        tb_A   <= "101011"; -- 10
        tb_B   <= "010111"; -- 5
        tb_Cin <= '0';
        WAIT FOR 20 ns;

        -- Finalizar simulación
        WAIT;
    END PROCESS stim_proc;
END ARCHITECTURE behavior;
