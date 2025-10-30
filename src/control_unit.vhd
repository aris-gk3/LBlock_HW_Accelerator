library ieee;
use ieee.std_logic_1164.all;

entity control_unit is
port(NEW_KEY,NEW_DATA,EN_DEC,CLK,mode,RST: in std_logic;
	key_ready,data_ready: out std_logic;
	count: out std_logic_vector(4 downto 0));
end control_unit;

architecture control_unit_arch of control_unit is

component modified_counter
port(NEW_KEY,NEW_DATA,EN_DEC,CLK,mode,key_ready,RST: in std_logic;
	count: out std_logic_vector(4 downto 0));
end component;

component key_data_state
port(NEW_KEY,NEW_DATA,CLK,mode,RST: in std_logic;
	count: in std_logic_vector(4 downto 0);
	key_ready,data_ready: out std_logic);
end component;

signal count_inter: std_logic_vector(4 downto 0);
signal key_ready_inter: std_logic;

begin

key_data: key_data_state port map(NEW_KEY,NEW_DATA,CLK,mode,RST,count_inter,key_ready_inter,data_ready);
counter: modified_counter port map(NEW_KEY,NEW_DATA,EN_DEC,CLK,mode,key_ready_inter,RST,count_inter);
key_ready <= key_ready_inter;
count <= count_inter;

end control_unit_arch;
