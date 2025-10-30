library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity modified_counter is
port(NEW_KEY,NEW_DATA,EN_DEC,CLK,mode,key_ready,RST: in std_logic;
	count: out std_logic_vector(4 downto 0));
end modified_counter;

architecture modified_counter_arch of modified_counter is

signal count_prev,count_next: std_logic_vector(4 downto 0);

begin

-- FF --
process(CLK,RST)
begin
if RST = '1' then
	count_prev <= (others => '0');
elsif (CLK'event and CLK = '1') then
	count_prev <= count_next;
end if;
end process;

-- Next-State Logic --
count_next <= "00001" when ( (NEW_KEY='1') OR (key_ready='1' AND EN_DEC='1' AND NEW_DATA='1') ) else
		"11111" when ( (key_ready='1' AND EN_DEC='0' AND NEW_DATA='1') OR (count_prev="00000" AND key_ready='0' AND mode='0') ) else
		(count_prev+1);

-- If we use different indexing method
--count_next <= "00001" when ( (NEW_KEY='1') OR (key_ready='1' AND NEW_DATA='1') ) else
--		(count_prev+1);

-- Output Logic --
count <= count_prev;

end modified_counter_arch;
