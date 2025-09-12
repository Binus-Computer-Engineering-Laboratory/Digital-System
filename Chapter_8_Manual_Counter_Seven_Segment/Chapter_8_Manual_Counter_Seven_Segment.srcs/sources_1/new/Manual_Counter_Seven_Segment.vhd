library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Manual_Counter_Seven_Segment is
    Port (
        Clk, Rst: in std_logic;
        output: out std_logic_vector(7 downto 0)
    );
end Manual_Counter_Seven_Segment;

architecture Behavioral of Manual_Counter_Seven_Segment is

-- 4-bit Counter
component Four_bit_Counter is
    Port (
        Clk, Rst: in std_logic;
        output: out std_logic_vector(3 downto 0)
    );
end component;

-- Seven Segment Decoder
component Seven_Segment_Decoder is
    Port (
        Input: in std_logic_vector (3 downto 0);
        Output: out std_logic_vector (7 downto 0)
    );
end component;

signal counterOut: std_logic_vector (3 downto 0);
signal segmentOut: std_logic_vector (7 downto 0);

begin
comp1: Four_bit_Counter port map (Clk, Rst, counterOut);
comp2: Seven_Segment_Decoder port map (counterOut,segmentOut);

output <= segmentOut;


end Behavioral;
