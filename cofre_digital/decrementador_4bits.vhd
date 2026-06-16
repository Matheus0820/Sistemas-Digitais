library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity decrementador_4bits is
    port (
        entrada : in  STD_LOGIC_VECTOR (3 downto 0);
        saida : out  STD_LOGIC_VECTOR (3 downto 0)
    );

end entity decrementador_4bits;

architecture Behavioral of decrementador_4bits is
begin
    saida <= std_logic_vector(unsigned(entrada) - 1); -- Decrementa a entrada em 1 e converte de volta para STD_LOGIC_VECTOR
end architecture Behavioral;