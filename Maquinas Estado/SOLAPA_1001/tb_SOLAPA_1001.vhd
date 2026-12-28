library IEEE;
use IEEE.std_logic_1164.all;

entity tb_SOLAPA_1001 is
end tb_SOLAPA_1001;

architecture structural of tb_SOLAPA_1001 is

component SOLAPA_1001 is
port(

    en, x, CLK, RST : in std_logic;
    z     : out std_logic

);

end component;

signal en, x, CLK, RST, z : std_logic;

constant clk_p : time := 20 ns;

begin

    UUT: SOLAPA_1001 port map(

            en => en,
            x => x,
            CLK => CLK,
            RST => RST,
            z => z

        );

    process begin

        CLK <= '0';
        wait for clk_p/2;
        CLK <= '1';
        wait for clk_p/2;

    end process;

    process begin

        RST <= '0';
        wait for 15 ns;
        RST <= '1';
        wait;

    end process;

    process begin
        x <= '0';
        en <= '1';
        wait for clk_p;
        x <= '1';
        en <= '1';
        wait for clk_p;
        x <= '0';
        en <= '1';
        wait for clk_p;
        x <= '0';
        en <= '1';
        wait for clk_p;
        x <= '1';
        en <= '1';
        wait for clk_p;
        x <= '0';
        en <= '1';
        wait for clk_p;
        x <= '0';
        en <= '1';
        wait for clk_p;
        x <= '1';
        en <= '1';
        wait for clk_p;
        x <= '1';
        en <= '1';
        wait for clk_p;
        x <= '0';
        en <= '1';
        wait for clk_p;
        x <= '0';
        en <= '1';
        wait for clk_p;
        x <= '1';
        en <= '1';
        wait for clk_p;
        x <= '1';
        en <= '1';
        wait;

    end process;

end structural;