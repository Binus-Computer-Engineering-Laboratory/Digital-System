library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Clock_Generator is
    Port (
        clk_source: in std_logic;
        clk_out: out std_logic
    );
end Clock_Generator;

architecture Behavioral of Clock_Generator is

signal count : integer :=0;
signal b : std_logic :='0';

begin
   
process(clk_source)     
begin
    if(rising_edge(clk_source)) then
        count <=count+1;
        if(count = 49999) then
            b <= not b;
            count <= 0;
        end if;
    end if;
clk_out<=b;
end process;

end Behavioral;
