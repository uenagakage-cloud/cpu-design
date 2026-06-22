----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    18:16:26 11/06/2016 
-- Design Name: 
-- Module Name:    ROM8 - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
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
use IEEE.std_logic_unsigned.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

--
entity ROM_8bit is
--以下、WLとALはメモリのサイズを決めるためのパラメータ値。
	generic(WL : integer :=8;
	        AL : integer :=4);
	port(
--		  clock: IN   std_logic;
		 RE : in std_logic;   --読み出しを制御するための信号線。今回は用いないので、'1'を入力として与える。
	     ADDR : in std_logic_vector(AL-1 downto 0);     --呼び出す命令のアドレス番地。AL＝4に設定してあるため、0番地から15番地まで使う事ができる。
		 DATA_OUT : out std_logic_vector(WL-1 downto 0));  --格納されている命令のビット長。WL＝8の設定しているので、8bitの命令を格納できる。		 
	end ROM_8bit;

architecture Behavioral of ROM_8bit is
	type MEMORY is array (0 to 2**AL-1) of std_logic_vector(WL-1 downto 0);
	--以下にROMに書き込む命令を指定している。一番初めの値が0番地に格納され、最後の命令が15番地に格納される。
	constant MEM : MEMORY := (
			"00100001","01010001","01010001","01100001",
			"01110000","01000000","00110000","00010111",
			"01110000","01110000","01110000","01110000",
			"00000000","00000000","00000000","00000000");
begin
	READ_OP : process (RE, ADDR) begin
--		IF (clock'event AND clock = '1') THEN   --今回、ROMにクロックは用いないのでコメントアウトしている。
			if(RE = '1') then
				DATA_OUT <= MEM(conv_integer(ADDR));   ---ADDRで指定されたアドレスに格納されている命令を出力させている。conv_integerは、整数型に変換するための関数。
			end if;
--		end IF;
		end process;

end Behavioral;
