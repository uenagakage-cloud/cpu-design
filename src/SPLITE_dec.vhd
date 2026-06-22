----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2020/12/15 13:42:12
-- Design Name: 
-- Module Name: SPLIT - Behavioral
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

--DECの出力5bitを1bitごとに分割するための回路。
entity SPLIT_dec is
  Port (D_in : in std_logic_vector(4 downto 0);   --DECからの信号
        D_out0to1 : out  std_logic_vector(1 downto 0);  --セレクタの制御信号
        D_out2 : out std_logic;   --出力レジスタの制御信号
        D_out3 : out std_logic;   --レジスタAの制御信号
        D_out4 : out std_logic );  --PCの制御信号
end SPLIT_dec;

architecture Behavioral of SPLIT_dec is

begin
    D_out0to1 <= D_in(1 downto 0);
    D_out2 <= D_in(2);
    D_out3 <= D_in(3);
    D_out4 <= D_in(4);
end Behavioral;
