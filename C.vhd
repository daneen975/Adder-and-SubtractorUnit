LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY C IS
    PORT (S: IN STD_LOGIC_VECTOR(3 DOWNTO 0);
          L: OUT STD_LOGIC_VECTOR(3 DOWNTO 0));
END C;

  ARCHITECTURE Behavior OF C IS
  BEGIN
 
   L(0) <= (S(1) and not S(0)) OR(not S(2) and S(1)) OR(not S(2) and not S(0)) OR(S(2) and not S(1) and S(0));
    L(1) <= S(3) OR(S(2) and S(1));
    L(2) <= (not S(0)) and (not S(1)) and (not S(2)) and (not S(3));
    L(3) <= (not S(1)) and (S(2));
END Behavior;