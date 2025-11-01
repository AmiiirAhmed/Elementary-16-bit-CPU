

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Registre_1bit is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           load : in STD_LOGIC;
           ce : in STD_LOGIC;
           init: in std_logic ;
           idata : in STD_LOGIC;
           odata : out STD_LOGIC);
end Registre_1bit;

architecture Behavioral of Registre_1bit is

begin

    process(clk,rst)
    
    begin
    
        if (rst='1') then 
          odata <='0';
        elsif(clk'event and clk='1')then
           if (ce = '1') then
             if (init = '1') then
                odata <='0';
               elsif (load ='1') then
                    odata <= idata;
           end if;
           end if;
        end if;
               
     end process;

end Behavioral;

