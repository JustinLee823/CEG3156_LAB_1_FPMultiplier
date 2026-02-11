LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY mux2to1_1bit IS
    PORT(
        A  : IN  STD_LOGIC;
        B  : IN  STD_LOGIC;
        C_in : IN  STD_LOGIC;
        S  : OUT STD_LOGIC
    );
END mux2to1_1bit;

ARCHITECTURE rtl OF mux2to1_1bit IS
BEGIN

    S <= (A AND (NOT C_in)) OR (B AND C_in);

END rtl;