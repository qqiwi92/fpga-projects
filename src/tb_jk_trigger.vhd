library IEEE;
use IEEE.std_logic_1164.all;

entity tb_jk_trigger is
end entity;

architecture sim of tb_jk_trigger is
   -- Сигналы
   signal j, k, r, s : std_logic := '1';  -- По умолчанию: неактивные (активный 0)
   signal q, qn      : std_logic;

   -- Период теста
   constant PERIOD : time := 10 ns;

begin
   -- UUT = Unit Under Test
   UUT: entity work.jk_trigger
      port map (
         j  => j,
         k  => k,
         r  => r,
         s  => s,
         q  => q,
         qn => qn
      );

   -- Генерация стимулов
   stimulus: process
   begin
      -- 1. Инициализация (r=s=1, j=k=0)
      j <= '0'; k <= '0'; r <= '1'; s <= '1';
      wait for PERIOD;

      -- 2. Async Reset (r=0)
      r <= '0'; wait for PERIOD;
      r <= '1'; wait for PERIOD;

      -- 3. Async Set (s=0)
      s <= '0'; wait for PERIOD;
      s <= '1'; wait for PERIOD;

      -- 4. Set (j=1, k=0)
      j <= '1'; k <= '0'; wait for PERIOD;

      -- 5. Reset (j=0, k=1)
      j <= '0'; k <= '1'; wait for PERIOD;

      -- 6. Hold (j=0, k=0)
      j <= '0'; k <= '0'; wait for PERIOD;

      -- 7. Toggle (j=1, k=1) — 3 раза
      j <= '1'; k <= '1'; wait for PERIOD;  -- Q: 0 → 1
      wait for PERIOD;                     -- Q: 1 → 0
      wait for PERIOD;                     -- Q: 0 → 1

      -- 8. Запрет (r=0 и s=0 — недопустимо, но проверим)
      r <= '0'; s <= '0'; wait for PERIOD;
      r <= '1'; s <= '1'; wait for PERIOD;

      report "Simulation finished!" severity note;
      wait;
   end process;
end architecture;