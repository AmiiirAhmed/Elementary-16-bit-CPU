----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.01.2024 15:44:31
-- Design Name: 
-- Module Name: tb_UAL - Behavioral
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

entity tb_UAL is
--  Port ( );
end tb_UAL;

architecture Behavioral of tb_UAL is 
component UAL is
    Port ( sel_op : in std_logic_vector (2 downto 0);
           R1 : in STD_LOGIC_VECTOR (15 downto 0);
           ACCU : in STD_LOGIC_VECTOR (15 downto 0);
           S : out STD_LOGIC_VECTOR (15 downto 0);
           carry : out STD_LOGIC);
end component;

signal s_sel_op : std_logic_vector (2 downto 0);
signal s_carry: std_logic ;
signal s_R1: STD_LOGIC_VECTOR (15 downto 0) := (others => '0'); 
signal s_ACCU: STD_LOGIC_VECTOR (15 downto 0) := STD_LOGIC_VECTOR(to_unsigned(0,16)); 
signal s_S : STD_LOGIC_VECTOR (15 downto 0);

begin

s_sel_op <= "000", "001" after 123ns;

s_R1 <= STD_LOGIC_VECTOR(unsigned(s_R1)+1) after 10 ns;
s_ACCU <= STD_LOGIC_VECTOR(unsigned(s_ACCU)+1) after 10 ns;
--s_load <= '1';

inst_ual: UAL

port map(sel_op => s_sel_op,
                R1 => s_R1,
                ACCU => s_ACCU,
                carry =>s_carry,
                S => s_S);

end Behavioral;
