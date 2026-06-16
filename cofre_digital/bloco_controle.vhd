library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bloco_controle is
    port (
        clk         : in  STD_LOGIC;
        vs          : in  STD_LOGIC;
        sc          : in  STD_LOGIC;
        ctm         : in  STD_LOGIC;
        fim_9s      : in  STD_LOGIC;
        load_senha  : out STD_LOGIC;
        clear_senha : out STD_LOGIC;
        load_tent   : out STD_LOGIC;
        clear_tent  : out STD_LOGIC;
        load_temp   : out STD_LOGIC;
        clear_temp  : out STD_LOGIC;
        lb          : out STD_LOGIC;
        bq          : out STD_LOGIC;
        pcs         : out STD_LOGIC
    );
end entity bloco_controle;

architecture Gates of bloco_controle is
    signal s2, s1, s0 : STD_LOGIC := '0';   -- estado atual
    signal n2, n1, n0 : STD_LOGIC;          -- próximo estado
begin
    -- Expressões do próximo estado 
    n2 <= (((NOT s2) AND s1 AND (NOT s0)) AND (((NOT vs) AND (NOT sc) AND (NOT ctm)) OR (vs AND (NOT sc)) OR (vs AND ctm))) OR ((s2 AND (NOT s1) AND (NOT s0)) AND (vs OR (NOT fim_9s)));

    n1 <= ((NOT s2) AND vs AND s0) OR (((NOT s2) AND s1 AND (NOT s0)) AND (sc AND (NOT ctm))) OR (((NOT s2) AND s1 AND (NOT s0)) AND ((NOT vs) AND (NOT sc) AND ctm));

    n0 <= ((NOT s2) AND (NOT s1) AND (NOT s0)) OR ((NOT s2) AND s1 AND ((NOT vs) OR sc));

    -- Registrador de estado
    P_REG : process(clk)
    begin
        if rising_edge(clk) then
            s2 <= n2;
            s1 <= n1;
            s0 <= n0;
        end if;
    end process;

    -- Sinais de saida 
    lb          <= (NOT s2) AND s1 AND s0;
    bq          <= s2 AND (NOT s1) AND (NOT s0);
    pcs         <= (NOT s2) AND ((NOT s1) OR (NOT s0));

    -- Sinais de controle do datapath
    load_senha  <= (NOT s2) AND (NOT s1) AND s0;
    clear_senha <= (NOT s2) AND (NOT s1) AND (NOT s0);
    load_tent   <= (NOT s2) AND s1 AND (NOT s0);
    clear_tent  <= (NOT s2) AND (NOT s1) AND (NOT s0);
    load_temp   <= s2 AND (NOT s1) AND (NOT s0);
    clear_temp  <= (NOT s2) AND (NOT s1) AND (NOT s0);

end architecture Gates;