----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2020/12/15 10:35:52
-- Design Name: 
-- Module Name: DEC - Behavioral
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

--DEC回路である。
entity DEC is
  Port (DEC_in : in std_logic_vector(4 downto 0);
        DEC_out : out std_logic_vector(4 downto 0));
end DEC;

architecture Behavioral of DEC is

begin
    process(DEC_in) begin
        case DEC_in is
        --入力は左からOPの4bit,Fの1bitの順番。出力は左からPC,A,出力,S1,S0の順番
        --セレクタへの出力φ='0'として記述している
            when "00000" => DEC_out <= "11001";  --Flagが0だった場合    OUT Im　命令の場合
            when "00001" => DEC_out <= "11001";  --Flagが1だった場合
               
            when "00010" => DEC_out <= "01101";  --Flagが0だった場合    JP 命令の場合
            when "00011" => DEC_out <= "01101";  --Flagが1だった場合
               
            when "00100" => DEC_out <= "10101";  --Flagが0だった場合    LD A, Im  命令の場合
            when "00101" => DEC_out <= "10101";  --Flagが1だった場合   

            when "00110" => DEC_out <= "11000";  --Flagが0だった場合    OUT A  命令の場合
            when "00111" => DEC_out <= "11000";  --Flagが1だった場合   

            when "01000" => DEC_out <= "10110";  --Flagが0だった場合    IN A  命令の場合
            when "01001" => DEC_out <= "10110";  --Flagが1だった場合   

            when "01010" => DEC_out <= "10100";  --Flagが0だった場合    ADD A, Im  命令の場合
            when "01011" => DEC_out <= "10100";  --Flagが1だった場合   

            when "01100" => DEC_out <= "01101";  --Flagが0だった場合    JPF　命令の場合
            when "01101" => DEC_out <= "11100";  --Flagが1だった場合   

            when "01110" => DEC_out <= "11100";  --Flagが0だった場合    NOP　命令の場合
            when "01111" => DEC_out <= "11100";  --Flagが1だった場合  
            
            when others   => DEC_out <= "XXXXX";  --その他
       end case;
    end process;

end Behavioral;
