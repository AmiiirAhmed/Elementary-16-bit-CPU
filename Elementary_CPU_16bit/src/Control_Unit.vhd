----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.01.2024 21:06:09
-- Design Name: 
-- Module Name: Control_Unit - Behavioral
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

entity Control_Unit is
       GENERIC (RAM_ADR_WIDTH : INTEGER := 6);
        PORT (
            clk : IN STD_LOGIC;
            ce : IN STD_LOGIC;
            rst : IN STD_LOGIC;
            carry : IN STD_LOGIC;
            boot : IN STD_LOGIC;
            data_in : IN STD_LOGIC_VECTOR (15 DOWNTO 0);
            adr : OUT STD_LOGIC_VECTOR (RAM_ADR_WIDTH - 1 DOWNTO 0);
            clear_carry : OUT STD_LOGIC;
            enable_mem : OUT STD_LOGIC;
            load_R1 : OUT STD_LOGIC;
            load_accu : OUT STD_LOGIC;
            load_carry : OUT STD_LOGIC;
            sel_UAL : OUT STD_LOGIC;
            w_mem : OUT STD_LOGIC);
    END Control_Unit;




architecture Behavioral of Control_Unit is

component FSM is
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
end component;

component Counter_Prog is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           data_RI : in STD_LOGIC_VECTOR (5 downto 0);
           ce : in STD_LOGIC;
           enable_pc : in STD_LOGIC;
           clear_pc : in STD_LOGIC;
           load_pc : in STD_LOGIC;
           data_out : out STD_LOGIC_VECTOR (5 downto 0));
end component;

component Registre_RI is
  Port ( clk : in STD_LOGIC;
       rst : in STD_LOGIC;
       load : in STD_LOGIC;
       ce : in STD_LOGIC;
       idata : in STD_LOGIC_VECTOR (15 downto 0);
       code_op: out std_logic_vector(1 downto 0);
       add: out std_logic_vector(5 downto 0));
end component;

component Multiplexeur_2_1 is
    Port ( E1 : in STD_LOGIC_VECTOR (5 downto 0);
           E2 : in STD_LOGIC_VECTOR (5 downto 0);
           commande_mux : in STD_LOGIC;
           S: out STD_LOGIC_VECTOR (5 downto 0));
end component;

--input signals
signal s_clk, s_rst, s_ce, s_carry: std_logic ;
signal s_data  :STD_LOGIC_VECTOR (15 downto 0);



-- RI signal
signal s_data_in_RI:STD_LOGIC_VECTOR (15 downto 0);
signal s_data_out_RI:STD_LOGIC_VECTOR (15 downto 0);

--PC signals

signal s_data_out_PC :STD_LOGIC_VECTOR (5 downto 0);
signal s_data_in_PC :STD_LOGIC_VECTOR (5 downto 0);

--FSM signals
signal s_RW, s_load_carry, s_load_R1, s_load_ACCU, s_load_RI, s_clear_pc : std_logic;
signal s_init_carry, s_sel_op, s_load_PC, s_commande_mux, s_enable_pc, s_enable_memory  : std_logic; 
signal s_code_op  :STD_LOGIC_VECTOR (1 downto 0) ;
signal s_boot: std_logic;

--output signals
signal s_adr  :STD_LOGIC_VECTOR (5 downto 0);


begin
--input signals

s_clk <= clk;
s_rst <= rst;
s_ce <= ce;
s_carry <= carry;
s_data_in_RI <= data_in ;
s_boot <= boot;
adr <= s_adr;
sel_UAL <= s_sel_op;
clear_carry <= s_init_carry;
enable_mem <= s_enable_memory;
load_R1 <= s_load_R1;
load_accu <= s_load_accu;
load_carry <= s_load_carry;
w_mem <= s_RW;





inst_FSM: FSM
port map(clk => s_clk,
        ce => s_ce,
        rst => s_rst,
        carry => s_carry,
        boot => s_boot,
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
        
PC: Counter_Prog
port map(clk => s_clk,
        ce => s_ce,
        rst => s_rst,
        data_out => s_data_out_PC,
        data_RI => s_data_in_PC,
        clear_pc => s_clear_pc,
        load_pc => s_load_pc,
        enable_pc => s_enable_pc);
        
RI: Registre_RI
port map(clk => s_clk,
                rst => s_rst,
                ce => s_ce,
                load =>s_load_RI,
                idata => s_data_in_RI,
                code_op => s_code_op,
                add => s_data_in_PC);
                
Mux: Multiplexeur_2_1
port map( E1 => s_data_out_PC,          
                E2 => s_data_in_PC,
                commande_mux => s_commande_mux,
                S => s_adr);

end Behavioral;
