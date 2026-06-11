library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity comparador_4bits is
    port (
        entrada : in  STD_LOGIC_VECTOR (3 downto 0);
        fim_9s : out  STD_LOGIC;
    );
end entity comparador_4bits;

architecture Behavioral of comparador_4bits is
begin
    fim_9s <= '1' when entrada = "0000" else '0'; -- Sinal de fim de 9s é '1' se a entrada for igual a 0000, caso contrário '0'
end architecture Behavioral;