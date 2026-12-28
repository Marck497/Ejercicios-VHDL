library IEEE;
use IEEE.std_logic_1164.all;

entity SOLAPA_1001 is 
    port(

        en, x, CLK, RST : in std_logic;
        z     : out std_logic

    );

end SOLAPA_1001;

architecture behave of SOLAPA_1001 is

type state_type is (S0, S1, S2, S3, S4);
signal cs, nxs : state_type;

begin

    process(CLK, RST) begin

        if RST = '0' then --ASINCRONO A LVL BAJO

            cs <= S0;

        elsif rising_edge(CLK) then

            cs <= nxs;

        end if;

    end process;

    process(cs, en, x) begin

        case cs is

            when S0 =>

                z <= '0';

                if ((en = '1') AND (x = '1'))  then
                    
                    nxs <= S1;

                else

                    nxs <= S0;
                    
                end if;
            
            when S1 =>

                z <= '0';

                if ((en = '1') AND (x = '0')) then

                    nxs <= S2;

                else

                    nxs <= S1;

                end if;

            when S2 =>

                z <= '0';

                if en = '0' then

                    nxs <= S2;

                else

                    if x = '1' then

                        nxs <= S1;

                    else 

                        nxs <= S3;

                    end if;

                end if;

            when S3 =>

                z <= '0';

                if en = '0' then

                    nxs <= S3;

                else

                    if x = '1' then

                        nxs <= S4;

                    else 

                        nxs <= S0;

                    end if;

                end if;

            when S4 =>

                z <= '1';

                if en = '0' then

                    nxs <= S4;

                else

                    if x = '1' then

                        nxs <= S1;

                    else 

                        nxs <= S2;

                    end if;

                end if;

            when others => 
            
                nxs <= S0;

        end case;

    end process;

end behave;                              