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

--レジスタAの入力と入力ポートからの入力のいずれかを選択して出力するセレクタ回路。
entity SELECTOR2 is
  Port (sel : in std_logic_vector(1 downto 0);   --選択信号
        REGISTER_A : in std_logic_vector(3 downto 0);  --レジスタAからの信号
        INPUT_port : in std_logic_vector(3 downto 0);  --入力ポートからの信号
        data_out : out std_logic_vector(3 downto 0));
end SELECTOR2;

architecture Behavioral of SELECTOR2 is

begin
--sel信号については、仕様書の表を確認すること。表に従い、値を指定している。
    data_out <= REGISTER_A when (sel = "00") else    --sel信号が00の時は、レジスタAの値を出力
                "0000" when (sel = "01") else       --sel信号が01の時は、0を出力
                INPUT_port when (sel = "10") else    --sel信号が10の時は、入力ポートの値を出力
                "0000" when (sel = "11") else "XXXX";     --sel信号が01の時は、0を出力。最後にその他の場合はXXXX(不定値)を出力させている

 --   process(sel)
 --       begin
 --           if sel = "00" then
 --               data_out <= REGISTER_A;
 --           elsif sel = "01" then
 --               data_out <= "0000";
 --           elsif sel = "10" then
 --               data_out <= INPUT_port;
 --           elsif sel = "11" then
 --               data_out <= "0000";                            
 --           end if;
 --   end process;
end Behavioral;
