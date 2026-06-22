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

--ALUの出力5bitを演算結果のbitとフラグの値1bitに分けるための回路。1bitのフラグ値はフラグレジスタへの入力とする。
entity SPLIT_alu is
  Port (D_in : in std_logic_vector(4 downto 0);
        D_out0to3 : out  std_logic_vector(3 downto 0);
        D_out4 : out std_logic );
end SPLIT_alu;

architecture Behavioral of SPLIT_alu is

begin
    D_out0to3 <= D_in(3 downto 0);    --足し算の結果
    D_out4 <= D_in(4);     --桁上がりが発生したか否かを示すフラグレジスタの値
end Behavioral;
