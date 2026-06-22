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

--8bitレジスタ。命令レジスタとして使用する。
entity REGISTER_8bit is
  Port (CLK, RESET : in std_logic;
        D : in std_logic_vector (7 downto 0);
        Q_OP : out std_logic_vector (3 downto 0);  --OP用の出力ポート
        Q_opr : out std_logic_vector (3 downto 0));  --opr用の出力ポート
end REGISTER_8bit;

architecture Behavioral of REGISTER_8bit is

begin
    process(CLK, RESET) begin
        if (RESET = '1') then  --1でリセット
            Q_OP  <= "0000";
            Q_opr <= "0000";

            elsif (CLK'event and CLK = '1') then
            Q_OP  <= D(7 downto 4);   --8bitの内上位4bitをOPとして出力
            Q_opr <= D(3 downto 0);   --8bitの内下位4bitをoprとして出力
        end if;
    end process;

end Behavioral;
