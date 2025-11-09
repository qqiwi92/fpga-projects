library IEEE;
use IEEE.std_logic_1164.all;

entity tb_jk_trigger is
end entity;

architecture sim of tb_jk_trigger is
    -- Сигналы
    signal clk : std_logic := '0';
    signal rst : std_logic := '1';
    signal r   : std_logic := '0';
    signal s   : std_logic := '0';
    signal q   : std_logic;
    signal qn  : std_logic;

    -- Такт
    constant CLK_PERIOD : time := 10 ns;

begin
    -- Подключаем схему
    uut: entity work.jk_trigger
        port map (clk => clk, rst => rst, r => r, s => s, q => q, qn => qn);

    -- Генерация тактового сигнала
    clk <= not clk after CLK_PERIOD/2;

    -- Стимулы
    process
    begin
        -- 1. Сброс
        rst <= '1';
        r   <= '0';
        s   <= '0';
        wait for 20 ns;

        -- 2. Снимаем сброс
        rst <= '0';
        wait for 20 ns;

        -- 3. S = 1 → Q = 1
        s <= '1';
        wait for 30 ns;
        s <= '0';

        -- 4. R = 1 → Q = 0
        r <= '1';
        wait for 30 ns;
        r <= '0';

        -- 5. S = 1 и R = 1 → X (запрещено)
        s <= '1';
        r <= '1';
        wait for 30 ns;
        s <= '0';
        r <= '0';

        -- 6. Сохранение состояния
        wait for 50 ns;

        -- 7. Завершение
        report "JK Trigger Test Completed!" severity note;
        wait;
    end process;
end architecture;