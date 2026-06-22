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

--PC用の加算器。ALU用の加算器は5bitであるため、4bit版を別途用意する。
entity PC_adder is
  Port (A: in std_logic_vector(3 downto 0);
        B: in std_logic_vector(3 downto 0);
        S: out std_logic_vector(3 downto 0));
end PC_adder;

architecture Behavioral of PC_adder is

begin
    S <= A + B;  --4bitの足し算を行う。
      
end Behavioral;
