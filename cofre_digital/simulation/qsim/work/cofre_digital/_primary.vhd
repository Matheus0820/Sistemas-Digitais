library verilog;
use verilog.vl_types.all;
entity cofre_digital is
    port(
        clk             : in     vl_logic;
        vs              : in     vl_logic;
        senha_digitada  : in     vl_logic_vector(5 downto 0);
        lb              : out    vl_logic;
        bq              : out    vl_logic;
        pcs             : out    vl_logic;
        seg_out         : out    vl_logic_vector(6 downto 0)
    );
end cofre_digital;
