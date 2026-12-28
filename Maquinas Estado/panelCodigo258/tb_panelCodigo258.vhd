library IEEE;
use IEEE.std_logic_1164.all;

entity tb_panelCodigo258 is
end tb_panelCodigo258_tb;

architecture structural of tb_panelCodigo258 is

    component panelCodigo258 is
    port(

        CLK, RST, VALID : in std_logic;
        KEY             : in std_logic_vector(3 DOWNTO 0);
        ERR, OP         : out std_logic

    );
    end component;

    signal CLK   : std_logic := '0';
    signal RST   : std_logic := '0';
    signal VALID : std_logic := '0';
    signal KEY   : std_logic_vector(3 downto 0) := "0000";
    signal ERR   : std_logic;
    signal OP    : std_logic;

    constant clk_p : time := 10 ns;

begin

    DUT: panelCodigo258
    port map(
        CLK   => CLK,
        RST   => RST,
        VALID => VALID,
        KEY   => KEY,
        ERR   => ERR,
        OP    => OP
    );

    process begin

        clk <= '0';
        wait for clk_p/2;
        clk <= '1';
        wait for clk_p/2;

    end process;

    process begin

        RST <= '1'; --Activo el reset para que no haya valores indeterminados
        wait for clk_p;
        RST <= '0';
        wait for clk_p;
        
        --PRUEBA 1

        VALID <= '1';
        KEY <= "0010";
        wait for clk_p;
        VALID <= '0';
        KEY <= "0010";
        wait for clk_p;
        VALID <= '1';
        KEY <= "0101";
        wait for clk_p;
        VALID <= '0';
        KEY <= "0101";
        wait for clk_p;
        VALID <= '1';
        KEY <= "1000";
        wait for clk_p;
        VALID <= '0';
        KEY <= "1000";
        wait for clk_p;

        --FIN PRUEBA 1

        RST <= '1'; --Activo el reset
        wait for clk_p;
        RST <= '0';
        wait for clk_p;

        --PRUEBA 2

        VALID <= '1';
        KEY <= "0011";
        wait for clk_p;
        VALID <= '0';
        KEY <= "0010";
        wait for clk_p;

        --FIN PRUEBA 2

        RST <= '1'; --Activo el reset
        wait for clk_p;
        RST <= '0';
        wait for clk_p;

        --PRUEBA 3

        VALID <= '1';
        KEY <= "0010";
        wait for clk_p;
        VALID <= '0';
        KEY <= "0010";
        wait for clk_p;
        VALID <= '1';
        KEY <= "0100";
        wait for clk_p;
        VALID <= '0';
        KEY <= "0100";
        wait;

        --FIN PRUEBA 3

    end process;

end structural;