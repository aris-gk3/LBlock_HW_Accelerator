library ieee;
use ieee.std_logic_1164.all;

entity round_function_f is
port(X_i,K_i: in std_logic_vector(31 downto 0);
	U: out std_logic_vector(31 downto 0));
end round_function_f;

architecture round_function_f_arch of round_function_f is

signal Y,Z: std_logic_vector(31 downto 0);

begin
Y <= X_i xor K_i;
-- Confusion Process --
process(Y)
begin
case Y(31 downto 28) is  --S7 box (Z7<=S7(Y7))
	when "0000" => 
		Z(31 downto 28) <= "1101";
	when "0001" => 
		Z(31 downto 28) <= "1010";
	when "0010" => 
		Z(31 downto 28) <= "1111";
	when "0011" => 
		Z(31 downto 28) <= "0000";
	when "0100" => 
		Z(31 downto 28) <= "1110";
	when "0101" => 
		Z(31 downto 28) <= "0100";
	when "0110" => 
		Z(31 downto 28) <= "1001";
	when "0111" => 
		Z(31 downto 28) <= "1011";
	when "1000" => 
		Z(31 downto 28) <= "0010";
	when "1001" => 
		Z(31 downto 28) <= "0001";
	when "1010" => 
		Z(31 downto 28) <= "1000";
	when "1011" => 
		Z(31 downto 28) <= "0011";
	when "1100" => 
		Z(31 downto 28) <= "0111";
	when "1101" => 
		Z(31 downto 28) <= "0101";
	when "1110" => 
		Z(31 downto 28) <= "1100";
	when others => 
		Z(31 downto 28) <= "0110";
end case;

case Y(27 downto 24) is  --S6 box (Z6<=S6(Y6))
	when "0000" => 
		Z(27 downto 24) <= "1011";
	when "0001" => 
		Z(27 downto 24) <= "1001";
	when "0010" => 
		Z(27 downto 24) <= "0100";
	when "0011" => 
		Z(27 downto 24) <= "1110";
	when "0100" => 
		Z(27 downto 24) <= "0000";
	when "0101" => 
		Z(27 downto 24) <= "1111";
	when "0110" => 
		Z(27 downto 24) <= "1010";
	when "0111" => 
		Z(27 downto 24) <= "1101";
	when "1000" => 
		Z(27 downto 24) <= "0110";
	when "1001" => 
		Z(27 downto 24) <= "1100";
	when "1010" => 
		Z(27 downto 24) <= "0101";
	when "1011" => 
		Z(27 downto 24) <= "0111";
	when "1100" => 
		Z(27 downto 24) <= "0011";
	when "1101" => 
		Z(27 downto 24) <= "1000";
	when "1110" => 
		Z(27 downto 24) <= "0001";
	when others => 
		Z(27 downto 24) <= "0010";
end case;

case Y(23 downto 20) is  --S5 box (Z5<=S5(Y5))
	when "0000" => 
		Z(23 downto 20) <= "0010";
	when "0001" => 
		Z(23 downto 20) <= "1101";
	when "0010" => 
		Z(23 downto 20) <= "1011";
	when "0011" => 
		Z(23 downto 20) <= "1100";
	when "0100" => 
		Z(23 downto 20) <= "1111";
	when "0101" => 
		Z(23 downto 20) <= "1110";
	when "0110" => 
		Z(23 downto 20) <= "0000";
	when "0111" => 
		Z(23 downto 20) <= "1001";
	when "1000" => 
		Z(23 downto 20) <= "0111";
	when "1001" => 
		Z(23 downto 20) <= "1010";
	when "1010" => 
		Z(23 downto 20) <= "0110";
	when "1011" => 
		Z(23 downto 20) <= "0011";
	when "1100" => 
		Z(23 downto 20) <= "0001";
	when "1101" => 
		Z(23 downto 20) <= "1000";
	when "1110" => 
		Z(23 downto 20) <= "0100";
	when others => 
		Z(23 downto 20) <= "0101";
end case;

case Y(19 downto 16) is  --S4 box (Z4<=S4(Y4))
	when "0000" => 
		Z(19 downto 16) <= "1110";
	when "0001" => 
		Z(19 downto 16) <= "0101";
	when "0010" => 
		Z(19 downto 16) <= "1111";
	when "0011" => 
		Z(19 downto 16) <= "0000";
	when "0100" => 
		Z(19 downto 16) <= "0111";
	when "0101" => 
		Z(19 downto 16) <= "0010";
	when "0110" => 
		Z(19 downto 16) <= "1100";
	when "0111" => 
		Z(19 downto 16) <= "1101";
	when "1000" => 
		Z(19 downto 16) <= "0001";
	when "1001" => 
		Z(19 downto 16) <= "1000";
	when "1010" => 
		Z(19 downto 16) <= "0100";
	when "1011" => 
		Z(19 downto 16) <= "1001";
	when "1100" => 
		Z(19 downto 16) <= "1011";
	when "1101" => 
		Z(19 downto 16) <= "1010";
	when "1110" => 
		Z(19 downto 16) <= "0110";
	when others => 
		Z(19 downto 16) <= "0011";
end case;

