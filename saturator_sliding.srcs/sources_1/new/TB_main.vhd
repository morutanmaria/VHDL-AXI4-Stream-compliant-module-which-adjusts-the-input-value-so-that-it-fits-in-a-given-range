----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 20.11.2025 19:57:12
-- Design Name: 
-- Module Name: TB_main - Behavioral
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
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity TB_main is
--  Port ( );
end TB_main;

architecture Behavioral of TB_main is
component main is
    Generic (WINDOW_SIZE : INTEGER := 5);
      Port ( 
      aclk : IN STD_LOGIC;
      s_axis_val_in_tvalid : IN STD_LOGIC;
      s_axis_val_in_tready : OUT STD_LOGIC;
      s_axis_val_in_tdata : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
      s_axis_max_tvalid : IN STD_LOGIC;
      s_axis_max_tready : OUT STD_LOGIC;
      s_axis_max_tdata : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
      s_axis_min_tvalid : IN STD_LOGIC;
      s_axis_min_tready : OUT STD_LOGIC;
      s_axis_min_tdata : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
      m_axis_sum_out_tvalid : OUT STD_LOGIC;
      m_axis_sum_out_tready : IN STD_LOGIC;
      m_axis_sum_out_tdata : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
      );
end component;

constant clk_period : time := 10 ns;
constant WINDOW_SIZE_C : INTEGER := 5;
signal aclk : STD_LOGIC := '0';
signal s_axis_val_in_tvalid, s_axis_max_tvalid, s_axis_min_tvalid : std_logic := '0';
signal s_axis_val_in_tready, s_axis_max_tready, s_axis_min_tready : std_logic := '0';
signal s_axis_val_in_tdata, s_axis_max_tdata, s_axis_min_tdata : std_logic_vector(31 downto 0) := (others => '0');
signal m_axis_sum_out_tvalid : std_logic;
signal m_axis_sum_out_tready : std_logic := '1';
signal m_axis_sum_out_tdata : std_logic_vector(31 downto 0);
begin
uut: main Generic map (WINDOW_SIZE => WINDOW_SIZE_C)
    Port map ( 
    aclk => aclk,
    s_axis_val_in_tvalid => s_axis_val_in_tvalid,
    s_axis_val_in_tready => s_axis_val_in_tready,
    s_axis_val_in_tdata => s_axis_val_in_tdata,
    
    s_axis_max_tvalid => s_axis_max_tvalid,
    s_axis_max_tready => s_axis_max_tready,
    s_axis_max_tdata => s_axis_max_tdata,
    s_axis_min_tvalid => s_axis_min_tvalid,
    s_axis_min_tready => s_axis_min_tready,
    s_axis_min_tdata => s_axis_min_tdata,
    
    m_axis_sum_out_tvalid => m_axis_sum_out_tvalid,
    m_axis_sum_out_tready => m_axis_sum_out_tready,
    m_axis_sum_out_tdata => m_axis_sum_out_tdata
);

clk_process: process
begin
    aclk <= '0';
    wait for clk_period / 2;
    aclk <= '1';
    wait for clk_period / 2;
end process;

test_process : process
begin
s_axis_max_tdata <= x"00000010";
s_axis_min_tdata <= x"00000001";

wait until rising_edge(aclk) and m_axis_sum_out_tready = '1';
    s_axis_val_in_tdata <= x"00002200"; 
    
    s_axis_val_in_tvalid <= '1';
    s_axis_max_tvalid <= '1';
    s_axis_min_tvalid <= '1';
    
    wait until rising_edge(aclk) and
    s_axis_val_in_tready = '1' and
    s_axis_max_tready = '1' and
    s_axis_min_tready = '1';
    
    s_axis_val_in_tvalid <= '0';
    s_axis_max_tvalid <= '0';
    s_axis_min_tvalid <= '0';

    wait until rising_edge(aclk) and m_axis_sum_out_tvalid = '1';

wait until rising_edge(aclk) and m_axis_sum_out_tready = '1';
    s_axis_val_in_tdata <= x"00000002"; 
    
    s_axis_val_in_tvalid <= '1';
    s_axis_max_tvalid <= '1';
    s_axis_min_tvalid <= '1';
    
    wait until rising_edge(aclk) and
    s_axis_val_in_tready = '1' and
    s_axis_max_tready = '1' and
    s_axis_min_tready = '1';
    
    s_axis_val_in_tvalid <= '0';
    s_axis_max_tvalid <= '0';
    s_axis_min_tvalid <= '0';

    wait until rising_edge(aclk) and m_axis_sum_out_tvalid = '1';
    
wait until rising_edge(aclk) and m_axis_sum_out_tready = '1';
    s_axis_val_in_tdata <= x"00000003"; 
    
    s_axis_val_in_tvalid <= '1';
    s_axis_max_tvalid <= '1';
    s_axis_min_tvalid <= '1';
    
    wait until rising_edge(aclk) and
    s_axis_val_in_tready = '1' and
    s_axis_max_tready = '1' and
    s_axis_min_tready = '1';
    
    s_axis_val_in_tvalid <= '0';
    s_axis_max_tvalid <= '0';
    s_axis_min_tvalid <= '0';

    wait until rising_edge(aclk) and m_axis_sum_out_tvalid = '1';

wait until rising_edge(aclk) and m_axis_sum_out_tready = '1';
    s_axis_val_in_tdata <= x"00000004"; 
    
    s_axis_val_in_tvalid <= '1';
    s_axis_max_tvalid <= '1';
    s_axis_min_tvalid <= '1';
    
    wait until rising_edge(aclk) and
    s_axis_val_in_tready = '1' and
    s_axis_max_tready = '1' and
    s_axis_min_tready = '1';
    
    s_axis_val_in_tvalid <= '0';
    s_axis_max_tvalid <= '0';
    s_axis_min_tvalid <= '0';

    wait until rising_edge(aclk) and m_axis_sum_out_tvalid = '1';

wait until rising_edge(aclk) and m_axis_sum_out_tready = '1';
    s_axis_val_in_tdata <= x"00000005"; 
    
    s_axis_val_in_tvalid <= '1';
    s_axis_max_tvalid <= '1';
    s_axis_min_tvalid <= '1';
    
    wait until rising_edge(aclk) and
    s_axis_val_in_tready = '1' and
    s_axis_max_tready = '1' and
    s_axis_min_tready = '1';
    
    s_axis_val_in_tvalid <= '0';
    s_axis_max_tvalid <= '0';
    s_axis_min_tvalid <= '0';

    wait until rising_edge(aclk) and m_axis_sum_out_tvalid = '1';

wait until rising_edge(aclk) and m_axis_sum_out_tready = '1';
    s_axis_val_in_tdata <= x"00000006"; 
    
    s_axis_val_in_tvalid <= '1';
    s_axis_max_tvalid <= '1';
    s_axis_min_tvalid <= '1';
    
    wait until rising_edge(aclk) and
    s_axis_val_in_tready = '1' and
    s_axis_max_tready = '1' and
    s_axis_min_tready = '1';
    
    s_axis_val_in_tvalid <= '0';
    s_axis_max_tvalid <= '0';
    s_axis_min_tvalid <= '0';

    wait until rising_edge(aclk) and m_axis_sum_out_tvalid = '1';
wait; 
end process;
end Behavioral;
