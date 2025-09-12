library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Ring_Counter_8_bit is
    Port (
        Clk,Rst: in std_logic;
        output: out std_logic_vector (7 downto 0)
    );
end Ring_Counter_8_bit;

architecture Behavioral of Ring_Counter_8_bit is

signal q_tmp: std_logic_vector(7 downto 0):= "11111110";

begin
    process(clk,rst)
    begin
        if rst = '1' then q_tmp <= "11111110";
        elsif rising_edge (clk) then
            q_tmp(1) <= q_tmp(0);
            q_tmp(2) <= q_tmp(1);
            q_tmp(3) <= q_tmp(2);
            q_tmp(4) <= q_tmp(3);
            q_tmp(5) <= q_tmp(4);
            q_tmp(6) <= q_tmp(5);
            q_tmp(7) <= q_tmp(6);
            q_tmp(0) <= q_tmp(7);
        end if;
    end process;
    output <= q_tmp;

end Behavioral;
