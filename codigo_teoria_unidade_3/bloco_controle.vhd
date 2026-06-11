library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bloco_controle is
    port (
        clk : in  STD_LOGIC;
        -- Entradas
        vs : in  STD_LOGIC;
        sc : in  STD_LOGIC; -- senha_correta
        ctm: in  STD_LOGIC; -- cont_tent_menor
        fim_9s : in  STD_LOGIC;
        -- Saídas de controle do datapath
        load_senha : out  STD_LOGIC;
        clear_senha : out  STD_LOGIC;
        load_tent : out  STD_LOGIC;
        clear_tent : out  STD_LOGIC;
        load_temp : out  STD_LOGIC;
        clear_temp : out  STD_LOGIC;
        -- Saidas do sistema (LEDs)
        lb : out  STD_LOGIC; -- LED que indica que o cofre ta liberado
        bq : out  STD_LOGIC; -- LED que indica que o cofre ta bloqueado
        pcs : out  STD_LOGIC -- LED que indica que o cofre ta em processo de funcionamento
    );
end entity bloco_controle;

architecture Behavioral of bloco_controle is
    type estado_type is (ESPERA, DIGITANDO, VERIFICANDO, LIBERADO, BLOQUEADO);
    signal estado_atual : estado_type := ESPERA; -- Estado inicial
    signal proximo_estado : estado_type;

begin
    -- Registrador de estados
    REG_ESTADOS: process(clk)
    begin
        if rising_edge(clk) then
            estado_atual <= proximo_estado;
        end if;
    end process;

    -- Lógica de transição de estados e controle
    PROCESSO_CONTROLE: process(estado_atual, vs, sc, ctm, fim_9s)
    begin
        proximo_estado <= estado_atual; -- Valor padrão para evitar latches

        case estado_atual is
            when ESPERA =>
                proximo_estado <= DIGITANDO; -- Transição para o estado de digitação

            when DIGITANDO =>
                if vs = '1' then
                    load_senha <= '1'; -- Carrega a senha digitada no registrador
                    clear_senha <= '0';
                    proximo_estado <= VERIFICANDO; -- Transição para o estado de verificação
                else
                    proximo_estado <= DIGITANDO; -- Permanece no estado de digitação
                end if;
            
            when VERIFICANDO =>
                if sc = '1' then
                    -- Senha correta -> LIBERADO
                    proximo_estado <= LIBERADO;
                elsif ctm = '1' then
                    -- Senha errada, ainda tem tentativas -> ESPERA (incrementa tentativa)
                    proximo_estado <= ESPERA;
                else
                    -- Esgotou tentativas -> BLOQUEADO
                    proximo_estado <= BLOQUEADO;
                end if;

            when LIBERADO =>
                -- Permanece liberado enquanto vs=1; volta ao ESPERA com vs=0
                if vs = '0' then
                    proximo_estado <= ESPERA;
                end if;

            when BLOQUEADO =>
                -- Permanece bloqueado até fim dos 9 segundos E vs=0
                if fim_9s = '1' and vs = '0' then
                    proximo_estado <= ESPERA;
                end if;

            when others =>
                proximo_estado <= ESPERA;
        end case;
    end process;

    P_SAIDAS: process(estado_atual)
    begin
        begin
        -- Valores default (evitar latches)
        load_senha  <= '0';
        clear_senha <= '0';
        load_tent   <= '0';
        clear_tent  <= '0';
        load_temp   <= '0';
        clear_temp  <= '0';
        lb  <= '0';
        bq  <= '0';
        pcs <= '0';

        case estado_atual is

            when ESPERA =>
                -- Reinicia tudo exceto tentativas (mantidas para contagem)
                clear_senha <= '1';
                clear_temp  <= '1';
                pcs         <= '1';
                -- load_tent e clear_tent gerenciados via transição de VERIFICANDO

            when DIGITANDO =>
                -- Carrega senha digitada no registrador
                load_senha  <= '1';
                pcs         <= '1';

            when VERIFICANDO =>
                -- Incrementa tentativas; limpeza gerenciada no próximo estado
                load_tent   <= '1';
                pcs         <= '1';

            when LIBERADO =>
                -- Cofre aberto: limpa senha, zera tentativas
                clear_senha <= '1';
                clear_tent  <= '1';
                lb          <= '1';

            when BLOQUEADO =>
                -- Inicia temporizador de 9s; ativa LED de bloqueio
                load_temp   <= '1';
                bq          <= '1';

            when others =>
                null;

        end case;
    end process;

end architecture Behavioral;
