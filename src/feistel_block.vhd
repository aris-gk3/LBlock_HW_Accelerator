library ieee;
use ieee.std_logic_1164.all;
--use ieee.numeric_std.all;
use ieee.std_logic_unsigned.all;

entity feistel_block is
port(X: in std_logic_vector(63 downto 0);
	K_i: in std_logic_vector(31 downto 0);
	mode: in std_logic;
	X_next: out std_logic_vector(63 downto 0));
end feistel_block;

architecture feistel_block_arch of feistel_block is

component round_function_f
port(X_i,K_i: in std_logic_vector(31 downto 0);
	U: out std_logic_vector(31 downto 0));
end component;

signal F,X_up,X_down,X_down_rot,X_up_next,X_up_next_rot,X_down_next: std_logic_vector(31 downto 0);

begin
-----    Combinational Logic    -----
X_up <= X(63 downto 32);
X_down <= X(31 downto 0);
F_function: round_function_f port map(X_up,K_i,F);
X_up_next <= F xor X_down_rot;
X_down_next <= X_up;
X_next <= X_up_next_rot & X_down_next;

-- MUX for Left Shift --
process(mode,X_down)
begin
case mode is --even if these MUXes have same select they are in different places
	when '1' =>
		X_down_rot <= X_down(23 downto 0)&X_down(31 downto 24);
	when others =>
		X_down_rot <= X_down;
end case;
end process;

-- MUX for Right Shift --
process(mode,X_up_next)
begin
case mode is
	when '1' =>
		X_up_next_rot <= X_up_next;
	when others =>
		X_up_next_rot <= (X_up_next(7 downto 0)&X_up_next(31 downto 8));
end case;
end process;

end feistel_block_arch;
