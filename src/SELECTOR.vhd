----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2020/12/15 13:10:16
-- Design Name: 
-- Module Name: SELECTOR - Behavioral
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

--PC用のセレクタ回路。ジャンプ命令でPCの指し示すアドレスを書き換える場合に必要となる。
entity SELECTOR is
  Port (sel : in std_logic;
        data1 : in std_logic_vector(3 downto 0);   --ALUからの信号
        data2 : in std_logic_vector(3 downto 0);   --PCの加算器からの信号
        data_out : out std_logic_vector(3 downto 0));
end SELECTOR;

architecture Behavioral of SELECTOR is

begin
    data_out <= data2 when (sel = '1') else data1;   --selの値が1、すなわち、ジャンプ命令以外の命令が実行されている間は、PCの加算器からの信号を出力する。それ以外の場合は、ALUからの信号を出力して、それをアドレスとする事でジャンプする。
--    process(sel)
--        begin
--            if sel = '0' then
--                data_out <= data1;
--            elsif sel = '1' then
--                data_out <= data2;
--            end if;
--    end process;
end Behavioral;
