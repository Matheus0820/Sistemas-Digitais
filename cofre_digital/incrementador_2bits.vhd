library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity incrementador_2bits is
    port (
        entrada : in  STD_LOGIC_VECTOR (1 downto 0);
        saida : out  STD_LOGIC_VECTOR (1 downto 0)
    );
end entity incrementador_2bits;

architecture Behavioral of incrementador_2bits is
begin
    saida <= std_logic_vector(unsigned(entrada) + 1); -- Incrementa a entrada em 1 e converte de volta para STD_LOGIC_VECTOR
end architecture Behavioral;