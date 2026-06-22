----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2020/12/15 10:12:02
-- Design Name: 
-- Module Name: REGISTER_4bit - Behavioral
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
--フラグレジスタ用の1bitレジスタ
entity REGISTER_1bit is
  Port (CLK, RESET : in std_logic;
        D : in std_logic;
        Q : out std_logic);
end REGISTER_1bit;

architecture Behavioral of REGISTER_1bit is

begin
    process(CLK, RESET) begin
        if (RESET = '1') then  --RESET信号=1でリセット
            Q <= '0';
            elsif (CLK'event and CLK = '1') then
            Q <= D;
        end if;
    end process;

end Behavioral;