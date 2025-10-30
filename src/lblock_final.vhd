library ieee;
use ieee.std_logic_1164.all;
--use ieee.numeric_std.all;
use ieee.std_logic_unsigned.all;

entity lblock_final is
port(K_IN: in std_logic_vector(79 downto 0);
	X_IN: in std_logic_vector(63 downto 0);
	CLK,RST,NEW_KEY,NEW_DATA,EN_DEC: in std_logic;
	X_OUT: out std_logic_vector(63 downto 0);
	OUTP_READY: out std_logic);
end lblock_final;

architecture lblock_final_arch of lblock_final is

component key_scheduler
port(K_IN: in std_logic_vector(79 downto 0);
	count: in std_logic_vector(4 downto 0);
	CLK,RST,NEW_KEY: in std_logic;
	K_i: out std_logic_vector(31 downto 0));
end component;

component control_unit
port(NEW_KEY,NEW_DATA,EN_DEC,CLK,mode,RST: in std_logic;
	key_ready,data_ready: out std_logic;
	count: out std_logic_vector(4 downto 0));
end component;

component lblock_main
port(X_IN: in std_logic_vector(63 downto 0);
	K_i: in std_logic_vector(31 downto 0);
	CLK,RST,EN_DEC,inp_select,void_function_select: in std_logic;
	mode: out std_logic;
	X_OUT: out std_logic_vector(63 downto 0));
end component;

component subkey_reg_file_1
port(CLK,RST,write_enable: in  std_logic;
	data_in: in std_logic_vector (31 downto 0);
	address: in std_logic_vector (4 downto 0);
	data_out: out std_logic_vector (31 downto 0));
end component;

signal mode,key_ready,data_ready,write_enable: std_logic;
signal inp_select,void_function_select: std_logic;
signal count,processed_count: std_logic_vector(4 downto 0);
signal K_i_to_write,K_i: std_logic_vector(31 downto 0);

begin

inp_select <= '1' when (NEW_DATA='1' OR NEW_KEY='1') else
		'0';
void_function_select <= data_ready or not(key_ready);
write_enable <= not(key_ready);
processed_count <= not(count) when (mode='0' and key_ready='1') else
			count;
OUTP_READY <= data_ready;
key_scheduler_inst: key_scheduler port map(K_IN,count,CLK,RST,NEW_KEY,K_i_to_write);
control_unit_inst: control_unit port map(NEW_KEY,NEW_DATA,EN_DEC,CLK,mode,RST,key_ready,data_ready,count);
lblock_main_inst: lblock_main port map(X_IN,K_i,CLK,RST,EN_DEC,inp_select,void_function_select,mode,X_OUT);
subkey_reg_file_1_inst: subkey_reg_file_1 port map(CLK,RST,write_enable,K_i_to_write,processed_count,K_i);


end lblock_final_arch;