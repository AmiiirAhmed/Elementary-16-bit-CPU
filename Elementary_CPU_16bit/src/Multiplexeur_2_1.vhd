----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 22.01.2024 10:20:03
-- Design Name: 
-- Module Name: Multiplexeur_2_1 - Behavioral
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

entity Multiplexeur_2_1 is
    Port ( E1 : in STD_LOGIC_VECTOR (5 downto 0);
           E2 : in STD_LOGIC_VECTOR (5 downto 0);
           commande_mux : in STD_LOGIC;
           S: out STD_LOGIC_VECTOR (5 downto 0));
end Multiplexeur_2_1;

architecture Behavioral of Multiplexeur_2_1 is

begin

process(E1, E2, commande_mux)
begin
    if(commande_mux='0') then
        S <= E1;
     else
        S <= E2 ;
      end if;
      
 end process;


end Behavioral;
