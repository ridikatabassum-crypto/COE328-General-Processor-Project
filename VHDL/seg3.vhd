LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY seg3 IS
    PORT (
        Result  : IN  STD_LOGIC_VECTOR(3 DOWNTO 0); 
        display : OUT STD_LOGIC_VECTOR(0 TO 6)  
    );
END seg3;

ARCHITECTURE Behavior OF seg3 IS
BEGIN
    PROCESS(Result)
    BEGIN
        CASE Result IS
           
            WHEN "1111" => 
                display <= "1000100"; 

            
            WHEN "0000" => 
                display <= "1101010"; 

            
            WHEN OTHERS => 
                display <= "1111111"; 
        END CASE;
    END PROCESS;
END Behavior;