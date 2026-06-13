library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity cofre_digital is
    port (
        clk            : in  STD_LOGIC;                     -- 50 MHz
        vs             : in  STD_LOGIC;                     -- SW: verificar senha
        senha_digitada : in  STD_LOGIC_VECTOR(5 downto 0); -- SW: senha
        lb             : out STD_LOGIC;                     -- LED: liberado
        bq             : out STD_LOGIC;                     -- LED: bloqueado
        pcs            : out STD_LOGIC;                     -- LED: processo
        seg_out        : out STD_LOGIC_VECTOR(6 downto 0)  -- Display 7 seg
    );
end entity cofre_digital;

architecture Structural of cofre_digital is
    -- Declaração dos componentes
    component bloco_controle is
        port (
            clk        : in  STD_LOGIC;
            vs         : in  STD_LOGIC;
            sc         : in  STD_LOGIC;
            ctm        : in  STD_LOGIC;
            fim_9s     : in  STD_LOGIC;
            load_senha  : out STD_LOGIC;
            clear_senha : out STD_LOGIC;
            load_tent   : out STD_LOGIC;
            clear_tent  : out STD_LOGIC;
            load_temp   : out STD_LOGIC;
            clear_temp  : out STD_LOGIC;
            lb  : out STD_LOGIC;
            bq  : out STD_LOGIC;
            pcs : out STD_LOGIC
        );
    end component;

    component datapath is
        port (
            clk             : in  STD_LOGIC;
            senha_digitada  : in  STD_LOGIC_VECTOR(5 downto 0);
            load_senha      : in  STD_LOGIC;
            clear_senha     : in  STD_LOGIC;
            load_tent       : in  STD_LOGIC;
            clear_tent      : in  STD_LOGIC;
            load_temp       : in  STD_LOGIC;
            clear_temp      : in  STD_LOGIC;
            senha_correta   : out STD_LOGIC;
            cont_tent_menor : out STD_LOGIC;
            fim_9s          : out STD_LOGIC;
            dados_decoder   : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    component decoder_7seg is
        port (
            bcd     : in  STD_LOGIC_VECTOR(3 downto 0);
            seg_out : out STD_LOGIC_VECTOR(6 downto 0)
        );
    end component;

    -- Sinais de interconexão
    -- Bloco de Controle -> Datapath
    signal s_load_senha  : STD_LOGIC;
    signal s_clear_senha : STD_LOGIC;
    signal s_load_tent   : STD_LOGIC;
    signal s_clear_tent  : STD_LOGIC;
    signal s_load_temp   : STD_LOGIC;
    signal s_clear_temp  : STD_LOGIC;

    -- Datapath -> Bloco de Controle
    signal s_sc    : STD_LOGIC;  -- senha_correta
    signal s_ctm   : STD_LOGIC;  -- cont_tent_menor
    signal s_fim9s : STD_LOGIC;  -- fim_9s

    -- Datapath -> Decoder
    signal s_dados_decoder : STD_LOGIC_VECTOR(3 downto 0);

begin
    -- Instância do Bloco de Controle (FSM)
    U_CONTROLE : bloco_controle
        port map (
            clk         => clk,
            vs          => vs,
            sc          => s_sc,
            ctm         => s_ctm,
            fim_9s      => s_fim9s,
            load_senha  => s_load_senha,
            clear_senha => s_clear_senha,
            load_tent   => s_load_tent,
            clear_tent  => s_clear_tent,
            load_temp   => s_load_temp,
            clear_temp  => s_clear_temp,
            lb          => lb,
            bq          => bq,
            pcs         => pcs
        );

    -- Instância do Bloco Operacional (Datapath)
    U_DATAPATH : datapath
        port map (
            clk             => clk,
            senha_digitada  => senha_digitada,
            load_senha      => s_load_senha,
            clear_senha     => s_clear_senha,
            load_tent       => s_load_tent,
            clear_tent      => s_clear_tent,
            load_temp       => s_load_temp,
            clear_temp      => s_clear_temp,
            senha_correta   => s_sc,
            cont_tent_menor => s_ctm,
            fim_9s          => s_fim9s,
            dados_decoder   => s_dados_decoder
        );

    -- Instância do Decoder -> Display 7 segmentos
    U_DECODER : decoder_7seg
        port map (
            bcd     => s_dados_decoder,
            seg_out => seg_out
        );

end architecture Structural;