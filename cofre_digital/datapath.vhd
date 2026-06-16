library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity datapath is
    port (
        clk : in STD_LOGIC;
        -- Dados de entrada
        senha_digitada : in STD_LOGIC_VECTOR(5 downto 0);
        -- Sinais de controle
        load_senha : in STD_LOGIC;
        clear_senha : in STD_LOGIC;
        load_tent : in STD_LOGIC;
        clear_tent : in STD_LOGIC;
        load_temp : in STD_LOGIC;
        clear_temp : in STD_LOGIC;
        -- Saidas para o controlador
        senha_correta : out STD_LOGIC;
        cont_tent_menor : out STD_LOGIC;
        fim_9s : out STD_LOGIC;
        -- Saida de dados
        dados_decoder : out STD_LOGIC_VECTOR(3 downto 0)
    );
end entity datapath;

architecture Structural of datapath is

    -- Componentes internos do Datapath
    component registrador_6bits is
        Port ( 
            clk : in  STD_LOGIC;
            rst : in  STD_LOGIC;
            load : in  STD_LOGIC;
            d : in  STD_LOGIC_VECTOR (5 downto 0);
            q : out  STD_LOGIC_VECTOR (5 downto 0)
        );
    end component;

    component registrador_4bits is
        port ( 
            clk : in  STD_LOGIC;
            rst : in  STD_LOGIC;
            load : in  STD_LOGIC;
            d : in  STD_LOGIC_VECTOR (3 downto 0);
            q : out  STD_LOGIC_VECTOR (3 downto 0)
        );
    end component;

    component registrador_2bits is
        port (
            clk: in STD_LOGIC;
            rst: in  STD_LOGIC;
            load: in  STD_LOGIC;
            d: in  STD_LOGIC_VECTOR (1 downto 0);
            q: out  STD_LOGIC_VECTOR (1 downto 0)
        );
    end component;

    component comparador_6bits is
        port ( 
            a : in  STD_LOGIC_VECTOR (5 downto 0);
            b : in  STD_LOGIC_VECTOR (5 downto 0);
            igual : out  STD_LOGIC;
            maior : out  STD_LOGIC;
            menor : out  STD_LOGIC
        );
    end component;

    component comparador_4bits is
        port (
            entrada : in  STD_LOGIC_VECTOR (3 downto 0);
            fim_9s : out  STD_LOGIC
        );
    end component;

    component comparador_2bits is
        port (
            a : in  STD_LOGIC_VECTOR (1 downto 0);
            b : in  STD_LOGIC_VECTOR (1 downto 0);
            igual : out  STD_LOGIC;
            maior : out  STD_LOGIC;
            menor : out  STD_LOGIC
        );
    end component;

    component incrementador_2bits is
        port (
            entrada : in STD_LOGIC_VECTOR (1 downto 0);
            saida : out STD_LOGIC_VECTOR (1 downto 0)
        );
    end component;

    component decrementador_4bits is
        port (
            entrada : in STD_LOGIC_VECTOR (3 downto 0);
            saida : out STD_LOGIC_VECTOR (3 downto 0)
        );
    end component;

    component contador_clock_pulso_1s is
        port (
            clk : in STD_LOGIC;
            clear : in STD_LOGIC;
            clk_1s : out STD_LOGIC
        );
    end component;

    -- Sinais internos
    signal senha_armazenada : STD_LOGIC_VECTOR(5 downto 0) := "101010"; -- Exemplo de senha armazenada
    signal reg_senha_out : STD_LOGIC_VECTOR(5 downto 0);
    signal reg_tent_out : STD_LOGIC_VECTOR(1 downto 0);
    signal inc_tent_out : STD_LOGIC_VECTOR(1 downto 0);
    signal reg_temp_out : STD_LOGIC_VECTOR(3 downto 0);
    signal dec_temp_out : STD_LOGIC_VECTOR(3 downto 0);
    signal clock_1s_sig : STD_LOGIC;
    -- Instanciação dos componentes

begin
    -- pulso de 1 segundo
    PULSO_1S: contador_clock_pulso_1s
        port map (
            clk => clk,
            clear => clear_temp,
            clk_1s => clock_1s_sig
        );

    -- Registrador de senha
    REG_SENHA: registrador_6bits
        port map (
            clk => clk,
            rst => clear_senha,
            load => load_senha,
            d => senha_digitada,
            q => reg_senha_out
        );
    
    -- Comparador de senha
    COMP_SENHA: comparador_6bits
        port map (
            a => reg_senha_out,
            b => senha_armazenada,
            igual => senha_correta,
            maior => open,
            menor => open
        );
    
    -- Incrementador de tentativas
    INC_TENT: incrementador_2bits
        port map (
            entrada => reg_tent_out,
            saida => inc_tent_out
        );
    
    -- Registrador de tentativas
    REG_TENT: registrador_2bits
        port map (
            clk => clk,
            rst => clear_tent,
            load => load_tent,
            d => inc_tent_out,
            q => reg_tent_out
        );
    
    -- Comparador de tentativas
    COMP_TENT: comparador_2bits
        port map (
            a => reg_tent_out,
            b => "11", -- Comparando com 3 tentativas (11 em binário)
            igual => open,
            maior => open, 
            menor => cont_tent_menor
        );
    
    -- Decrementador do temporizador
    DEC_TEMP: decrementador_4bits
        port map (
            entrada => reg_temp_out,
            saida => dec_temp_out
        );
    
    -- Registrador do temporizador
    REG_TEMP: registrador_4bits
        port map (
            clk => clk,
            rst => clear_temp,
            load => load_temp,
            d => dec_temp_out,
            q => reg_temp_out
        );
    
    -- Comparador do temporizador
    COMP_TEMP: comparador_4bits
        port map (
            entrada => reg_temp_out,
            fim_9s => fim_9s
        );
    
    -- Saida de dados para o decoder
    dados_decoder <= reg_temp_out;

end architecture Structural;
    