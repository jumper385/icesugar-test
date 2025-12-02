library ieee;
use ieee.std_logic_1164.all;

entity top is
        port (
                d_o : out std_logic
        );
end top;

architecture rtl of top is

        COMPONENT SB_HFOSC
                GENERIC (CLKHF_DIV : STRING := "0b00");
                PORT (
                        CLKHFEN : IN STD_LOGIC;
                        CLKHFPU : IN STD_LOGIC;
                        CLKHF : OUT STD_LOGIC
                );
        END COMPONENT;

        SIGNAL clk_hf : std_logic;

begin

        u_osc : SB_HFOSC
        GENERIC MAP(CLKHF_DIV => "0b00")
        PORT MAP(
                CLKHFEN => '1',
                CLKHFPU => '1',
                CLKHF => clk_hf
        );


        d_o <= clk_hf;

end architecture;
