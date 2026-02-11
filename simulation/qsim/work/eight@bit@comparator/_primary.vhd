library verilog;
use verilog.vl_types.all;
entity eightBitComparator is
    port(
        i_A             : in     vl_logic_vector(7 downto 0);
        i_B             : in     vl_logic_vector(7 downto 0);
        o_GT            : out    vl_logic;
        o_LT            : out    vl_logic;
        o_EQ            : out    vl_logic;
        o_ZERO          : out    vl_logic
    );
end eightBitComparator;
