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
    cout <= A and B;

end behave;

entity full_adder is
    
    port(

        A, B, Cin : in std_logic;
        S, Cout : out std_logic

    );

end entity;

architecture behave of full_adder is

    component half_adder is 

        port(

            A, B : in std_logic;
            Cout, S : out std_logic

        );

    end component;

    signal 

begin

end behave;