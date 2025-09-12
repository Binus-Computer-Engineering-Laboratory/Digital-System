library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Seven_Segment_Decoder is
    Port (
        input: in std_logic_vector (3 downto 0);
        output: out std_logic_vector (7 downto 0)
    );
end Seven_Segment_Decoder;

architecture Behavioral of Seven_Segment_Decoder is

signal temp: std_logic_vector (7 downto 0);

begin
    process (input,temp)
    begin 
        case input is 
            when "0000" => temp <= "11000110";
            when "0001" => temp <= "10000110";
            when "0010" => temp <= "10111111";
            when "0011" => temp <= "11000111";
            when "0100" => temp <= "10001000";
            when "0101" => temp <= "10000000";
            when "0110" => temp <= "10100100";
            when "0111" => temp <= "10100100";
            when others => temp <="11111111";
        end case;
    end process;
    Output <= temp;

end Behavioral;
