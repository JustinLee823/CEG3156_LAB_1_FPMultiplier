Library IEEE;
use ieee.std_logic_1164.all;

Entity FpMulControl is
	port(
	Gclock,Greset: in std_logic;
	Overflow, ZeroEq1, ZeroEq2, GT2: in std_logic; -- From datapath
	load0, load1, load2, load3, load4, load5, Inc, clear2, clear5, shift5, done: out std_logic -- To datapath
	);
end entity;


Architecture rtl of FpMulControl is

signal qS0,qS1,qS2,qS3,qS4,qS5,qS6: std_logic;
signal dS0,dS1,dS2,dS3,dS4,dS5,dS6: std_logic;

component enARdFF_2
		PORT(
		i_resetBar	: IN	STD_LOGIC;
		i_d		: IN	STD_LOGIC;
		i_enable	: IN	STD_LOGIC;
		i_clock		: IN	STD_LOGIC;
		o_q, o_qBar	: OUT	STD_LOGIC);
end component;

begin

dS0 <= '1';
dS1 <= (qS0 and ZeroEq1) or (qS0 and ZeroEq2 and not(ZeroEq1));
dS2 <= (not(ZeroEq1) and not(ZeroEq2) and qS0);
dS3 <= qS2;
dS4 <= qS3 and GT2;
dS5 <= (qS4 and Overflow) or (qS3 and not(GT2) and Overflow);
dS6 <= (qS5 or qS6 or (qS4 and not(Overflow) or (qS3 and GT2 and not(Overflow)));


load0 <= qS0;
load1 <= qS0;
load2 <= qS2 or qS4;
load3 <= qS0;
load4 <= qS0;
load5 <= qS3;

clear2 <= qS1;
clear5 <= qs1 or qS5;

shift5 <= qS4;

Inc <= qS4;

done <= qs6;

dFF0: enARdFF_2
port map(i_resetBar => Greset, i_d=> dS0, i_enable => '1', i_clock => Gclock, o_q => qS0, o_qBar => open);

dFF1: enARdFF_2
port map(i_resetBar => Greset, i_d=> dS1, i_enable => '1', i_clock => Gclock, o_q => qS1, o_qBar => open);

dFF2: enARdFF_2
port map(i_resetBar => Greset, i_d=> dS2, i_enable => '1', i_clock => Gclock, o_q => qS2, o_qBar => open);

dFF3: enARdFF_2
port map(i_resetBar => Greset, i_d=> dS3, i_enable => '1', i_clock => Gclock, o_q => qS3, o_qBar => open);

dFF4: enARdFF_2
port map(i_resetBar => Greset, i_d=> dS4, i_enable => '1', i_clock => Gclock, o_q => qS4, o_qBar => open);

dFF5: enARdFF_2
port map(i_resetBar => Greset, i_d=> dS5, i_enable => '1', i_clock => Gclock, o_q => qS5, o_qBar => open);

dFF6: enARdFF_2
port map(i_resetBar => Greset, i_d=> dS6, i_enable => '1', i_clock => Gclock, o_q => qS6, o_qBar => open);

end rtl;

