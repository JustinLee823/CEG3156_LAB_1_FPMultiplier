Library IEEE;
use ieee.std_logic_1164.all;

Entity FP_MUL is
	port(
	GClock,GReset: in std_logic;
	SignA, SignB:  in std_logic;
	MantissaA, MantissaB: in std_logic_vector(7 downto 0);
	ExponentA, ExponentB: in std_logic_vector(6 downto 0);
	MantissaOut: out std_logic_vector(7 downto 0);
	ExponentOut: out std_logic_vector(6 downto 0);
	SignOut, Overflow: out std_logic);
	
end entity;

Architecture rtl of FP_MUL is

component FpMulControl
		port(
	Gclock,Greset: in std_logic;
	Overflow, ZeroEq1, ZeroEq2, GT2: in std_logic; -- From datapath
	load0, load1, load2, load3, load4, load5, Inc, clear2, clear5, shift5, done: out std_logic -- To datapath
	);
end component;

component FpMul_Datapath
		port(
	GClock, GReset, SignA, SignB: in std_logic;
	MantissaA, MantissaB: in std_logic_vector(7 downto 0);
	ExponentA, ExponentB: in std_logic_vector(6 downto 0);
	
	loadExA, loadExB, loadExS, clearExS, IncEx, loadMantA, loadMantB, loadMantS, ClearMantS, ShiftMantS: in std_logic;
	
	SignOut, Overflow: out std_logic;
	ExponentOut: out std_logic_vector(6 downto 0);
	MantissaOut: out std_logic_vector(7 downto 0);
	
	ZeroEq1, ZeroEq2, GT2: out std_logic);
end component;


signal o_signOut, o_overflow, o_zEq1,o_zEq2, o_GT2: std_logic; -- Datapath output signals

signal ld0,ld1,ld2,ld3,ld4,ld5,o_Inc,clr2,clr5,shf5,o_done: std_logic; -- Control path output signals

signal o_mant: std_logic_vector(7 downto 0);
signal o_exp: std_logic_vector(6 downto 0);
begin

Datapath: FpMul_Datapath
port map(Gclock => Gclock, GReset => Greset, SignA => SignA, SignB => SignB, MantissaA => MantissaA, MantissaB => MantissaB,
			ExponentA => ExponentA, ExponentB => ExponentB, loadExA => ld0, loadExB => ld1, loadExS => ld2, clearExS => clr2,
			IncEx => o_Inc, loadMantA => ld3, loadMantB => ld4, loadMantS => ld5, ClearMantS => clr5, ShiftMantS => shf5,
			SignOut => o_signout, Overflow => o_overflow, ExponentOut => o_exp, MantissaOut => o_mant, ZeroEq1 => o_zEq1,
			ZeroEq2 => o_zEq2, GT2 =>o_GT2);

Control_Path: FpMulControl
port map(Gclock => Gclock, Greset => Greset, Overflow => o_overflow, ZeroEq1 => o_zEq1, ZeroEq2 => o_zEq2, GT2 => o_GT2,
			load0 => ld0, load1 => ld1, load2 => ld2, load3 => ld3, load4 => ld4, load5 => ld5, Inc=>o_Inc, clear2 => clr2,
			clear5 => clr5, shift5 => shf5, done=> open);

ExponentOut <= o_exp;
MantissaOut <= o_mant;
SignOut <= o_SignOut;
Overflow <= o_overflow;


end Architecture;