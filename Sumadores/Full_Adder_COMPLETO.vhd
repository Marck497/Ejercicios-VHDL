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

    signal s1, c1, c2 : std_logic; 

begin

    ha1: half_adder 
    port map(

        A => A,
        B => B,
        s => s1,
        Cout => C1

    );

    ha2: half_adder
    port map(

        A => s1,
        B => cin,
        s => s,
        Cout => C2 

    );

    cout <= c1 or c2;

end behave;