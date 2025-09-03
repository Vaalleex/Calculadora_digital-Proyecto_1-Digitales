LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY tb_multiplicador IS
END ENTITY;

ARCHITECTURE behavior OF tb_multiplicador IS

   
    SIGNAL a_senal, b_senal : STD_LOGIC_VECTOR(3 DOWNTO 0);


    SIGNAL producto : STD_LOGIC_VECTOR(6 DOWNTO 0);

BEGIN


    mult: ENTITY work.multiplicador
        PORT MAP(
            A => a_senal,
            B => b_senal,
            P => producto
        );

    x1: PROCESS
    BEGIN
        
        a_senal <= "0000";
        b_senal <= "0000";
        WAIT FOR 10 ns;

        a_senal <= "0001"; b_senal <= "0010";  -- 1*2 = 2
        WAIT FOR 10 ns;

        a_senal <= "0011"; b_senal <= "0011";  -- 3*3 = 9
        WAIT FOR 10 ns;

        a_senal <= "1001"; b_senal <= "1001";  -- 9*9 = 81
        WAIT FOR 10 ns;

        a_senal <= "0101"; b_senal <= "0011";  -- 5*3 = 15
        WAIT FOR 10 ns;

        a_senal <= "0110"; b_senal <= "0011";  -- 6*3 = 18
        WAIT FOR 10 ns;


        WAIT;
    END PROCESS;

END ARCHITECTURE;

