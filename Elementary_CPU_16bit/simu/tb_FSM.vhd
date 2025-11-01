----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 19.01.2024 13:45:05
-- Design Name: 
-- Module Name: tb_FSM - Behavioral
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

entity tb_FSM is
--  Port ( );
end tb_FSM;

architecture Behavioral of tb_FSM is

component FSM is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           ce : in STD_LOGIC;
           carry : in STD_LOGIC;
           code_op : in STD_LOGIC_VECTOR (9 downto 0);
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
end component;

signal s_clk: std_logic :='1';
signal s_rst, s_ce, s_carry, s_RW, s_load_carry, s_load_R1, s_load_ACCU, s_load_RI, s_clear_pc : std_logic;
signal s_init_carry, s_sel_op, s_load_PC, s_commande_mux, s_enable_pc, s_enable_memory  : std_logic; 
signal s_code_op  :STD_LOGIC_VECTOR (9 downto 0);

begin

s_rst <= '1', '0' after 100ns;
s_clk <= not s_clk after 5ns;
s_ce <= '1';
s_carry <= '0';
s_code_op <= "0000000000", "0000000001" after 160 ns, "0000000010" after 230 ns, "0000000011" after 300 ns;


inst_FSM: FSM
port map(clk => s_clk,
        ce => s_ce,
        rst => s_rst,
        carry => s_carry,
        code_op => s_code_op,
        load_RI => s_load_RI,
        sel_op => s_sel_op,
        init_carry => s_init_carry,
        enable_memory => s_enable_memory,
        load_R1 => s_load_R1,
        load_accu => s_load_accu,
        load_carry => s_load_carry,
        commande_mux => s_commande_mux,
        RW => s_RW,
        clear_pc => s_clear_pc,
        load_pc => s_load_pc,
        enable_pc => s_enable_pc);
        

end Behavioral;
