----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.01.2024 15:26:53
-- Design Name: 
-- Module Name: tb_Registe_16bits - Behavioral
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

entity tb_Registe_16bits is
--  Port ( );
end tb_Registe_16bits;

architecture Behavioral of tb_Registe_16bits is

component Registre_16bits is
  Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           load : in STD_LOGIC;
           ce : in STD_LOGIC;
           idata : in STD_LOGIC_VECTOR (15 downto 0);
           odata : out STD_LOGIC_VECTOR (15 downto 0));
end component;
signal s_clk :  std_logic:= '0';
signal s_rst, s_ce, s_load : std_logic;
signal s_carry: std_logic ;
signal s_idata: STD_LOGIC_VECTOR (15 downto 0) := (others => '0'); 
signal s_odata : STD_LOGIC_VECTOR (15 downto 0);

begin

s_rst <= '1', '0' after 123ns;
s_clk <= not s_clk after 5ns;
s_ce <= '1';
s_idata <= STD_LOGIC_VECTOR(unsigned(s_idata)+1) after 10 ns;
s_load <= '0', '1' after 145 ns, '0' after 165 ns, '1' after 255 ns, '0' after 275 ns;
--s_load <= '1';

R1: Registre_16bits

port map(clk => s_clk,
                rst => s_rst,
                ce => s_ce,
                load =>s_load,
                idata => s_idata,
                odata => s_odata);

end Behavioral;
