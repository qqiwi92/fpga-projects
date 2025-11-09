library IEEE;
use IEEE.std_logic_1164.all;

entity trs is
    port (
        T  : in  std_logic;  
        S  : in  std_logic; -- акт 0 
        R  : in  std_logic; -- акт 0  
        Q  : out std_logic;
        QN : out std_logic
    );
end entity;

architecture behav of trs is
    signal q_int : std_logic := '0';
begin
    process (T, S, R)
    begin
        if S = '0' then
            q_int <= '1';
        elsif R = '0' then
            q_int <= '0';
        elsif rising_edge(T) then
            q_int <= not q_int;  
        end if;
    end process;

    Q  <= q_int;
    QN <= not q_int;
end architecture;