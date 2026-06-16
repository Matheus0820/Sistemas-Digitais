library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity registrador_2bits is
    port ( clk: in STD_LOGIC;
           rst: in  STD_LOGIC;
           load: in  STD_LOGIC;
           d: in  STD_LOGIC_VECTOR (1 downto 0);
           q: out  STD_LOGIC_VECTOR (1 downto 0));
end entity registrador_2bits;

architecture Behavioral of registrador_2bits is
begin
    process(clk, rst)
    begin
        if rst = '1' then
            q <= (others => '0'); -- Reseta o registrador para 00
        elsif rising_edge(clk) and load = '1' then
            q <= d; -- Armazena o valor de entrada d no registrador q
        end if;
    end process;
end architecture Behavioral;