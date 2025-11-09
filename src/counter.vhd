library IEEE;
use IEEE.std_logic_1164.all;

entity counter is
    port (
        clk: in std_logic;
        q: out std_logic;
        qn: out std_logic
    );
    
end entity;

architecture behav of counter is
    signal q_int: std_logic := '0';
begin
    process (clk)
    begin
        if clk = '1' then
            if q_int = '1' then
                q_int <= '0';
            else
                q_int <= '1';
            end if;
        end  if;
    end process;
    
    q <= q_int;
    qn <= not q_int;
end architecture;