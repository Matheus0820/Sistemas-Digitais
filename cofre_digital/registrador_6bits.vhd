library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity registrador_6bits is
    Port ( clk : in  STD_LOGIC;
           rst : in  STD_LOGIC;
           load : in  STD_LOGIC;
           d : in  STD_LOGIC_VECTOR (5 downto 0);
           q : out  STD_LOGIC_VECTOR (5 downto 0));
end entity registrador_6bits;

architecture Behavioral of registrador_6bits is
begin
    process(clk, rst)
    begin
        if rst = '1' then
            q <= (others => '0'); -- Reseta o registrador para 000000
        elsif rising_edge(clk) and load = '1' then
            q <= d; -- Armazena o valor de entrada d no registrador q
        end if;
    end process;
end architecture Behavioral;