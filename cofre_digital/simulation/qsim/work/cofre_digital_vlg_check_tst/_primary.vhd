library verilog;
use verilog.vl_types.all;
entity cofre_digital_vlg_check_tst is
    port(
        bq              : in     vl_logic;
        lb              : in     vl_logic;
        pcs             : in     vl_logic;
        seg_out         : in     vl_logic_vector(6 downto 0);
        sampler_rx      : in     vl_logic
    );
end cofre_digital_vlg_check_tst;
