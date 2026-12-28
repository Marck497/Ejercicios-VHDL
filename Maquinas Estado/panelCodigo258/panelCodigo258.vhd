library IEEE;
use IEEE.std_logic_1164.all;

entity panelCodigo258 is
port(

    CLK, RST, VALID : in std_logic;
    KEY             : in std_logic_vector(3 DOWNTO 0);
    ERR, OP     : out std_logic

);
end panelCodigo258;

architecture behave of panelCodigo258 is

type state_type is (S0, S1, S2, S3, SE);
signal cs, nxs : state_type;

begin

    process(CLK, RST)
    begin

        if rising_edge(CLK) then
            
            if RST = '1' then --SINCRONO ACTIVO A LVL ALTO
                
                cs <= S0;

            else 

                cs <= nxs;
            
            end if;

        end if;

    end process;

    process(cs, VALID, KEY)
    begin

        case cs is

            when S0 =>

                ERR <= '0';
                OP <= '0';

                if valid = '0' then
                    nxs <= cs;
                
                elsif key = "0010" then
                    nxs <= S1;

                else
                    nxs <= SE;
                
                end if;

            when S1 =>

                ERR <= '0';
                OP <= '0';

                if valid = '0' then
                    nxs <= cs;
                
                elsif key = "0101" then
                    nxs <= S2;

                else
                    nxs <= SE;
                
                end if;

            when S2 =>

                ERR <= '0';
                OP <= '0';

                if valid = '0' then
                    nxs <= cs;
                
                elsif key = "1000" then
                    nxs <= S3;

                else
                    nxs <= SE;
                
                end if;

            when S3 =>

                OP <= '1';
                ERR <= '0';
                nxs <= S0;

            when SE =>
                OP <= '0';
                ERR <= '1';
                nxs <= S0;

            when others => nxs <= S0;

        end case;
    
    end process;

end behave;