----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2020/12/15 14:46:48
-- Design Name: 
-- Module Name: CONCAT - Behavioral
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

--この回路は、命令レジスタからの値（OP）4bitとフラグレジスタからの値1bitを１つの信号線としてマージするための回路である。マージされた5bitをDECへの入力として用いる。
entity CONCAT2 is
  Port (DEC : in std_logic_vector(3 downto 0);   --命令レジスタのOPの値
        flag : in std_logic;  --フラグレジスタの値
        D_out : out std_logic_vector(4 downto 0));    --マージされた値
end CONCAT2;

architecture Behavioral of CONCAT2 is

begin

 D_out <= DEC & flag;    --上位4bitがOPの値、下位1bitがフラグレジスタの値となる。

end Behavioral;
