library IEEE;
use IEEE.std_logic_1164.all;

entity tb_counter is
end entity;

architecture sim of tb_counter is 
    signal clk: std_logic := '0';
    signal q   : std_logic;
    signal qn  : std_logic;
    
    constant CLK_PERIOD: time := 10 ns;
begin
    uut: entity work.counter
        port map(clk=>clk, q=>q, qn=>qn);
        
    clk <= not clk after CLK_PERIOD /2;
    
    process 
    begin
        report "counter test ended" severity note;
        wait;
    end process;

end architecture;
