library IEEE;
use IEEE.std_logic_1164.all;

entity jk_trigger is
   port (
   j : in  std_logic;
   k: in std_logic;
   r:  in  std_logic;
   s : in std_logic;
   q    : out std_logic;
   qn   : out std_logic
    );
end entity;

architecture behavioral of jk_trigger is
    signal q_int : std_logic := '0';
begin
    process (r, s, j, k)
    begin
        if r = '0' then
            q_int <= '0';
        elsif s = '0' then
            q_int <= '1';
        elsif j = '1' and k = '1' then
            q_int <= not q_int;
        elsif j = '1' then
            q_int <= '1';
        elsif k = '1' then
            q_int <= '0';
        end if;
    end process;

    q  <= q_int;
    qn <= not q_int;
end architecture;
