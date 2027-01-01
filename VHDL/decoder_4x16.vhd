LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY decoder_4x16 IS
    PORT (
        En : IN  STD_LOGIC;
        S  : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
        Y  : OUT STD_LOGIC_VECTOR(15 DOWNTO 0)
    );
END ENTITY decoder_4x16;

ARCHITECTURE structural OF decoder_4x16 IS
    
    -- COMPONENT VERIFICATION: Now perfectly matches your decoder_3x8 entity
    COMPONENT decoder_3x8
        PORT (
            W  : IN  STD_LOGIC_VECTOR(2 DOWNTO 0);
            En : IN  STD_LOGIC;
            Y  : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

    SIGNAL Y_LOW  : STD_LOGIC_VECTOR(7 DOWNTO 0); 
    SIGNAL Y_HIGH : STD_LOGIC_VECTOR(7 DOWNTO 0);
    
    SIGNAL Enable_Low_Internal  : STD_LOGIC;
    SIGNAL Enable_High_Internal : STD_LOGIC;
    
BEGIN
    -- Enable logic using the MSB S(3)
    Enable_Low_Internal  <= En AND (NOT S(3));
    Enable_High_Internal <= En AND S(3);
    
    -- U1 handles outputs 0 to 7 (When S(3) = '0')
    U1_DECODER_LOW : decoder_3x8
    PORT MAP (
        En => Enable_Low_Internal, 
        W  => S(2 DOWNTO 0), 
        Y  => Y_LOW
    );

    -- U2 handles outputs 8 to 15 (When S(3) = '1')
    U2_DECODER_HIGH : decoder_3x8
    PORT MAP (
        En => Enable_High_Internal,
        W  => S(2 DOWNTO 0),
        Y  => Y_HIGH
    );

    -- Mapping internal 8-bit buses into the final 16-bit output bus
    Y(7 DOWNTO 0)   <= Y_LOW;
    Y(15 DOWNTO 8)  <= Y_HIGH;
    
END ARCHITECTURE structural;