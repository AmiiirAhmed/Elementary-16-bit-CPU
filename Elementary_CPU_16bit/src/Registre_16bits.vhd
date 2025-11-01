----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 01/17/2024 05:40:46 PM
-- Design Name: 
-- Module Name: registre - Behavioral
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
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Registre_16bits is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           load : in STD_LOGIC;
           ce : in STD_LOGIC;
           idata : in STD_LOGIC_VECTOR (15 downto 0);
           odata : out STD_LOGIC_VECTOR (15 downto 0));
end Registre_16bits;

architecture Behavioral of Registre_16bits is

begin

    process(clk,rst)
    
    begin
    
        if (rst='1') then 
          odata <=(others => '0');
        elsif(clk'event and clk='1')then
           if (ce = '1') then
               if (load ='1') then
                      odata <= idata;
               end if;
           end if;
           
          
        end if;
               
     end process;

end Behavioral;
