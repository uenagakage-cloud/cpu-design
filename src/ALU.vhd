----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2020/12/15 10:01:57
-- Design Name: 
-- Module Name: ALU - Behavioral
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
use IEEE.std_logic_unsigned.all;   --算術演算をサポートするパッケージを追加

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

--4bitの加算を行う回路。ただし、桁上げ（5bit目）を考慮する必要があるため、5bitの加算を行う回路として定義している。
entity ALU is
  Port (A: in std_logic_vector(4 downto 0);    --入力ポートの定義
        B: in std_logic_vector(4 downto 0);    --入力ポートの定義
        S: out std_logic_vector(4 downto 0));   --出力ポートの定義
end ALU;

architecture Behavioral of ALU is

begin
    S <= A + B;  --5bitの足し算を行う。5bit目はflagとして扱う
    
end Behavioral;
