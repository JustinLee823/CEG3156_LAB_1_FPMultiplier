LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY mux2to1_7bit IS
    PORT(
        A   : IN  STD_LOGIC_VECTOR(6 DOWNTO 0);
        B   : IN  STD_LOGIC_VECTOR(6 DOWNTO 0);
        C_in : IN  STD_LOGIC;
        S   : OUT STD_LOGIC_VECTOR(6 DOWNTO 0)
    );
END mux2to1_7bit;

ARCHITECTURE structural OF mux2to1_7bit IS

    COMPONENT mux2to1_1bit 
        PORT(
            A   : IN  STD_LOGIC;
            B   : IN  STD_LOGIC;
            C_in : IN  STD_LOGIC;
            S   : OUT STD_LOGIC
        );
    END COMPONENT;

BEGIN

   mux0: mux2to1_1bit
        PORT MAP (
            A   => A(0),
            B   => B(0),
            C_in => C_in,
            S   => S(0)
        );

   mux1: mux2to1_1bit
        PORT MAP (
            A   => A(1),
            B   => B(1),
            C_in => C_in,
            S   => S(1)
        );

   mux2: mux2to1_1bit
        PORT MAP (
            A   => A(2),
            B   => B(2),
            C_in => C_in,
            S   => S(2)
        );

   mux3: mux2to1_1bit
        PORT MAP (
            A   => A(3),
            B   => B(3),
            C_in => C_in,
            S   => S(3)
        );
		
	mux4: mux2to1_1bit
        PORT MAP (
            A   => A(4),
            B   => B(4),
            C_in => C_in,
            S   => S(4)
        );

	mux5: mux2to1_1bit
        PORT MAP (
            A   => A(5),
            B   => B(5),
            C_in => C_in,
            S   => S(5));
		
	mux6: mux2to1_1bit
        PORT MAP (
            A   => A(6),
            B   => B(6),
            C_in => C_in,
            S   => S(6)
        );
END structural;
