----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 20.11.2025 19:16:03
-- Design Name: 
-- Module Name: main - Behavioral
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

entity main is
    Generic (
    WINDOW_SIZE : INTEGER := 5
    );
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
end main;

architecture Behavioral of main is
component saturator is
    Port(
    aclk : IN STD_LOGIC;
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
    m_axis_result_tdata : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
  );
end component;
component sliding_window is 
    Generic (
    WINDOW_SIZE : INTEGER := 5
    );
    Port(
    aclk : IN STD_LOGIC;
    s_axis_val_tvalid : IN STD_LOGIC;
    s_axis_val_tready : OUT STD_LOGIC;
    s_axis_val_tdata : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
    m_axis_sum_tvalid : OUT STD_LOGIC;
    m_axis_sum_tready : IN STD_LOGIC;
    m_axis_sum_tdata : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
  );
end component;

signal saturator_sum_tvalid : STD_LOGIC;
signal saturator_sum_tready : STD_LOGIC;
signal saturator_sum_tdata : STD_LOGIC_VECTOR(31 DOWNTO 0);
begin

saturator_main: component saturator 
    Port map (
    aclk => aclk,
    s_axis_val_tvalid => s_axis_val_in_tvalid,
    s_axis_val_tready => s_axis_val_in_tready,
    s_axis_val_tdata => s_axis_val_in_tdata,
    s_axis_max_tvalid => s_axis_max_tvalid,
    s_axis_max_tready => s_axis_max_tready,
    s_axis_max_tdata => s_axis_max_tdata,
    s_axis_min_tvalid => s_axis_min_tvalid,
    s_axis_min_tready => s_axis_min_tready,
    s_axis_min_tdata => s_axis_min_tdata,
    m_axis_result_tvalid => saturator_sum_tvalid,
    m_axis_result_tready => saturator_sum_tready,
    m_axis_result_tdata => saturator_sum_tdata
    );

sliding_window_main: component sliding_window
    Generic map (WINDOW_SIZE => WINDOW_SIZE
    ) 
    Port map (
    aclk => aclk,
    s_axis_val_tvalid => saturator_sum_tvalid,
    s_axis_val_tready => saturator_sum_tready,
    s_axis_val_tdata => saturator_sum_tdata,
    m_axis_sum_tvalid => m_axis_sum_out_tvalid,
    m_axis_sum_tready => m_axis_sum_out_tready,
    m_axis_sum_tdata => m_axis_sum_out_tdata
    );
end Behavioral;
