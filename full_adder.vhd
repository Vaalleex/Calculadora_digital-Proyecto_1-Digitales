library ieee;
use ieee.std_logic_1164.all;

entity full_adder is
    generic (
        n_bits : integer := 4
    );
    port (
        A_SUM, B_SUM : in std_logic_vector(n_bits - 1 downto 0);
        C_SUM        : in std_logic;
        S_SUM        : out std_logic_vector(n_bits - 1 downto 0);
        C_OUT        : out std_logic
    );
end entity full_adder;

architecture structural of full_adder is
    signal carry : std_logic_vector(n_bits downto 0);
begin
    carry(0) <= C_SUM;

    
    gen_full_adders : for i in 0 to n_bits - 1 generate
        fa_inst : ENTITY work.sumador
            port map (
                A    => A_SUM(i),
                B    => B_SUM(i),
                Cin  => carry(i),
                S    => S_SUM(i),
                Cout => carry(i + 1)
            );
    end generate gen_full_adders;
    
    C_OUT <= carry(n_bits);
end architecture structural;