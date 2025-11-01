----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 24.01.2024 10:15:39
-- Design Name: 
-- Module Name: registre_RI - Behavioral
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

entity registre_RI is
port(
    clk : in STD_LOGIC;
       rst : in STD_LOGIC;
       load : in STD_LOGIC;
       ce : in STD_LOGIC;
       idata : in STD_LOGIC_VECTOR (15 downto 0);
       code_op: out std_logic_vector(1 downto 0);
       add: out std_logic_vector(5 downto 0));
end registre_RI;

architecture Behavioral of registre_RI is

begin

    process(clk,rst)
    
    begin
    
        if (rst='1') then 
          code_op <=(others => '0');
          add <=(others => '0');
        elsif(clk'event and clk='1')then
           if (ce = '1') then
               if (load ='1') then
                      code_op <= idata(15 downto 14);
                      add <= idata(5 downto 0);
               end if;
           end if;
           
          
        end if;
               
     end process;

end Behavioral;
