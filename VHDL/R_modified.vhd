LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all; 

ENTITY R_modified IS
    PORT (
        clk    : IN  std_logic;                    -- Input clock signal
        A, B   : IN  std_logic_vector(7 downto 0); -- 8-bit inputs from latches
        opcode : IN  std_logic_vector(15 downto 0);-- 16-bit opcode from Decoder
        Neg    : OUT std_logic;                    -- Negative flag
        R1     : OUT std_logic_vector(3 downto 0); -- UPPER 4 bits (First Digit / Left Side)
        R2     : OUT std_logic_vector(3 downto 0)  -- LOWER 4 bits (Last Digit / Right Side)
    );
END ENTITY R_modified;

ARCHITECTURE calculation OF R_modified IS
    SIGNAL Reg1, Reg2  : unsigned(7 downto 0) := (others => '0');
    SIGNAL Result      : unsigned(7 downto 0) := (others => '0'); 
BEGIN

    -- Store inputs in temporary unsigned registers for arithmetic operations
    Reg1 <= unsigned(A);
    Reg2 <= unsigned(B);

    PROCESS(clk)
    BEGIN
        IF rising_edge(clk) THEN
            CASE opcode IS
                
                -- ====================================================
                -- FUNCTION 1: Replace the odd bits of A with odd bits of B
                -- Active on Decoder line Y[1]
                -- ====================================================
                WHEN "0000000000000010" =>
                    Neg <= '0';
                    -- Upper Nibble (Routed to R1)
                    Result(7) <= Reg2(7); -- Odd bit replaced with B
                    Result(6) <= Reg1(6); -- Even bit kept from A
                    Result(5) <= Reg2(5); -- Odd bit replaced with B
                    Result(4) <= Reg1(4); -- Even bit kept from A
                    
                    -- Lower Nibble (Routed to R2)
                    Result(3) <= Reg2(3); -- Odd bit replaced with B
                    Result(2) <= Reg1(2); -- Even bit kept from A
                    Result(1) <= Reg2(1); -- Odd bit replaced with B
                    Result(0) <= Reg1(0); -- Even bit kept from A

                -- ====================================================
                -- FUNCTION 2: Produce the result of NANDing A and B
                -- Active on Decoder line Y[2]
                -- ====================================================
                WHEN "0000000000000100" =>
                    Neg <= '0';
                    Result <= NOT (Reg1 AND Reg2);

                -- ====================================================
                -- FUNCTION 3: Calculate (A + B) - 5 with Sign Detection
                -- Active on Decoder line Y[3]
                -- ====================================================
                WHEN "0000000000001000" =>
                    IF ((Reg1 + Reg2) >= 5) THEN
                        Neg <= '0';
                        Result <= (Reg1 + Reg2) - 5;
                    ELSE
                        Neg <= '1';
                        Result <= 5 - (Reg1 + Reg2); -- Store absolute difference
                    END IF;

                -- ====================================================
                -- FUNCTION 4: Produce the 2's complement of B
                -- Active on Decoder line Y[4]
                -- ====================================================
                WHEN "0000000000010000" =>
                    Neg <= '0';
                    Result <= (NOT Reg2) + 1; -- Two's complement formula

                -- DEFAULT CASE (Handles unused combinations safely)
                WHEN OTHERS =>
                    Neg <= '0';
                    Result <= (others => '0'); 
            END CASE;
        END IF;
    END PROCESS;

    -- Drive your two specified output ports simultaneously
    R1 <= std_logic_vector(Result(7 downto 4)); -- Upper 4 bits (First Digit / Left Side)
    R2 <= std_logic_vector(Result(3 downto 0)); -- Lower 4 bits (Last Digit / Right Side)

END ARCHITECTURE calculation;