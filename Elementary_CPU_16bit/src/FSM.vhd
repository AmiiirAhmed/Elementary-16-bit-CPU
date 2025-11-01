----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.01.2024 21:09:08
-- Design Name: 
-- Module Name: FSM - Behavioral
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

entity FSM is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           ce : in STD_LOGIC;
           carry : in STD_LOGIC;
           code_op : in STD_LOGIC_VECTOR (1 downto 0);
           boot: in std_logic ;
           RW: out std_logic;
           load_carry: out std_logic;
           load_R1: out std_logic;
           load_ACCU: out std_logic;
           init_carry : out std_logic;
           sel_op : out std_logic;
           enable_pc: out std_logic;
           load_pc: out std_logic;
           commande_mux: out std_logic;
           clear_pc: out std_logic;
           enable_memory : out std_logic;
           load_RI: out std_logic);
end FSM;

architecture Behavioral of FSM is

type state_FSM is (init,fetch_ins,fetch_ins_dly,decode,fetch_op,fetch_op_dly,exe_nor_add,exe_jcc, store, store_dly);
SIGNAL current_state : state_FSM;
SIGNAL next_state : state_FSM;
begin

registre: PROCESS (CLK, rst)
BEGIN
    IF RST = '1' THEN
            current_state <= INIT;
    ELSIF (CLK'EVENT AND CLK = '1') THEN
            current_state <= next_state;
    END IF;
END PROCESS registre;


next_state_determination: PROCESS (current_state, code_op, carry, ce, boot)
BEGIN
    CASE current_state IS
        WHEN init =>
                if (boot ='1') then next_state <= init;
                else next_state <= fetch_ins;
                end if;
        WHEN fetch_ins =>
                next_state <= fetch_ins_dly;  
        WHEN fetch_ins_dly =>
                next_state <= decode;
        WHEN decode =>
                IF (code_op = "00" or code_op = "01"  ) THEN next_state <= fetch_op ;
                elsif code_op = "11" then next_state <= exe_jcc;
                elsif code_op = "10" then next_state <= store;
                end if;
          WHEN fetch_op =>
                next_state <= fetch_op_dly;
           WHEN fetch_op_dly => 
                next_state <= exe_nor_add;
             WHEN store =>
             next_state <= store_dly;
--         WHEN store_dly =>
--              next_state <= fetch_ins;  
         WHEN OTHERS=> next_state <= fetch_ins;
       END CASE;
END PROCESS next_state_determination;

outputs_determination: PROCESS (current_state, code_op, carry, ce)
    BEGIN
        CASE current_state IS
        
            WHEN INIT => clear_pc<= '1' ; enable_pc <= '0'; load_pc <= '0';load_RI <= '0'; commande_mux <= '0';
                 load_R1 <= '0'; load_ACCU <= '0'; sel_op <= '0'; init_carry <= '1' ; load_carry <= '0';
                 enable_memory <= '0'; RW <= '0';
                 
            WHEN fetch_ins => clear_pc<= '0' ; enable_pc <= '0'; load_pc <= '0';load_RI <= '0'; commande_mux <= '0';
                 load_R1 <= '0'; load_ACCU <= '0'; sel_op <= '0'; init_carry <= '0' ; load_carry <= '0';
                 enable_memory <= '1'; RW <= '0';
                 
            WHEN fetch_ins_dly => clear_pc<= '0' ; enable_pc <= '0'; load_pc <= '0';load_RI <= '1'; commande_mux <= '0';
                 load_R1 <= '0'; load_ACCU <= '0'; sel_op <= '0'; init_carry <= '0' ; load_carry <= '0';
                 enable_memory <= '1'; RW <= '0';
                 
            WHEN decode => clear_pc<= '0' ; enable_pc <= '0'; load_pc <= '0';load_RI <= '0'; commande_mux <= '1';
                 load_R1 <= '0'; load_ACCU <= '0'; sel_op <= '0'; init_carry <= '0' ; load_carry <= '0';
                 enable_memory <= '0'; RW <= '0';
                
            WHEN fetch_op => clear_pc<= '0' ; enable_pc <= '0'; load_pc <= '0';load_RI <= '0'; commande_mux <= '1';
                 load_R1 <= '1'; load_ACCU <= '0'; sel_op <= '0'; init_carry <= '0' ; load_carry <= '0';
                 enable_memory <= '1'; RW <= '0';
                     
            WHEN fetch_op_dly => clear_pc<= '0' ; enable_pc <= '0'; load_pc <= '0';load_RI <= '0'; commande_mux <= '1';
                 load_R1 <= '1'; load_ACCU <= '0'; sel_op <= '0'; init_carry <= '0' ; load_carry <= '0';
                 enable_memory <= '1'; RW <= '0';
                 
             WHEN exe_nor_add => clear_pc<= '0' ; enable_pc <= '1'; load_pc <= '0';load_RI <= '0'; commande_mux <= '1';
                 load_R1 <= '0'; load_ACCU <= '1'; sel_op <= code_op(0) ; init_carry <= '0' ; load_carry <= code_op(0);
                 enable_memory <= '0'; RW <= '0';    
                
                
            WHEN exe_jcc => clear_pc<= '0' ; enable_pc <= carry ; load_pc <= not carry ;load_RI <= '1'; commande_mux <= '1';
                 load_R1 <= '0'; load_ACCU <= '0'; sel_op <= '0' ; init_carry <= carry ; load_carry <= '0';
                 enable_memory <= '0'; RW <= '0';   
                
                
            WHEN store => clear_pc<= '0' ; enable_pc <= '0'; load_pc <= '0';load_RI <= '0'; commande_mux <= '1';
                 load_R1 <= '0'; load_ACCU <= '0'; sel_op <= '0'; init_carry <= '0' ; load_carry <= '0';
                 enable_memory <= '1'; RW <= '1';
                 
             WHEN store_dly => clear_pc<= '0' ; enable_pc <= '1'; load_pc <= '0';load_RI <= '0'; commande_mux <= '1';
                 load_R1 <= '0'; load_ACCU <= '0'; sel_op <= '0'; init_carry <= '0' ; load_carry <= '0';
                 enable_memory <= '1'; RW <= '0';       
            
                   
        END CASE;
    END PROCESS outputs_determination;

end Behavioral;
