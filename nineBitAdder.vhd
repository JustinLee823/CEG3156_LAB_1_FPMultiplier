library ieee;
use ieee.std_logic_1164.all;

entity nineBitAdder is
	port(A, B : in std_logic_vector(8 downto 0);
		C_in : in std_logic;
		C_out : out std_logic;
		S : out std_logic_vector(8 downto 0));
end nineBitAdder;

architecture rtl of nineBitAdder is

	signal carry : std_logic_vector(8 downto 0);
	
begin
	carry(0) <= C_in;
	
	S(0) <= A(0) xor B(0) xor carry(0);
	S(1) <= A(1) xor B(1) xor carry(1);
	S(2) <= A(2) xor B(2) xor carry(2);
	S(3) <= A(3) xor B(3) xor carry(3);
	S(4) <= A(4) xor B(4) xor carry(4);
	S(5) <= A(5) xor B(5) xor carry(5);
	S(6) <= A(6) xor B(6) xor carry(6);
	S(7) <= A(7) xor B(7) xor carry(7);
	S(8) <= A(8) xor B(8) xor carry(8);
	
	
	carry(1) <= (A(0) and B(0)) or (A(0) and carry(0)) or (B(0) and  carry(0));
	carry(2) <= (A(1) and B(1)) or (A(1) and carry(1)) or (B(1) and  carry(1));
	carry(3) <= (A(2) and B(2)) or (A(2) and carry(2)) or (B(2) and  carry(2));
	carry(4) <= (A(3) and B(3)) or (A(3) and carry(3)) or (B(3) and  carry(3));
	carry(5) <= (A(4) and B(4)) or (A(4) and carry(4)) or (B(4) and  carry(4));
	carry(6) <= (A(5) and B(5)) or (A(5) and carry(5)) or (B(5) and  carry(5));
	carry(7) <= (A(6) and B(6)) or (A(6) and carry(6)) or (B(6) and  carry(6));
	carry(8) <= (A(7) and B(7)) or (A(7) and carry(7)) or (B(7) and  carry(7));
	
	C_out <= carry(8);
end rtl;