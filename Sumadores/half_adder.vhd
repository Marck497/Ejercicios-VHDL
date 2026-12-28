library IEEE;
use IEEE.std_logic_1164.all;

entity half_adder is
port(

        A, B : in std_logic;
        Cout, S : out std_logic

    );

end entity;

architecture behave of half_adder is
begin

    S <= A xor B;
    Cout <= A and B;

end behave;