LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY fsm IS
    PORT (
        clk            : IN  STD_LOGIC;
        data_in        : IN  STD_LOGIC;
        reset          : IN  STD_LOGIC;
        student_id     : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
        current_state  : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
    );
END ENTITY fsm;

ARCHITECTURE fsm OF fsm IS

    TYPE state_type IS (s0, s1, s2, s3, s4, s5, s6, s7, s8);
    SIGNAL yfsm : state_type := s0;
    
BEGIN
    
    -- ====================================================
    -- STATE REGISTER & NEXT STATE TRANSITION
    -- ====================================================
    PROCESS (clk, reset) 
    BEGIN
     
        IF (reset = '1') THEN 
            yfsm <= s0; 
        
        ELSIF (rising_edge(clk)) THEN 
            
            -- FSM only increments to the next state if data_in is high
            IF (data_in = '1') THEN 

                CASE yfsm IS
                    WHEN s0 => yfsm <= s1;
                    WHEN s1 => yfsm <= s2;
                    WHEN s2 => yfsm <= s3;
                    WHEN s3 => yfsm <= s4;
                    WHEN s4 => yfsm <= s5;
                    WHEN s5 => yfsm <= s6;
                    WHEN s6 => yfsm <= s7;
                    WHEN s7 => yfsm <= s8;
                    WHEN s8 => yfsm <= s0;
                END CASE;

            END IF;
        END IF;
    END PROCESS;

    -- ====================================================
    -- MOORE OUTPUT LOGIC (CORRECTED FOR ID: 501311363)
    -- ====================================================
    PROCESS (yfsm, data_in) 
    BEGIN

        current_state <= (others => '0'); 
        student_id <= (others => '0');
                
            CASE yfsm IS
                WHEN s0 => 
                    current_state <= "0000";
                    student_id    <= "0101";    -- 5
                WHEN s1 => 
                    current_state <= "0001";
                    student_id    <= "0000";    -- 0
                WHEN s2 => 
                    current_state <= "0010";
                    student_id    <= "0001";    -- 1
                WHEN s3 => 
                    current_state <= "0011";
                    student_id    <= "0011";    -- 3
                WHEN s4 => 
                    current_state <= "0100";
                    student_id    <= "0001";    -- 1
                WHEN s5 => 
                    current_state <= "0101";
                    student_id    <= "0001";    -- 1
                WHEN s6 => 
                    current_state <= "0110";
                    student_id    <= "0011";    -- 3
                WHEN s7 => 
                    current_state <= "0111";
                    student_id    <= "0110";    -- 6
                WHEN s8 => 
                    current_state <= "1000";
                    student_id    <= "0011";    -- 3
            END CASE;
    END PROCESS;

END ARCHITECTURE fsm;