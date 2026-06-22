----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2020/12/15 15:04:15
-- Design Name: 
-- Module Name: TB_CPU - Behavioral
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

entity TB_CPU is
--  Port ( );
end TB_CPU;

architecture Behavioral of TB_CPU is
    COMPONENT CPU
    Port( CLK, RESET : in std_logic;
          INPUT_port : in std_logic_vector(3 downto 0);
          DEC_out : out std_logic_vector(4 downto 0);
          SELECTOR_out : out std_logic_vector(3 downto 0);
          REGISTER_out : out std_logic_vector(3 downto 0);
          PC_out : out std_logic_vector(3 downto 0);
          ALU_out : out std_logic_vector(4 downto 0);
          REGISTER_A_out : out std_logic_vector(3 downto 0));
    END COMPONENT;
    
    signal CLK, RESET : std_logic;
    signal INPUT_port : std_logic_vector(3 downto 0);
    signal DEC_out, ALU_out :  std_logic_vector(4 downto 0);
    signal SELECTOR_out, REGISTER_out, PC_out : std_logic_vector(3 downto 0);
    signal REGISTER_A_out : std_logic_vector(3 downto 0);
    
begin
    utt: CPU PORT MAP(
        CLK => CLK,
        RESET => RESET,
        INPUT_port => INPUT_port,
        DEC_out => DEC_out,
        SELECTOR_out => SELECTOR_out,
        ALU_out => ALU_out,
        REGISTER_out => REGISTER_out,
        PC_out => PC_out,
        REGISTER_A_out => REGISTER_A_out);
        
        
    P1: process      --クロック信号の生成
    begin
    for i in 0 to 100 loop 
       CLK <= '0' ; wait for 50ns;
       CLK <= '1' ; wait for 50ns;
       end loop;
    end process;
    
    P2: process     --リセット信号の生成
    begin
       RESET <= '1'; wait for 150 ns;
       RESET <= '0'; wait;
    end process;
     
    P3: process      --入力ポートへの信号を生成
    begin
      INPUT_port <= "1111"; wait for 100 ns;
      INPUT_port <= "1111"; wait; 
    end process;
        
end Behavioral;
