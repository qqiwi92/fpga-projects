library IEEE;
use IEEE.std_logic_1164.all;

entity tb_trs is
end entity;

architecture sim of tb_trs is
    signal T   : std_logic := '0';  
    signal S   : std_logic := '1';  -- акт 0
    signal R   : std_logic := '1';  -- акт 0
    signal Q   : std_logic;
    signal QN  : std_logic;

    constant T_PERIOD : time := 20 ns;

begin
    uut: entity work.trs
        port map (T => T, S => S, R => R, Q => Q, QN => QN);

    T <= not T after T_PERIOD/2;

    process
    begin
        S <= '1';
        R <= '1';
        wait for 30 ns;

        R <= '0';
        wait for 15 ns;
        R <= '1';
        wait for 25 ns;
        S <= '0';
        wait for 15 ns;
        S <= '1';
        wait for 25 ns;

        wait for 80 ns;

        S <= '0';
        R <= '0';
        wait for 20 ns;
        S <= '1';
        R <= '1';
        wait for 30 ns;

        wait for 60 ns;

        report "TRS Trigger Test Completed!" severity note;
        wait;
    end process;

end architecture;