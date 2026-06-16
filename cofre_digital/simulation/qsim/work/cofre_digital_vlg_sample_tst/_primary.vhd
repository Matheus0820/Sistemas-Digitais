library verilog;
use verilog.vl_types.all;
entity cofre_digital_vlg_sample_tst is
    port(
        clk             : in     vl_logic;
        senha_digitada  : in     vl_logic_vector(5 downto 0);
        vs              : in     vl_logic;
        sampler_tx      : out    vl_logic
    );
end cofre_digital_vlg_sample_tst;
