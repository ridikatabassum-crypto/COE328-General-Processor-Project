LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all; 

ENTITY ALU IS
PORT (
    clk    : IN std_logic;                         -- Input clock signal
    A, B   : IN std_logic_vector(7 downto 0);      -- 8-bit inputs from latches
    opcode : IN std_logic_vector(15 downto 0);     -- 16-bit opcode from Decoder
    Neg    : OUT std_logic;                        -- Negative flag
    R1, R2 : OUT std_logic_vector(3 downto 0)      -- 4-bit outputs for 7-seg decoders
);
END ALU;

ARCHITECTURE calculation OF ALU IS
    SIGNAL Reg1, Reg2, Result : unsigned(7 downto 0) := (others => '0');
BEGIN

    Reg1 <= unsigned(A);
    Reg2 <= unsigned(B);

    PROCESS(clk)
    BEGIN
        IF rising_edge(clk) THEN
            CASE opcode IS

                -- TIME: 20-40 ns | FSM State: s1 (Decoder Y[1] is active)
                -- TASK 1: Replace the odd bits of A with odd bits of B
                WHEN "0000000000000010" =>
                    Neg <= '0';
                    Result(7) <= Reg2(7);  -- Odd bit from B
                    Result(6) <= Reg1(6);  -- Even bit from A
                    Result(5) <= Reg2(5);  -- Odd bit from B
                    Result(4) <= Reg1(4);  -- Even bit from A
                    Result(3) <= Reg2(3);  -- Odd bit from B
                    Result(2) <= Reg1(2);  -- Even bit from A
                    Result(1) <= Reg2(1);  -- Odd bit from B
                    Result(0) <= Reg1(0);  -- Even bit from A

                -- TIME: 40-60 ns | FSM State: s2 (Decoder Y[2] is active)
                -- TASK 2: Produce the result of NANDing A and B
                WHEN "0000000000000100" =>
                    Neg <= '0';
                    Result <= NOT (Reg1 AND Reg2);

                -- TIME: 60-80 ns | FSM State: s3 (Decoder Y[3] is active)
                -- TASK 3: Calculate the summation of A and B and decrease it by 5
                WHEN "0000000000001000" =>
                    Neg <= '0';
                    Result <= Reg1 + Reg2 - 5;

                -- TIME: 80-100 ns | FSM State: s4 (Decoder Y[4] is active)
                -- TASK 4: Produce the 2s complement of B
                WHEN "0000000000010000" =>
                    Neg <= '0';
                    Result <= (NOT Reg2) + 1;

                -- Fallback / Safe state for unused opcodes (s5 through s8, s0)
                WHEN OTHERS =>
                    Neg <= '0';
                    Result <= (others => '0'); 
            END CASE;
        END IF;
    END PROCESS;

    -- FIXED NIBBLE ROUTING:
    -- R1 handles UPPER 4 bits (First Digit / Left Side Display)
    -- R2 handles LOWER 4 bits (Last Digit / Right Side Display)
    R1 <= std_logic_vector(Result(7 downto 4)); 
    R2 <= std_logic_vector(Result(3 downto 0)); 

END calculation;