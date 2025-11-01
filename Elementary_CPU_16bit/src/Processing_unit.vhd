----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 01/17/2024 05:38:12 PM
-- Design Name: 
-- Module Name: Processing_unit - Behavioral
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

entity Processing_unit is
    Port ( data_in : IN STD_LOGIC_VECTOR (15 DOWNTO 0);
            clk : IN STD_LOGIC;
            ce : IN STD_LOGIC;
            rst : IN STD_LOGIC;
            load_R1 : IN STD_LOGIC;
            load_accu : IN STD_LOGIC;
            load_carry : IN STD_LOGIC;
            init_carry : IN STD_LOGIC;
            sel_UAL : IN STD_LOGIC_VECTOR (2 DOWNTO 0);
            data_out : OUT STD_LOGIC_VECTOR (15 DOWNTO 0);
            carry : OUT STD_LOGIC);
end Processing_unit;

architecture Behavioral of Processing_unit is

component UAL is
    Port ( sel_op : in std_logic_vector (2 downto 0);
           R1 : in STD_LOGIC_VECTOR (15 downto 0);
           ACCU : in STD_LOGIC_VECTOR (15 downto 0);
           S : out STD_LOGIC_VECTOR (15 downto 0);
           carry : out STD_LOGIC);
end component;

component Registre_16bits is
  Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           load : in STD_LOGIC;
           ce : in STD_LOGIC;
           idata : in STD_LOGIC_VECTOR (15 downto 0);
           odata : out STD_LOGIC_VECTOR (15 downto 0));
end component;

component Registre_1bit is
  Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           load : in STD_LOGIC;
           ce : in STD_LOGIC;
           init : in STD_LOGIC;
           idata : in STD_LOGIC;
           odata : out STD_LOGIC);
end component;

--input signals
signal s_clk ,s_rst, s_ce, s_load_R1, s_load_ACCU : std_logic;

--output signals
signal s_carry_out: std_logic ;
signal s_S : STD_LOGIC_VECTOR (15 downto 0);

-- UAL signals
signal s_sel_op : std_logic_vector (2 downto 0);
signal s_R1: STD_LOGIC_VECTOR (15 downto 0) ;
signal s_ACCU: STD_LOGIC_VECTOR (15 downto 0) ;

-- R1 signals
signal s_idata_R1: STD_LOGIC_VECTOR (15 downto 0);

--carry signals
signal s_carry_in, s_load_carry, s_init: std_logic ;


begin

s_clk <= clk;
s_rst <= rst;
s_ce <= ce;
s_load_R1 <= load_R1;
s_load_ACCU <= load_ACCU;
s_load_carry <= load_carry;
s_init <= init_carry;
s_sel_op <= sel_UAL;
s_idata_R1 <= data_in;
data_out <= s_ACCU;
carry <= s_carry_out;

R1: Registre_16bits
port map(clk => s_clk,
                rst => s_rst,
                ce => s_ce,
                load =>s_load_R1,
                idata => s_idata_R1,
                odata => s_R1);
                
 ACCU: Registre_16bits
port map(clk => s_clk,
                rst => s_rst,
                ce => s_ce,
                load =>s_load_ACCU,
                idata => s_S,
                odata => s_ACCU); 
             
inst_carry: Registre_1bit

port map(clk => s_clk,
                rst => s_rst,
                ce => s_ce,
                init => s_init,
                load =>s_load_carry,
                idata => s_carry_in,
                odata => s_carry_out);             
inst_UAL: UAL                
port map(sel_op => s_sel_op,
                R1 => s_R1,
                ACCU => s_ACCU,
                carry =>s_carry_in,
                S => s_S);
                  

end Behavioral;
