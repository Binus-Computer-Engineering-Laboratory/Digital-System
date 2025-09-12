library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.all;
use IEEE.STD_LOGIC_UNSIGNED.all;

entity Mod_8_Counter is
    Port (
        Clk,Rst: in std_logic;
        output: out std_logic_vector (3 downto 0)
    );
end Mod_8_Counter;

architecture Behavioral of Mod_8_Counter is

signal count : std_logic_vector(3 downto 0);

begin
    process(Clk,Rst)
    begin
        if (Rst = '1' or count >=8) then count <= "0000";
        elsif (Clk'event and Clk = '1') then count <= count + 1;
        end if;
    end process;
    output <= count;

end Behavioral;
