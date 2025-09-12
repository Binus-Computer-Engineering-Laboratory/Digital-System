library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Seven_Segment_Decoder is
    Port (
        Input: in std_logic_vector (3 downto 0);
        Output: out std_logic_vector (7 downto 0)
    );
end Seven_Segment_Decoder;

architecture Behavioral of Seven_Segment_Decoder is

signal temp: std_logic_vector (7 downto 0);

begin
    process (Input,temp)
    begin
        case Input is
            when "0000" => temp <= "11000000";
            when "0001" => temp <= "11111001";
            when "0010" => temp <= "10100100";
            when "0011" => temp <= "10110000";
            when "0100" => temp <= "10011001";
            when "0101" => temp <= "10010010";
            when "0110" => temp <= "10000010";
            when "0111" => temp <= "11111000";
            when "1000" => temp <= "10000000";
            when "1001" => temp <= "10010000";
            when "1010" => temp <= "10001000";
            when "1011" => temp <= "10000011";
            when "1100" => temp <= "10100111";
            when "1101" => temp <= "10100001";
            when "1110" => temp <= "10000110";
            when "1111" => temp <= "10001110";
            when others => temp <="11111111";
        end case;
    end process; 
    Output <= temp;

end Behavioral;
