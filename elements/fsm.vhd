--NOTETO set top level entity go to Assignments > general > Top LeveL Entity > machine

library ieee;
use ieee.std_logic_1164.all;

entity machine is
    port
    (
        clk         : in  std_logic;
        data_in     : in  std_logic;
        reset       : in  std_logic;
        student_id  : out std_logic_vector(3 downto 0);
        current_state : out std_logic_vector(3 DOWNTO 0)
    );
end entity;

architecture fsm of machine is
    -- Build an enumerated type with 9 states for
    -- the state machine (9 states for parsing 9 digits of
    -- student id)
    type state_type is (s0, s1, s2, s3, s4, s5, s6,
                        s7, s8);

    -- Register to hold the current state
    signal yfsm : state_type;

begin
    process (clk, reset)
    begin
        if reset = '0' then -- NOTE::: lab5 manual code is different from hint code
				--LOW ACTIVE: RESET MUST BE 0 UNLESS RESETTING STATE!
            yfsm <= s0;
        elsif rising_edge(clk) then
            -- Determine the next state
            -- synchronously, based on
            -- the current state and the input
            case yfsm is
                when s0 => 
						if data_in = '1' then
							yfsm <= s1;
						else
							yfsm <= s0;
						end if;

                when s1 =>
						if data_in = '1' then
							yfsm <= s2;
						else
							yfsm <= s1;
						end if;

                when s2 =>
						if data_in = '1' then
							yfsm <= s3;
						else
							yfsm <= s2;
						end if;

                when s3 =>
						if data_in = '1' then
							yfsm <= s4;
						else
							yfsm <= s3;
						end if;
					 
					 when s4 =>
						if data_in = '1' then
							yfsm <= s5;
						else
							yfsm <= s4;
						end if;
					 
					 when s5 =>
						if data_in = '1' then
							yfsm <= s6;
						else
							yfsm <= s5;
						end if;
					 
					 when s6 =>
						if data_in = '1' then
							yfsm <= s7;
						else
							yfsm <= s6;
						end if;
					 
					 when s7 =>
						if data_in = '1' then
							yfsm <= s8;
						else
							yfsm <= s7;
						end if;
					 
                when s8 =>
						if data_in = '1' then
							yfsm <= s0;
						else
							yfsm <= s8;
						end if;
						
					when others =>
						yfsm <= s0;

            end case;
        end if;
    end process;

    -- Implement the Moore or Mealy logic here
    process (yfsm, data_in) -- include data_in in parameters if read only
    begin
	 
		  current_state <= (others => '0');
		  sTudent_id <= (others => '0');
		  
        case yfsm is
		  
            when s0 => 
				
					current_state <= "0000";
               student_id <= "0101";

            when s1 =>
				
					current_state <= "0001";
               student_id <= "0000";

            when s2 =>
				
					current_state <= "0010";
               student_id <= "0001";
					
				when s3 =>
				
					current_state <= "0011";
					student_id <= "0011";
				
				when s4 =>
				
					current_state <= "0100";
					student_id <= "0110";
				
				when s5 =>
				
					current_state <= "0101";
					student_id <= "0001";
				
				when s6 =>
				
					current_state <= "0110";
					student_id <= "0010";
				
				when s7 =>
				
					current_state <= "0111";
					student_id <= "1000";

            when s8 =>
				
					current_state <= "1000";
					student_id <= "0111";
					
				when others =>
					
					current_state <= "0000";
					student_id <= "0000";

        end case;
    end process;
end fsm;