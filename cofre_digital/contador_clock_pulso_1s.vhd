library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity contador_clock_pulso_1s is
    Port ( clk : in  STD_LOGIC;
           clear : in  STD_LOGIC;
           clk_1s : out  STD_LOGIC
           );
end contador_clock_pulso_1s;

architecture Behavioral of contador_clock_pulso_1s is
    constant MAX_COUNT: integer := 49999999; -- Número de ciclos para gerar um pulso de 1 segundo (assumindo clock de 50 MHz)
    signal contador: unsigned(25 downto 0) := (others => '0'); -- Contador de 26 bits para contar até MAX_COUNT
    signal clk_internal: STD_LOGIC := '0'; -- Sinal interno para o clock
begin
    process(clk, clear)
    begin
        if clear = '1' then
            contador <= (others => '0'); -- Reseta o contador
            clk_internal <= '0'; -- Reseta o sinal de saída
        elsif rising_edge(clk) then
            if contador < MAX_COUNT then
                contador <= contador + 1; -- Incrementa o contador
                clk_internal <= '0'; -- Mantém o sinal de saída baixo
            else
                contador <= (others => '0'); -- Reseta o contador
                clk_internal <= '1'; -- Gera um pulso de 1 segundo
            end if;
        end if;
    end process;
    clk_1s <= clk_internal;

end architecture Behavioral;