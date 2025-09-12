library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Simple_ASIC is
    Port (
        Clk, Rst: in std_logic;
        Seg: out std_logic_vector (7 downto 0);
        comA: out std_logic_vector (7 downto 0)
    );
end Simple_ASIC;

architecture Behavioral of Simple_ASIC is

------------- Clock Generator -------------
component Clock_Generator
    port (
        clk_source: in std_logic;
        clk_out: out std_logic
    );
end component;
    
------------- 7 Segment Decoder -------------
component Seven_Segment_Decoder
    port ( 
        input: in std_logic_vector (3 downto 0);
        output: out std_logic_vector (7 downto 0)
    );      
end component;

------------- Mod 8 Counter -------------
component Mod_8_Counter
    port (
        Clk, Rst: in std_logic;
        output: out std_logic_vector (3 downto 0)
    );
end component;
  
------------- Ring Counter 8 bit -------------
component Ring_Counter_8_bit
    port (
        Clk, Rst: in std_logic ;
        output: out std_logic_vector (7 downto 0)
    );
end component;

signal Keluaran_Clock_Generator: std_logic;
signal Keluaran_Seven_Segment_Decoder: std_logic_vector (7 downto 0);
signal Keluaran_Mod_8_Counter: std_logic_vector (3 downto 0);
signal Keluaran_Ring_Counter_8_bit: std_logic_vector (7 downto 0);
signal Keluaran_rst: std_logic;

begin
comp1: Clock_Generator port map (Clk,Keluaran_Clock_Generator);  
comp2: Mod_8_Counter port map (Keluaran_Clock_Generator,Rst,Keluaran_Mod_8_Counter);
comp3: Ring_Counter_8_bit port map (Keluaran_Clock_Generator,Rst,Keluaran_Ring_Counter_8_bit);
comp4: Seven_Segment_Decoder port map (Keluaran_Mod_8_Counter,Keluaran_Seven_Segment_Decoder);
seg <= Keluaran_Seven_Segment_Decoder;
comA <= Keluaran_Ring_Counter_8_bit;


end Behavioral;
