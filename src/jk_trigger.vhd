library IEEE;
use IEEE.std_logic_1164.all;

entity jk_trigger is
    port (
        clk : in  std_logic;        
        rst : in  std_logic;        
        r   : in  std_logic;        
        s   : in  std_logic;        
        q   : out std_logic;        
        qn  : out std_logic         
    );
end entity;

architecture behavioral of jk_trigger is
    signal q_int : std_logic := '0';
begin
    process (clk, rst)
    begin
        if rst = '1' then
            q_int <= '0';
        elsif rising_edge(clk) then
            if r = '1' and s = '1' then
                -- Запрещённое состояние — можно игнорировать или задать X
                q_int <= 'X';  -- Показать неопределённость
            elsif r = '1' then
                q_int <= '0';
            elsif s = '1' then
                q_int <= '1';
            end if;
        end if;
    end process;

    q  <= q_int;
    qn <= not q_int;
end architecture;