library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity comparador_6bits is
    port (
        a : in  STD_LOGIC_VECTOR (5 downto 0);
        b : in  STD_LOGIC_VECTOR (5 downto 0);
        igual : out  STD_LOGIC;
        maior : out  STD_LOGIC;
        menor : out  STD_LOGIC
    );
end entity comparador_6bits;

architecture Behavioral of comparador_6bits is
begin
    igual <= '1' when a = b else '0'; -- Sinal de igual é '1' se a e b forem iguais, caso contrário '0'
    maior <= '1' when a > b else '0'; -- Sinal de maior é '1' se a for maior que b, caso contrário '0'
    menor <= '1' when a < b else '0'; -- Sinal de menor é '1' se a for menor que b, caso contrário '0'
end architecture Behavioral;