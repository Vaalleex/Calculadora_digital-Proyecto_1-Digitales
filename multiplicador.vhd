LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY multiplicador IS
    PORT (
        A, B : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
        P    : OUT STD_LOGIC_VECTOR(6 DOWNTO 0) 
    );
END ENTITY;

ARCHITECTURE structural OF multiplicador IS


    SIGNAL pp0, pp1, pp2, pp3 : STD_LOGIC_VECTOR(3 DOWNTO 0);


    SIGNAL row0, row1, row2, row3 : STD_LOGIC_VECTOR(6 DOWNTO 0);


    SIGNAL sum1, sum2, sum3 : STD_LOGIC_VECTOR(6 DOWNTO 0);

BEGIN

 --ands
    g_pp0: for i in 0 to 3 generate
        pp0(i) <= A(i) AND B(0);
    end generate;

    g_pp1: for i in 0 to 3 generate
        pp1(i) <= A(i) AND B(1);
    end generate;

    g_pp2: for i in 0 to 3 generate
        pp2(i) <= A(i) AND B(2);
    end generate;

    g_pp3: for i in 0 to 3 generate
        pp3(i) <= A(i) AND B(3);
    end generate;

 --Desplazamiento(si se escribe asi??) de los ands
    row0 <= "000"&pp0;         
    row1 <= "00" & pp1 & '0';    
    row2 <= '0' & pp2 & "00";    
    row3 <=  pp3 & "000";         
  --sumas finales
    FA1: entity work.full_adder
        generic map(n_bits => 7)
        port map(
            A_SUM => row0,
            B_SUM => row1,
            C_SUM => '0',
            S_SUM => sum1,
            C_OUT => open
        );

    FA2: entity work.full_adder
        generic map(n_bits => 7)
        port map(
            A_SUM => sum1,
            B_SUM => row2,
            C_SUM => '0',
            S_SUM => sum2,
            C_OUT => open
        );

    FA3: entity work.full_adder
        generic map(n_bits => 7)
        port map(
            A_SUM => sum2,
            B_SUM => row3,
            C_SUM => '0',
            S_SUM => P,
            C_OUT => open
        );

END ARCHITECTURE;


