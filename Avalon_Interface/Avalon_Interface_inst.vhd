	component Avalon_Interface is
		port (
			avalonip_leds_readdata : out std_logic_vector(7 downto 0);        -- readdata
			clk_clk                : in  std_logic                    := 'X'; -- clk
			reset_reset_n          : in  std_logic                    := 'X'  -- reset_n
		);
	end component Avalon_Interface;

	u0 : component Avalon_Interface
		port map (
			avalonip_leds_readdata => CONNECTED_TO_avalonip_leds_readdata, -- avalonip_leds.readdata
			clk_clk                => CONNECTED_TO_clk_clk,                --           clk.clk
			reset_reset_n          => CONNECTED_TO_reset_reset_n           --         reset.reset_n
		);

