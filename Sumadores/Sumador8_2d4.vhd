library IEEE;
use IEEE.std_logic_1164.all;

entity sumador8_2d4 is 
    
    port(

        A, B : in std_logic_vector(7 downto 0);
        Cin  : in std_logic;
        Cout : out std_logic;
        S    : out std_logic_vector(7 downto 0)

    );

end sumador8_2d4;

architecture behave of sumador8_2d4 is

    component adder_4b 
    port(

        A, B : in std_logic_vector(3 downto 0);
        Cin  : in std_logic;
        Cout : out std_logic;
        S    : out std_logic_vector(3 downto 0)

    );

    end component;

    signal c1 : std_logic;

begin

    A4B_1: adder_4b 
    port map(

        A => A(3 downto 0),
        B => B(3 downto 0),
        Cin => Cin,
        Cout => c1,
        S => S(3 downto 0)

    );

    A4B_2: adder_4b 
    port map(

        A => A(7 downto 4),
        B => B(7 downto 4),
        Cin => c1,
        Cout => Cout,
        S => S(7 downto 4)

    );

end behave;