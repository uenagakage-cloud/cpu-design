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

--この回路は、ALUへの入力信号を4bitから5bitへ拡張するものである。拡張するにあたり、最上位ビットには'0'を加えている。
entity CONCAT is
  Port (data_in : in std_logic_vector(3 downto 0);
        data_out : out std_logic_vector(4 downto 0));
end CONCAT;

architecture Behavioral of CONCAT is

begin

 data_out <= '0' & data_in;    --最上位ビットに'0'を追加

end Behavioral;
