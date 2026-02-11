library verilog;
use verilog.vl_types.all;
entity eightBitComparator_vlg_check_tst is
    port(
        o_EQ            : in     vl_logic;
        o_GT            : in     vl_logic;
        o_LT            : in     vl_logic;
        o_ZERO          : in     vl_logic;
        sampler_rx      : in     vl_logic
    );
end eightBitComparator_vlg_check_tst;
