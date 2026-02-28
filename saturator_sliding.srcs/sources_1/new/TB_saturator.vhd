----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 14.11.2025 10:51:01
-- Design Name: 
-- Module Name: TB_saturator - Behavioral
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

entity TB_saturator is
--  Port ( );
end TB_saturator;

architecture Behavioral of TB_saturator is
component saturator is
port (aclk : IN STD_LOGIC;
    s_axis_val_tvalid : IN STD_LOGIC;
    s_axis_val_tready : OUT STD_LOGIC;
    s_axis_val_tdata : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
    s_axis_max_tvalid : IN STD_LOGIC;
    s_axis_max_tready : OUT STD_LOGIC;
    s_axis_max_tdata : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
    s_axis_min_tvalid : IN STD_LOGIC;
    s_axis_min_tready : OUT STD_LOGIC;
    s_axis_min_tdata : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
    m_axis_result_tvalid : OUT STD_LOGIC;
    m_axis_result_tready : IN STD_LOGIC;
    m_axis_result_tdata : OUT STD_LOGIC_VECTOR(31 DOWNTO 0));
end component;

constant clk_period : time := 10 ns;
signal aclk : std_logic := '0';
signal s_axis_val_tvalid, s_axis_max_tvalid, s_axis_min_tvalid : std_logic := '0';
signal s_axis_val_tready, s_axis_max_tready, s_axis_min_tready : std_logic := '0';
signal s_axis_val_tdata, s_axis_max_tdata, s_axis_min_tdata : std_logic_vector(31 downto 0) := (others => '0');
signal m_axis_result_tvalid : std_logic;
signal m_axis_result_tready : std_logic := '1';
signal m_axis_result_tdata : std_logic_vector(31 downto 0);

begin
uut: saturator port map (
    aclk => aclk,
    s_axis_val_tvalid => s_axis_val_tvalid,
    s_axis_val_tready => s_axis_val_tready,
    s_axis_val_tdata => s_axis_val_tdata,
    s_axis_max_tvalid => s_axis_max_tvalid,
    s_axis_max_tready => s_axis_max_tready,
    s_axis_max_tdata => s_axis_max_tdata,
    s_axis_min_tvalid => s_axis_min_tvalid,
    s_axis_min_tready => s_axis_min_tready,
    s_axis_min_tdata => s_axis_min_tdata,
    m_axis_result_tvalid => m_axis_result_tvalid,
    m_axis_result_tready => m_axis_result_tready,
    m_axis_result_tdata => m_axis_result_tdata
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

for i in 1 to 20 loop
    wait until rising_edge(aclk) and m_axis_result_tready = '1';
    s_axis_val_tdata <= x"00002200"; 
    s_axis_max_tdata <= x"00020000";
    s_axis_min_tdata <= x"00000200";
    
    s_axis_val_tvalid <= '1';
    s_axis_max_tvalid <= '1';
    s_axis_min_tvalid <= '1';
    
    wait until rising_edge(aclk) and
    s_axis_val_tready = '1' and
    s_axis_max_tready = '1' and
    s_axis_min_tready = '1';
    
    s_axis_val_tvalid <= '0';
    s_axis_max_tvalid <= '0';
    s_axis_min_tvalid <= '0';

    wait until rising_edge(aclk) and m_axis_result_tvalid = '1';

end loop;

for i in 21 to 40 loop
    wait until rising_edge(aclk) and m_axis_result_tready = '1';
    s_axis_val_tdata <= x"03000000"; 
    s_axis_max_tdata <= x"00022000";
    s_axis_min_tdata <= x"00000002";
    
    s_axis_val_tvalid <= '1';
    s_axis_max_tvalid <= '1';
    s_axis_min_tvalid <= '1';
    
    wait until rising_edge(aclk) and
    s_axis_val_tready = '1' and
    s_axis_max_tready = '1' and
    s_axis_min_tready = '1';
    
    s_axis_val_tvalid <= '0';
    s_axis_max_tvalid <= '0';
    s_axis_min_tvalid <= '0';

    wait until rising_edge(aclk) and m_axis_result_tvalid = '1';

end loop;

wait;
end process;


end Behavioral;
