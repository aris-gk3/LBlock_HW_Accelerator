library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity subkey_reg_file_1 is
port(CLK,RST,write_enable: in  std_logic;
	data_in: in std_logic_vector (31 downto 0);
	address: in std_logic_vector (4 downto 0);
	data_out: out std_logic_vector (31 downto 0));
end entity subkey_reg_file_1;

architecture subkey_reg_file_1_arch of subkey_reg_file_1 is

type ram_type is array(0 to 31) of std_logic_vector(31 downto 0);
signal ram_signal: ram_type;
signal i: integer range 0 to 31;

begin

ram_proc: process(CLK,RST) is

begin
if RST='1' then
	for i in 0 to 31 loop
		ram_signal(i) <= (others => '0');		
	end loop;
elsif (CLK'event AND CLK = '1') then
	if write_enable = '1' then
		ram_signal(to_integer(unsigned(address))) <= data_in;
	end if;
end if;
end process ram_proc;

data_out <= ram_signal(to_integer(unsigned(address)));

end architecture subkey_reg_file_1_arch;
