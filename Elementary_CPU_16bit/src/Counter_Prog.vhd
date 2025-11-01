----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 22.01.2024 09:50:52
-- Design Name: 
-- Module Name: Counter_Prog - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Counter_Prog is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           data_RI : in STD_LOGIC_VECTOR (5 downto 0);
           ce : in STD_LOGIC;
           enable_pc : in STD_LOGIC;
           clear_pc : in STD_LOGIC;
           load_pc : in STD_LOGIC;
           data_out : out STD_LOGIC_VECTOR (5 downto 0));
end Counter_Prog;

architecture Behavioral of Counter_Prog is

signal s_adr : unsigned( 5 downto 0):= (others => '0' );

begin
process(clk,rst)
 begin
    if (rst ='1') then
        s_adr <=(others => '0' );
    elsif (clk'event and clk='1') then
        if(ce = '1') then
            if (clear_pc='1') then
                s_adr <= (others => '0');
            elsif (enable_pc ='1') then
                s_adr <= s_adr +1;
            elsif (load_pc ='1') then
                s_adr <= unsigned(data_RI);
            end if;      
       end if;
       data_out <= std_logic_vector(s_adr);
    end if;
                 
end process;

end Behavioral;
