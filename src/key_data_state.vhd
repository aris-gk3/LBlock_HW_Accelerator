library ieee;
use ieee.std_logic_1164.all;

entity key_data_state is
port(NEW_KEY,NEW_DATA,CLK,mode,RST: in std_logic;
	count: in std_logic_vector(4 downto 0);
	key_ready,data_ready: out std_logic);
end key_data_state;

architecture key_data_state_arch of key_data_state is

signal key_ready_prev,key_ready_next,data_ready_prev,data_ready_next: std_logic;

begin

-- FF --
process(CLK,RST)
begin
if RST = '1' then
	key_ready_prev <= '0';
	data_ready_prev <= '0';
elsif (CLK'event and CLK = '1') then
	key_ready_prev <= key_ready_next;
	data_ready_prev <= data_ready_next;
end if;
end process;

-- Next-State Logic --
-- For Key --
key_ready_next <= '0' when NEW_KEY='1' else
		'1' when count="00000" else
		key_ready_prev;
-- For Data --
data_ready_next <= '0' when (NEW_KEY='1' OR NEW_DATA='1') else
		'1' when ((key_ready_prev='1' AND count="11110" AND mode='0') or (key_ready_prev='1' AND count="00000" AND mode='1')) else
		data_ready_prev;

-- Output Logic --
key_ready <= key_ready_prev;
data_ready <= data_ready_prev;

end key_data_state_arch;
