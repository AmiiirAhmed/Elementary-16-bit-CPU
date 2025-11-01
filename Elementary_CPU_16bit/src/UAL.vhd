----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 01/17/2024 05:58:32 PM
-- Design Name: 
-- Module Name: UAL - Behavioral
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

entity UAL is
    Port ( sel_op : in std_logic_vector (2 downto 0);
           R1 : in STD_LOGIC_VECTOR (15 downto 0);
           ACCU : in STD_LOGIC_VECTOR (15 downto 0);
           S : out STD_LOGIC_VECTOR (15 downto 0);
           carry : out STD_LOGIC);
end UAL;

architecture Behavioral of UAL is

signal s_add: std_logic_vector(16 downto 0) := (others => '0') ;

begin

process( R1, ACCU)
begin
        s_add <= std_logic_vector(resize(unsigned(R1), 17)+ resize(unsigned(ACCU), 17));
 end process;

process(sel_op, R1, ACCU, s_add)

begin

    if (sel_op= "000") then
        S <= R1 NOR ACCU;
        carry <= '0';
    elsif (sel_op= "001") then
        --s_add <= std_logic_vector(resize(unsigned(R1), 17)+ resize(unsigned(ACCU), 17));
        S <= s_add(15 downto 0) ;
        carry <= s_add(16);
     end if;
end process;


end Behavioral;
