library IEEE;
use IEEE.std_logic_1164.all;

-- Sumador de 2 bits pero de momento no implemento acarreo

entity half_adder is
    
    port(

        A, B : in std_logic;
        Cout, S : out std_logic

    );

end half_adder;

architecture behave of half_adder is
begin

    S <= A xor B;
    Cout <= A and B;

end behave;


-- 1 Full ADDER SON 2 half_adder

library IEEE;
use IEEE.std_logic_1164.all;

entity full_adder is 

    port(

        A, B, Cin : in std_logic;
        Cout, S   : out std_logic

    );

end full_adder;

architecture behave of full_adder is

    component half_adder is
        
        port(

            A, B : in std_logic;
            Cout, S : out std_logic

        );

    end component;

    signal s1, c1, c2: std_logic;

begin

    h1: half_adder 
    port map(

        A => A,
        B => B,
        s => s1,
        Cout => c1

    );

    h2: half_adder
    port map(

        A => s1,
        B => Cin,
        s => S,
        Cout => c2

    );

    Cout <= c1 or c2;

end behave;

-- Ahora si podremos sumar 2 bits y tener uno para el acarreo

library IEEE;
use IEEE.std_logic_1164.all;

entity adder_4b is 
    
    port(

        A, B      : in std_logic_vector(3 DOWNTO 0); 
        Cin       : in std_logic;
        Cout      : out std_logic;
        S         : out std_logic_vector(4 DOWNTO 0) --En el caso de que fuera un resultado de 5 bits esta contemplado en la salida final, ya que el bit que falta seria el del acarreo

    );

end adder_4b;

architecture behave of adder_4b is

    component full_adder is 
        
        port(

            A, B, Cin : in std_logic;
            S, Cout   : out std_logic    
        );

    end component;

    signal c1, c2, c3 : std_logic;

begin

    FA1: full_adder 
    port map(

        A => A(0),
        B => B(0),
        Cin => Cin,
        S => S(0),
        Cout => c1

    );

    FA2: full_adder 
    port map(

        A => A(1),
        B => B(1),
        Cin => C1,
        S => S(1),
        Cout => c2

    );
    
    FA3: full_adder 
    port map(

        A => A(2),
        B => B(2),
        Cin => c2,
        S => S(2),
        Cout => c3

    );

    FA4: full_adder 
    port map(

        A => A(3),
        B => B(3),
        Cin => c3,
        S => S(3),
        Cout => S(4)

    );

end behave;