----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 14.11.2025 10:51:01
-- Design Name: 
-- Module Name: TB_window - Behavioral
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

entity TB_window is
--  Port ( );
end TB_window;

architecture Behavioral of TB_window is
component sliding_window is
Generic (
    WINDOW_SIZE : INTEGER := 5
    );
port (aclk : IN STD_LOGIC;
    s_axis_val_tvalid : IN STD_LOGIC;
    s_axis_val_tready : OUT STD_LOGIC;
    s_axis_val_tdata : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
    m_axis_sum_tvalid : OUT STD_LOGIC;
    m_axis_sum_tready : IN STD_LOGIC;
    m_axis_sum_tdata : OUT STD_LOGIC_VECTOR(31 DOWNTO 0));
end component;

constant clk_period : time := 10 ns;
constant WINDOW_SIZE_C : INTEGER := 5;
signal aclk : std_logic := '0';
signal s_axis_val_tvalid : std_logic := '0';
signal s_axis_val_tready : std_logic := '0';
signal s_axis_val_tdata : std_logic_vector(31 downto 0) := (others => '0');
signal m_axis_sum_tvalid : std_logic;
signal m_axis_sum_tready : std_logic := '1';
signal m_axis_sum_tdata : std_logic_vector(31 downto 0);
   
begin
uut: sliding_window Generic map (WINDOW_SIZE => WINDOW_SIZE_C) port map (
    aclk => aclk,
    s_axis_val_tvalid => s_axis_val_tvalid,
    s_axis_val_tready => s_axis_val_tready,
    s_axis_val_tdata => s_axis_val_tdata,
    m_axis_sum_tvalid => m_axis_sum_tvalid,
    m_axis_sum_tready => m_axis_sum_tready,
    m_axis_sum_tdata => m_axis_sum_tdata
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
s_axis_val_tvalid <= '0';
wait until rising_edge(aclk);

    wait until rising_edge(aclk) and m_axis_sum_tready = '1';
    s_axis_val_tdata <= x"00000001"; 
    s_axis_val_tvalid <= '1';
    wait until rising_edge(aclk) and s_axis_val_tready = '1';
    s_axis_val_tvalid <= '0';
    wait until rising_edge(aclk) and m_axis_sum_tvalid = '1';
    wait until rising_edge(aclk);

    wait until rising_edge(aclk) and m_axis_sum_tready = '1';
    s_axis_val_tdata <= x"00000002"; 
    s_axis_val_tvalid <= '1';
    wait until rising_edge(aclk) and s_axis_val_tready = '1';
    s_axis_val_tvalid <= '0';
    wait until rising_edge(aclk) and m_axis_sum_tvalid = '1';
    wait until rising_edge(aclk);
    
    wait until rising_edge(aclk) and m_axis_sum_tready = '1';
    s_axis_val_tdata <= x"00000003"; 
    s_axis_val_tvalid <= '1';
    wait until rising_edge(aclk) and s_axis_val_tready = '1';
    s_axis_val_tvalid <= '0';
    wait until rising_edge(aclk) and m_axis_sum_tvalid = '1';
    wait until rising_edge(aclk);
    
    wait until rising_edge(aclk) and m_axis_sum_tready = '1';
    s_axis_val_tdata <= x"00000004"; 
    s_axis_val_tvalid <= '1';
    wait until rising_edge(aclk) and s_axis_val_tready = '1';
    s_axis_val_tvalid <= '0';
    wait until rising_edge(aclk) and m_axis_sum_tvalid = '1';
    wait until rising_edge(aclk);
    
    wait until rising_edge(aclk) and m_axis_sum_tready = '1';
    s_axis_val_tdata <= x"00000005"; 
    s_axis_val_tvalid <= '1';
    wait until rising_edge(aclk) and s_axis_val_tready = '1';
    s_axis_val_tvalid <= '0';
    wait until rising_edge(aclk) and m_axis_sum_tvalid = '1';
    wait until rising_edge(aclk);
    
    wait until rising_edge(aclk) and m_axis_sum_tready = '1';
    s_axis_val_tdata <= x"00000006"; 
    s_axis_val_tvalid <= '1';
    wait until rising_edge(aclk) and s_axis_val_tready = '1';
    s_axis_val_tvalid <= '0';
    wait until rising_edge(aclk) and m_axis_sum_tvalid = '1';
    wait until rising_edge(aclk);
    
    wait until rising_edge(aclk) and m_axis_sum_tready = '1';
    s_axis_val_tdata <= x"00000007"; 
    s_axis_val_tvalid <= '1';
    wait until rising_edge(aclk) and s_axis_val_tready = '1';
    s_axis_val_tvalid <= '0';
    wait until rising_edge(aclk) and m_axis_sum_tvalid = '1';
    wait until rising_edge(aclk);
    
    wait until rising_edge(aclk) and m_axis_sum_tready = '1';
    s_axis_val_tdata <= x"00000008"; 
    s_axis_val_tvalid <= '1';
    wait until rising_edge(aclk) and s_axis_val_tready = '1';
    s_axis_val_tvalid <= '0';
    wait until rising_edge(aclk) and m_axis_sum_tvalid = '1';
    wait until rising_edge(aclk);
    
    wait until rising_edge(aclk) and m_axis_sum_tready = '1';
    s_axis_val_tdata <= x"00000009"; 
    s_axis_val_tvalid <= '1';
    wait until rising_edge(aclk) and s_axis_val_tready = '1';
    s_axis_val_tvalid <= '0';
    wait until rising_edge(aclk) and m_axis_sum_tvalid = '1';
    wait until rising_edge(aclk);

wait;
end process;

end Behavioral;
