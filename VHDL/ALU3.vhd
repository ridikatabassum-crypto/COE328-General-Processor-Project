LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY ALU3 IS
    PORT (
        clock      : IN  STD_LOGIC;
        reset      : IN  STD_LOGIC;
        A          : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
        B          : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
        opcode     : IN  STD_LOGIC_VECTOR(15 DOWNTO 0);
        student_id : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
        Result     : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
        neg        : OUT STD_LOGIC
    );
END ALU3;

ARCHITECTURE Behavior OF ALU3 IS
BEGIN
    PROCESS(clock, reset)
        VARIABLE parity : STD_LOGIC;
    BEGIN
        IF reset = '0' THEN
            Result <= "0000";
            neg    <= '0';
        ELSIF rising_edge(clock) THEN
            -- Resetting the negative flag as it is not used in this specific logic
            neg <= '0'; 
            
            -- Calculate parity of the 4-bit student_id
            parity := student_id(3) XOR student_id(2) XOR student_id(1) XOR student_id(0);
            
            -- Logic to control output based on opcode
            -- If opcode is all zeros, perform parity check
            IF opcode = "0000000000000000" THEN
                IF parity = '0' THEN
                    Result <= "1111"; -- Even parity = 'y'
                ELSE
                    Result <= "0000"; -- Odd parity = 'n'
                END IF;
            ELSE
                -- Default output if opcode is anything other than 0
                Result <= "0000";
            END IF;
        END IF;
    END PROCESS;
END Behavior;