case Y(15 downto 12) is  --S3 box (Z3<=S3(Y3))
	when "0000" => 
		Z(15 downto 12) <= "0111";
	when "0001" => 
		Z(15 downto 12) <= "0110";
	when "0010" => 
		Z(15 downto 12) <= "1000";
	when "0011" => 
		Z(15 downto 12) <= "1011";
	when "0100" => 
		Z(15 downto 12) <= "0000";
	when "0101" => 
		Z(15 downto 12) <= "1111";
	when "0110" => 
		Z(15 downto 12) <= "0011";
	when "0111" => 
		Z(15 downto 12) <= "1110";
	when "1000" => 
		Z(15 downto 12) <= "1001";
	when "1001" => 
		Z(15 downto 12) <= "1010";
	when "1010" => 
		Z(15 downto 12) <= "1100";
	when "1011" => 
		Z(15 downto 12) <= "1101";
	when "1100" => 
		Z(15 downto 12) <= "0101";
	when "1101" => 
		Z(15 downto 12) <= "0010";
	when "1110" => 
		Z(15 downto 12) <= "0100";
	when others => 
		Z(15 downto 12) <= "0001";
end case;

case Y(11 downto 8) is  --S2 box (Z2<=S2(Y2))
	when "0000" => 
		Z(11 downto 8) <= "0001";
	when "0001" => 
		Z(11 downto 8) <= "1110";
	when "0010" => 
		Z(11 downto 8) <= "0111";
	when "0011" => 
		Z(11 downto 8) <= "1100";
	when "0100" => 
		Z(11 downto 8) <= "1111";
	when "0101" => 
		Z(11 downto 8) <= "1101";
	when "0110" => 
		Z(11 downto 8) <= "0000";
	when "0111" => 
		Z(11 downto 8) <= "0110";
	when "1000" => 
		Z(11 downto 8) <= "1011";
	when "1001" => 
		Z(11 downto 8) <= "0101";
	when "1010" => 
		Z(11 downto 8) <= "1001";
	when "1011" => 
		Z(11 downto 8) <= "0011";
	when "1100" => 
		Z(11 downto 8) <= "0010";
	when "1101" => 
		Z(11 downto 8) <= "0100";
	when "1110" => 
		Z(11 downto 8) <= "1000";
	when others => 
		Z(11 downto 8) <= "1010";
end case;

case Y(7 downto 4) is  --S1 box (Z1<=S1(Y1))
	when "0000" => 
		Z(7 downto 4) <= "0100";
	when "0001" => 
		Z(7 downto 4) <= "1011";
	when "0010" => 
		Z(7 downto 4) <= "1110";
	when "0011" => 
		Z(7 downto 4) <= "1001";
	when "0100" => 
		Z(7 downto 4) <= "1111";
	when "0101" => 
		Z(7 downto 4) <= "1101";
	when "0110" => 
		Z(7 downto 4) <= "0000";
	when "0111" => 
		Z(7 downto 4) <= "1010";
	when "1000" => 
		Z(7 downto 4) <= "0111";
	when "1001" => 
		Z(7 downto 4) <= "1100";
	when "1010" => 
		Z(7 downto 4) <= "0101";
	when "1011" => 
		Z(7 downto 4) <= "0110";
	when "1100" => 
		Z(7 downto 4) <= "0010";
	when "1101" => 
		Z(7 downto 4) <= "1000";
	when "1110" => 
		Z(7 downto 4) <= "0001";
	when others => 
		Z(7 downto 4) <= "0011";
end case;

case Y(3 downto 0) is  --S0 box (Z0<=S0(Y0))
	when "0000" => 
		Z(3 downto 0) <= "1110";
	when "0001" => 
		Z(3 downto 0) <= "1001";
	when "0010" => 
		Z(3 downto 0) <= "1111";
	when "0011" => 
		Z(3 downto 0) <= "0000";
	when "0100" => 
		Z(3 downto 0) <= "1101";
	when "0101" => 
		Z(3 downto 0) <= "0100";
	when "0110" => 
		Z(3 downto 0) <= "1010";
	when "0111" => 
		Z(3 downto 0) <= "1011";
	when "1000" => 
		Z(3 downto 0) <= "0001";
	when "1001" => 
		Z(3 downto 0) <= "0010";
	when "1010" => 
		Z(3 downto 0) <= "1000";
	when "1011" => 
		Z(3 downto 0) <= "0011";
	when "1100" => 
		Z(3 downto 0) <= "0111";
	when "1101" => 
		Z(3 downto 0) <= "0110";
	when "1110" => 
		Z(3 downto 0) <= "1100";
	when others => 
		Z(3 downto 0) <= "0101";
end case;

end process;
-- Diffusion Process --
U(31 downto 28) <= Z(27 downto 24);
U(27 downto 24) <= Z(19 downto 16);
U(23 downto 20) <= Z(31 downto 28);
U(19 downto 16) <= Z(23 downto 20);
U(15 downto 12) <= Z(11 downto 8);
U(11 downto 8) <= Z(3 downto 0);
U(7 downto 4) <= Z(15 downto 12);
U(3 downto 0) <= Z(7 downto 4);

end round_function_f_arch;
