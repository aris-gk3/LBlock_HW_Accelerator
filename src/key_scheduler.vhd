library ieee;
use ieee.std_logic_1164.all;

entity key_scheduler is
port(K_IN: in std_logic_vector(79 downto 0);
	count: in std_logic_vector(4 downto 0);
	CLK,RST,NEW_KEY: in std_logic;
	K_i: out std_logic_vector(31 downto 0));
end key_scheduler;

architecture key_scheduler_arch of key_scheduler is
signal K_prev,K_next_final,K_next_1,K_next_2: std_logic_vector(79 downto 0);

begin

-- FF --
process(CLK,RST)
begin
if RST = '1' then
	K_prev <= (others=>'0');
elsif (CLK'event and CLK = '1') then
	K_prev <= K_next_final;
end if;
end process;
-- Next-State Logic --
-- MUX for input to Register --
process(K_next_2,K_IN,NEW_KEY)
begin
case NEW_KEY is    --possible mistake in "", instead ''
	when '0' =>
		K_next_final <= K_next_2;
	when OTHERS =>
		K_next_final <= K_IN;
end case;
end process;
-- Combinational Logic of Key Scheduling per Round --
K_next_1 <= K_prev(50 downto 0) & K_prev(79 downto 51);
K_next_2(71 downto 51) <= K_next_1(71 downto 51);
K_next_2(50 downto 46) <= K_next_1(50 downto 46) xor count;
K_next_2(45 downto 0) <= K_next_1(45 downto 0);
process(K_next_1)
begin
case K_next_1(79 downto 76) is
	when "0000" => 
		K_next_2(79 downto 76) <= "1011";
	when "0001" => 
		K_next_2(79 downto 76) <= "0101";
	when "0010" => 
		K_next_2(79 downto 76) <= "1111";
	when "0011" => 
		K_next_2(79 downto 76) <= "0000";
	when "0100" => 
		K_next_2(79 downto 76) <= "0111";
	when "0101" => 
		K_next_2(79 downto 76) <= "0010";
	when "0110" => 
		K_next_2(79 downto 76) <= "1001";
	when "0111" => 
		K_next_2(79 downto 76) <= "1101";
	when "1000" => 
		K_next_2(79 downto 76) <= "0100";
	when "1001" => 
		K_next_2(79 downto 76) <= "1000";
	when "1010" => 
		K_next_2(79 downto 76) <= "0001";
	when "1011" => 
		K_next_2(79 downto 76) <= "1100";
	when "1100" => 
		K_next_2(79 downto 76) <= "1110";
	when "1101" => 
		K_next_2(79 downto 76) <= "1010";
	when "1110" => 
		K_next_2(79 downto 76) <= "0011";
	when others => 
		K_next_2(79 downto 76) <= "0110";
end case;
case K_next_1(75 downto 72) is
	when "0000" => 
		K_next_2(75 downto 72) <= "1000";
	when "0001" => 
		K_next_2(75 downto 72) <= "0111";
	when "0010" => 
		K_next_2(75 downto 72) <= "1110";
	when "0011" => 
		K_next_2(75 downto 72) <= "0101";
	when "0100" => 
		K_next_2(75 downto 72) <= "1111";
	when "0101" => 
		K_next_2(75 downto 72) <= "1101";
	when "0110" =>
		K_next_2(75 downto 72) <= "0000";
	when "0111" => 
		K_next_2(75 downto 72) <= "0110";
	when "1000" => 
		K_next_2(75 downto 72) <= "1011";
	when "1001" => 
		K_next_2(75 downto 72) <= "1100";
	when "1010" => 
		K_next_2(75 downto 72) <= "1001";
	when "1011" => 
		K_next_2(75 downto 72) <= "1010";
	when "1100" => 
		K_next_2(75 downto 72) <= "0010";
	when "1101" => 
		K_next_2(75 downto 72) <= "0100";
	when "1110" => 
		K_next_2(75 downto 72) <= "0001";
	when others => 
		K_next_2(75 downto 72) <= "0011";
end case;
end process;
-- Output Logic --
K_i <= K_prev(79 downto 48);

end key_scheduler_arch;
