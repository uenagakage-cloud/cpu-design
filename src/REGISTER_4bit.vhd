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

--4bitレジスタ。レジスタA、出力レジスタ、PCで使用する。
entity REGISTER_4bit is
  Port (CLK, RESET,WE : in std_logic;    --WE(Write Enable)は、レジスタへの書き込みを制御するための信号線
        D : in std_logic_vector (3 downto 0);
        Q : out std_logic_vector (3 downto 0));
end REGISTER_4bit;

architecture Behavioral of REGISTER_4bit is

begin
    process(CLK, RESET) begin
        if (RESET = '1') then  --1でリセット
            Q <= "0000";
            elsif (CLK'event and CLK = '1') then
                if WE = '0' then   --WE=0の時にデータを書き込む。WE=1の時は書き込みを行わない。
            Q <= D;
                end if;
        end if;
    end process;

end Behavioral;
