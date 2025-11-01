----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 19.01.2024 19:49:39
-- Design Name: 
-- Module Name: RAM_SP_64_8 - Behavioral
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
use IEEE.math_real.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity RAM_SP_64_8 is
        GENERIC (
            NbBits : INTEGER := 16;
            Nbadr : INTEGER := 6);
        PORT (
            add : IN STD_LOGIC_VECTOR ((Nbadr - 1) DOWNTO 0);
            data_in : IN STD_LOGIC_VECTOR ((NbBits - 1) DOWNTO 0);
            r_w : IN STD_LOGIC;
            enable : IN STD_LOGIC;
            clk : IN STD_LOGIC;
            ce : IN STD_LOGIC;
            data_out : OUT STD_LOGIC_VECTOR ((NbBits - 1) DOWNTO 0)
        );
end RAM_SP_64_8;

architecture Behavioral of RAM_SP_64_8 is
constant RAM_SIZE: integer := 2**Nbadr;

TYPE ram_type IS ARRAY (0 TO RAM_SIZE -1) OF std_logic_vector((NbbITS-1) DOWNTO 0);
signal memory : ram_type;

begin

process( clk)

begin
    if (clk='1' and clk'event) then
        if (ce='1') then
            if (enable ='1') then 
                if (r_w ='0') then
                    data_out <= memory(to_integer(UNSIGNED(add)));
                else 
                    memory(to_integer(UNSIGNED(add))) <= data_in;
                 end if;
              end if;
         end if;
         
        end if;
     end process;

end Behavioral;
