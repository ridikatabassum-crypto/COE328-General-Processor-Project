LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY T_modified IS
    PORT (
        clk    : IN  std_logic;                    -- Input clock signal
        A, B   : IN  std_logic_vector(7 downto 0); -- 8-bit inputs from latches
        opcode : IN  std_logic_vector(15 downto 0);-- 16-bit opcode from Decoder
        Neg    : OUT std_logic;                    -- Negative flag
        R1     : OUT std_logic_vector(3 downto 0); -- UPPER 4 bits (First Digit / Left Side)
        R2     : OUT std_logic_vector(3 downto 0)  -- LOWER 4 bits (Last Digit / Right Side)
    );
END ENTITY T_modified;

ARCHITECTURE calculation OF T_modified IS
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
                -- FUNCTION 5: Invert the even bits of B
                -- Active on Decoder line Y[5]
                -- ====================================================
                WHEN "0000000000100000" =>
                    Neg <= '0';
                    Result(7) <= Reg2(7);
                    Result(6) <= NOT Reg2(6); -- Flipped
                    Result(5) <= Reg2(5);
                    Result(4) <= NOT Reg2(4); -- Flipped
                    Result(3) <= Reg2(3);
                    Result(2) <= NOT Reg2(2); -- Flipped
                    Result(1) <= Reg2(1);
                    Result(0) <= NOT Reg2(0); -- Flipped

                -- ====================================================
                -- FUNCTION 6: Shift A to left by 2 bits, input bit = 1 (SHL)
                -- Active on Decoder line Y[6]
                -- ====================================================
                WHEN "0000000001000000" =>
                    Neg <= '0';
                    Result <= Reg1(5 downto 0) & "11";

                -- ====================================================
                -- FUNCTION 7: Produce null on the output
                -- Active on Decoder line Y[7]
                -- ====================================================
                WHEN "0000000010000000" =>
                    Neg <= '0';
                    Result <= (others => '0'); -- Clear all bits to 0

                -- ====================================================
                -- FUNCTION 8: Produce 2's complement of A
                -- Active on Decoder line Y[8]
                -- ====================================================
                WHEN "0000000100000000" =>
                    Neg <= '0';
                    Result <= (NOT Reg1) + "00000001"; -- Calculates ED cleanly

                -- DEFAULT CASE (Safely zeros out unused combinations)
                WHEN OTHERS =>
                    Neg <= '0';
                    Result <= (others => '0');
            END CASE;
        END IF;
    END PROCESS;

    -- Drive your two output ports simultaneously
    R1 <= std_logic_vector(Result(7 downto 4)); -- Upper 4 bits (Displays E)
    R2 <= std_logic_vector(Result(3 downto 0)); -- Lower 4 bits (Displays D)

END ARCHITECTURE calculation;