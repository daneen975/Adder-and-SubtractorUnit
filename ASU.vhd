LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;

ENTITY ASU IS
PORT (
    Cin : IN STD_LOGIC;
    X, Y : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    S : BUFFER STD_LOGIC_VECTOR(3 DOWNTO 0);
    Cout : OUT STD_LOGIC;
    OV : OUT STD_LOGIC;
    sign : OUT STD_LOGIC);
END ASU;

ARCHITECTURE behavior OF ASU IS
    SIGNAL SUM : STD_LOGIC_VECTOR(4 DOWNTO 0);
    SIGNAL X_signed, Y_signed : STD_LOGIC_VECTOR(4 DOWNTO 0);
BEGIN
    PROCESS (X, Y, Cin)
    BEGIN
        X_signed <= '0' & X;
        Y_signed <= '0' & Y;

        IF (Cin = '0') THEN
            SUM <= ('0' & X) + ('0' & Y);
        ELSIF (Cin = '1') THEN
            IF (Y_signed >= X_signed) THEN
                SUM <= Y_signed - X_signed;
                sign <= '0';  -- Positive result
            ELSE
                SUM <= X_signed - Y_signed;
                sign <= '1';  -- Negative result
            END IF;
        END IF;

        S <= SUM(3 DOWNTO 0);
        Cout <= SUM(4);
        OV <= (X(3) XOR SUM(3)) AND (Y(3) XOR SUM(3));
    END PROCESS;
END Behavior;
	
