Library IEEE;
use ieee.std_logic_1164.all;

Entity multiplier_9bit is
	port(
	A, B: in std_logic_vector(8 downto 0);
	S: 	out std_logic_vector(17 downto 0)
	);
	
end entity;

Architecture rtl of multiplier_9bit is

  signal sum0,sum1,sum2,sum3,sum4,sum5,sum6,sum7,sum8 : STD_logic_vector (8 downto 0);
  signal Mux_in, Zero : STD_logic_vector (8 downto 0);

  signal finalSUM1 : STD_logic_vector (17 downto 0);

  signal Mux_out0,Mux_out1,Mux_out2,Mux_out3,Mux_out4,Mux_out5,Mux_out6,Mux_out7,Mux_out8 : STD_logic_vector (8 downto 0);

  signal Carry : STD_logic_vector(8 downto 0);

  Component mux2to1_9bit port(
    A    : IN  STD_LOGIC_VECTOR(8 downto 0);
    B    : IN  STD_LOGIC_VECTOR(8 downto 0);
    C_in : IN  STD_LOGIC;
    S    : OUT STD_LOGIC_VECTOR(8 downto 0));
  end component;

  Component nineBitAdder
  port(
    A     : IN  STD_LOGIC_VECTOR(8 downto 0);
    B     : IN  STD_LOGIC_VECTOR(8 downto 0);
    C_in  : IN  STD_LOGIC;
    S     : OUT STD_LOGIC_VECTOR(8 downto 0);
    C_out : OUT STD_LOGIC);
  END component;

Begin

  Zero <= "000000000";

  
  Mux_in <= B;


  mux0 : mux2to1_9bit Port map (A => Zero, B => Mux_in, C_in => A(0), S => Mux_out0);
  mux1 : mux2to1_9bit Port map (A => Zero, B => Mux_in, C_in => A(1), S => Mux_out1);
  mux2 : mux2to1_9bit Port map (A => Zero, B => Mux_in, C_in => A(2), S => Mux_out2);
  mux3 : mux2to1_9bit Port map (A => Zero, B => Mux_in, C_in => A(3), S => Mux_out3);
  mux4 : mux2to1_9bit Port map (A => Zero, B => Mux_in, C_in => A(4), S => Mux_out4);
  mux5 : mux2to1_9bit Port map (A => Zero, B => Mux_in, C_in => A(5), S => Mux_out5);
  mux6 : mux2to1_9bit Port map (A => Zero, B => Mux_in, C_in => A(6), S => Mux_out6);
  mux7 : mux2to1_9bit Port map (A => Zero, B => Mux_in, C_in => A(7), S => Mux_out7);
  mux8 : mux2to1_9bit Port map (A => Zero, B => Mux_in, C_in => A(8), S => Mux_out8);

  
  SUMS0: nineBitAdder Port Map (A => Zero, B => Mux_out0, C_in => '0', S => sum0, C_out => Carry(0));
  SUMS1: nineBitAdder Port Map (A => (Carry(0) & sum0(8 downto 1)), B => Mux_out1, C_in => '0', S => sum1, C_out => Carry(1));
  SUMS2: nineBitAdder Port Map (A => (Carry(1) & sum1(8 downto 1)), B => Mux_out2, C_in => '0', S => sum2, C_out => Carry(2));
  SUMS3: nineBitAdder Port Map (A => (Carry(2) & sum2(8 downto 1)), B => Mux_out3, C_in => '0', S => sum3, C_out => Carry(3));
  SUMS4: nineBitAdder Port Map (A => (Carry(3) & sum3(8 downto 1)), B => Mux_out4, C_in => '0', S => sum4, C_out => Carry(4));
  SUMS5: nineBitAdder Port Map (A => (Carry(4) & sum4(8 downto 1)), B => Mux_out5, C_in => '0', S => sum5, C_out => Carry(5));
  SUMS6: nineBitAdder Port Map (A => (Carry(5) & sum5(8 downto 1)), B => Mux_out6, C_in => '0', S => sum6, C_out => Carry(6));
  SUMS7: nineBitAdder Port Map (A => (Carry(6) & sum6(8 downto 1)), B => Mux_out7, C_in => '0', S => sum7, C_out => Carry(7));
  SUMS8: nineBitAdder Port Map (A => (Carry(7) & sum7(8 downto 1)), B => Mux_out8, C_in => '0', S => sum8, C_out => Carry(8));


  finalSUM1 <= Carry(8) & sum8 & sum7(0) & sum6(0) & sum5(0) & sum4(0) & sum3(0) & sum2(0) & sum1(0) & sum0(0);

  S <= finalSUM1;

end rtl;