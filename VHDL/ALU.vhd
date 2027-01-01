LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all; 

ENTITY alu IS
    PORT (
        clk    : IN  std_logic;                    -- Input clock signal
        A, B   : IN  std_logic_vector(7 downto 0); -- 8-bit inputs from latches
        opcode : IN  std_logic_vector(15 downto 0);-- 16-bit opcode from Decoder
        Neg    : OUT std_logic;                    -- Negative flag
        R1, R2 : OUT std_logic_vector(3 downto 0)  -- 4-bit outputs for 7-seg decoders
    );
END alu;

ARCHITECTURE calculation OF alu IS
    SIGNAL Reg1, Reg2, Result : unsigned(7 downto 0) := (others => '0');
BEGIN

    -- Store inputs in temporary registers
    Reg1 <= unsigned(A);
    Reg2 <= unsigned(B);

    PROCESS(clk)
    BEGIN
        IF rising_edge(clk) THEN
            CASE opcode IS
                
                -- TIME: 20-40 ns | FSM State: s1 (Decoder Y[1] is active)
                -- 1. ADDITION
                WHEN "0000000000000010" =>
                    Neg <= '0';
                    Result <= Reg1 + Reg2;

                -- TIME: 40-60 ns | FSM State: s2 (Decoder Y[2] is active)
                -- 2. SUBTRACTION (Absolute Difference with Sign Detection)
                WHEN "0000000000000100" =>
                    IF (Reg1 >= Reg2) THEN
                        Neg <= '0';
                        Result <= Reg1 - Reg2;
                    ELSE
                        Neg <= '1';
                        Result <= Reg2 - Reg1; -- Absolute difference
                    END IF;

                -- TIME: 60-80 ns | FSM State: s3 (Decoder Y[3] is active)
                -- 3. INVERSE (NOT Reg1)
                WHEN "0000000000001000" =>
                    Neg <= '0';
                    Result <= NOT Reg1;

                -- TIME: 80-100 ns | FSM State: s4 (Decoder Y[4] is active)
                -- 4. BOOLEAN NAND
                WHEN "0000000000010000" =>
                    Neg <= '0';
                    Result <= NOT (Reg1 AND Reg2);

                -- TIME: 100-120 ns | FSM State: s5 (Decoder Y[5] is active)
                -- 5. BOOLEAN NOR
                WHEN "0000000000100000" =>
                    Neg <= '0';
                    Result <= NOT (Reg1 OR Reg2);

                -- TIME: 120-140 ns | FSM State: s6 (Decoder Y[6] is active)
                -- 6. BOOLEAN AND
                WHEN "0000000001000000" =>
                    Neg <= '0';
                    Result <= Reg1 AND Reg2;

                -- TIME: 140-160 ns | FSM State: s7 (Decoder Y[7] is active)
                -- 7. BOOLEAN OR
                WHEN "0000000010000000" =>
                    Neg <= '0';
                    Result <= Reg1 OR Reg2;

                -- TIME: 160-180 ns | FSM State: s8 (Decoder Y[8] is active)
                -- 8. BOOLEAN XOR
                WHEN "0000000100000000" =>
                    Neg <= '0';
                    Result <= Reg1 XOR Reg2;

                -- TIME: 180-200 ns | FSM State: s9 (Decoder Y[9] is active)
                -- 9. BOOLEAN XNOR
                WHEN "0000001000000000" =>
                    Neg <= '0';
                    Result <= NOT (Reg1 XOR Reg2);

                -- DEFAULT CASE (Handles unused combinations safely)
                WHEN OTHERS =>
                    Neg <= '0';
                    Result <= (others => '0'); -- Default to zero to avoid latches
            END CASE;
        END IF;
    END PROCESS;

    -- FIXED NIBBLE ROUTING:
    -- R1 handles UPPER 4 bits (First Digit / Left Side)
    -- R2 handles LOWER 4 bits (Last Digit / Right Side)
    R1 <= std_logic_vector(Result(7 downto 4)); 
    R2 <= std_logic_vector(Result(3 downto 0)); 

END calculation;