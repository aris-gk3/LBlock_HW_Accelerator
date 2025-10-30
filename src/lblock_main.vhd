library ieee;
use ieee.std_logic_1164.all;
--use ieee.numeric_std.all;
use ieee.std_logic_unsigned.all;

entity lblock_main is
port(X_IN: in std_logic_vector(63 downto 0);
	K_i: in std_logic_vector(31 downto 0);
	CLK,RST,EN_DEC,inp_select,void_function_select: in std_logic;
	mode: out std_logic;
	X_OUT: out std_logic_vector(63 downto 0));
end lblock_main;

architecture lblock_main_arch of lblock_main is

component feistel_block is
port(X: in std_logic_vector(63 downto 0);
	K_i: in std_logic_vector(31 downto 0);
	mode: in std_logic;
	X_next: out std_logic_vector(63 downto 0));
end component;

signal mode_prev,mode_next: std_logic;
signal X_prev,X_next,X_next_final,X_feistel: std_logic_vector(63 downto 0);

begin

-- MUX New Input --
process(inp_select,mode_prev,X_next_final,EN_DEC,X_IN)
begin
case inp_select is
	when '0' =>
		mode_next <= mode_prev;	
		X_next <= X_next_final;
	when others =>
		mode_next <= EN_DEC;
		X_next <= X_IN;
end case;
end process;

-----    Flip-Flops    -----
process(CLK,RST)
begin
if RST = '1' then
	X_prev <= (others => '0');
	mode_prev <= '0';
elsif (CLK'event and CLK = '1') then
	mode_prev <= mode_next;
	X_prev <= X_next;
end if;
end process;

-----    Combinational Logic    -----
-- Feiste Block --
feistel_inst: feistel_block port map (X_prev,K_i,mode_prev,X_feistel);
-- MUX for Void Function --
process(void_function_select,X_feistel,X_prev)
begin
case void_function_select is
	when '0' =>
		X_next_final <= X_feistel;
	when others =>
		X_next_final <= X_prev;
end case;
end process;

-----    Output Logic    -----
mode <= mode_prev;
X_OUT <= (X_prev(31 downto 0)&X_prev(63 downto 32));

end lblock_main_arch;
