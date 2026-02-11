Library IEEE;
use ieee.std_logic_1164.all;

Entity FpMul_Datapath is
	
	port(
	GClock, GReset, SignA, SignB: in std_logic;
	MantissaA, MantissaB: in std_logic_vector(7 downto 0);
	ExponentA, ExponentB: in std_logic_vector(6 downto 0);
	
	loadExA, loadExB, loadExS, clearExS, IncEx, loadMantA, loadMantB, loadMantS, ClearMantS, ShiftMantS: in std_logic;
	
	SignOut, Overflow: out std_logic;
	ExponentOut: out std_logic_vector(6 downto 0);
	MantissaOut: out std_logic_vector(7 downto 0);
	
	ZeroEq1, ZeroEq2, GT2: out std_logic);

end entity;

Architecture rtl of FpMul_Datapath is

signal o_exA, o_exB, o_exS, o_overflowMux: std_logic_vector(6 downto 0);
signal o_exSum1, o_exSum2, o_incMux1, o_incMux2: std_logic_vector(7 downto 0);
signal o_signS: std_logic;
signal o_overflow,o_zEq1,o_Zeq2,o_mulDone,o_GT2: std_logic;
signal o_mantA, o_mantB, o_mantS: std_logic_vector(8 downto 0);
signal o_mult: std_logic_vector(17 downto 0);

signal i_compA, i_compB, i_compS: std_logic_vector(7 downto 0);

signal i_mantA, i_mantB: std_logic_vector(8 downto 0);


component sevenBitRegister
	port(
        i_resetBar, i_load : IN STD_LOGIC;
        i_clock            : IN STD_LOGIC;
        i_Value            : IN STD_LOGIC_VECTOR(6 downto 0);
        o_Value            : OUT STD_LOGIC_VECTOR(6 downto 0));
end component;

component eightBitComparator
		port(
		i_A, i_B : in std_logic_vector(7 downto 0);
		o_GT, o_LT, o_EQ: out std_logic);
end component;

component eightBitAdder
		port(i_a, i_b : in std_logic_vector(7 downto 0);
		i_cin : in std_logic;
		o_cout : out std_logic;
		o_Value : out std_logic_vector(7 downto 0));
end component;

component nineBitShiftRegister
		port(
		i_reset, i_clock, i_shiftRight, i_load, i_clear : in std_logic;
		i_value : in std_logic_vector(8 downto 0);
		o_value : out std_logic_vector(8 downto 0));
end component;

component multiplier_9bit
	port(
		A, B: in std_logic_vector(8 downto 0);
		S: 	out std_logic_vector(17 downto 0));
end component;

component mux2to1_7bit
		PORT(
        A   : IN  STD_LOGIC_VECTOR(6 DOWNTO 0);
        B   : IN  STD_LOGIC_VECTOR(6 DOWNTO 0);
        C_in : IN  STD_LOGIC;
        S   : OUT STD_LOGIC_VECTOR(6 DOWNTO 0));
end component;

component mux2to1_8bit
		PORT(
        A   : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
        B   : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
        C_in : IN  STD_LOGIC;
        S   : OUT STD_LOGIC_VECTOR(7 DOWNTO 0));
end component;

component nineBitRegister
		PORT(
        i_resetBar, i_load : IN STD_LOGIC;
        i_clock            : IN STD_LOGIC;
        i_Value            : IN STD_LOGIC_VECTOR(8 downto 0);
        o_Value            : OUT STD_LOGIC_VECTOR(8 downto 0));
end component;
		
		
		
		
begin

i_compA <= '0' & ExponentA;
i_compB <= '0' & ExponentB;
i_compS <= '0' & o_exS;
i_mantA <= '1' & MantissaA;
i_mantB <= '1' & MantissaB;


------EXPONENT------

expoAReg: sevenBitRegister
port map(i_resetBar => Greset, i_load => loadExA, i_clock => Gclock, i_Value => ExponentA, o_Value => o_exA);

expoBReg: sevenBitRegister
port map(i_resetBar => Greset, i_load => loadExB, i_clock => Gclock, i_Value => ExponentB, o_Value => o_exB);

expoSReg: sevenBitRegister
port map(i_resetBar => Greset, i_load => loadExS, i_clock => Gclock, i_Value => o_overflowMux, o_Value => o_exS);

expoAComp: eightBitComparator
port map(i_A => i_compA, i_B => MantissaA, o_GT => open, o_LT => open, o_EQ => o_zEq1);

expoBComp: eightBitComparator
port map(i_A => i_compB, i_B => MantissaB, o_GT => open, o_LT => open, o_EQ => o_zEq2);

expoAdder1: eightBitAdder
port map(i_a => i_compA, i_b => i_compB, i_cin => '0', o_cout => open, o_Value => o_exSum1);

incrementMux1: mux2to1_8bit
port map(A => o_exSum1, B =>i_compS, C_in => IncEx, S => o_incMux1);

incrementMux2: mux2to1_8bit
port map(A => "11000001", B =>"00000001", C_in => IncEx, S => o_incMux2);

expoAdder2: eightBitAdder
port map (i_a =>o_incMux1, i_b => o_incMux2, i_cin => '0', o_cout => open, o_Value => o_exSum2);

overflowMux: mux2to1_7bit
port map(A => o_exSum2(6 downto 0), B=> "1111111", C_in => o_exSum2(7), S=> o_overflowMux);

------MANTISSA------

mantAReg: nineBitRegister
port map(i_resetBar => Greset, i_load => loadMantA, i_clock => Gclock, i_Value => i_mantA, o_Value => o_mantA);

mantBReg: nineBitRegister
port map(i_resetBar => Greset, i_load => loadMantB, i_clock => Gclock, i_Value => i_mantB, o_Value => o_mantB);

multiplier: multiplier_9bit
port map(A => o_mantA, B => o_mantB, S => o_mult);

mantSReg: nineBitShiftRegister
port map(i_reset => Greset, i_clock => Gclock, i_shiftRight => ShiftMantS, i_load => loadMantS, i_clear => ClearMantS, i_Value => o_mult(17 downto 9), o_Value => o_mantS);


o_signS <= SignA xor SignB;

ZeroEq1 <= o_zEq1;
ZeroEq2 <= o_zEq2;
Overflow <= o_exSum2(7);
GT2 <= o_mult(17);

SignOut <= o_signS;
ExponentOut <= o_exS;
MantissaOut <= o_mantS(7 downto 0);


end Architecture;