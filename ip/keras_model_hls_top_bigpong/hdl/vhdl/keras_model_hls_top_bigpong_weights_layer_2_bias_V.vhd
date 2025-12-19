-- ==============================================================
-- Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2020.2 (64-bit)
-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- ==============================================================
library ieee; 
use ieee.std_logic_1164.all; 
use ieee.std_logic_unsigned.all;

entity keras_model_hls_top_bigpong_weights_layer_2_bias_V_rom is 
    generic(
             DWIDTH     : integer := 6; 
             AWIDTH     : integer := 5; 
             MEM_SIZE    : integer := 32
    ); 
    port (
          addr0      : in std_logic_vector(AWIDTH-1 downto 0); 
          ce0       : in std_logic; 
          q0         : out std_logic_vector(DWIDTH-1 downto 0);
          clk       : in std_logic
    ); 
end entity; 


architecture rtl of keras_model_hls_top_bigpong_weights_layer_2_bias_V_rom is 

signal addr0_tmp : std_logic_vector(AWIDTH-1 downto 0); 
type mem_array is array (0 to MEM_SIZE-1) of std_logic_vector (DWIDTH-1 downto 0); 
signal mem : mem_array := (
    0 => "001001", 1 => "000010", 2 => "111001", 3 => "000000", 4 => "110111", 
    5 => "111101", 6 to 8=> "000000", 9 => "111010", 10 => "000000", 11 => "111110", 
    12 => "000110", 13 => "000010", 14 => "000111", 15 => "000000", 16 => "001010", 
    17 to 18=> "111100", 19 => "111010", 20 => "111001", 21 => "100101", 22 => "000010", 
    23 => "111111", 24 => "010100", 25 => "001010", 26 => "110011", 27 => "000000", 
    28 => "001000", 29 => "111000", 30 => "010010", 31 => "010011" );


begin 


memory_access_guard_0: process (addr0) 
begin
      addr0_tmp <= addr0;
--synthesis translate_off
      if (CONV_INTEGER(addr0) > mem_size-1) then
           addr0_tmp <= (others => '0');
      else 
           addr0_tmp <= addr0;
      end if;
--synthesis translate_on
end process;

p_rom_access: process (clk)  
begin 
    if (clk'event and clk = '1') then
        if (ce0 = '1') then 
            q0 <= mem(CONV_INTEGER(addr0_tmp)); 
        end if;
    end if;
end process;

end rtl;

Library IEEE;
use IEEE.std_logic_1164.all;

entity keras_model_hls_top_bigpong_weights_layer_2_bias_V is
    generic (
        DataWidth : INTEGER := 6;
        AddressRange : INTEGER := 32;
        AddressWidth : INTEGER := 5);
    port (
        reset : IN STD_LOGIC;
        clk : IN STD_LOGIC;
        address0 : IN STD_LOGIC_VECTOR(AddressWidth - 1 DOWNTO 0);
        ce0 : IN STD_LOGIC;
        q0 : OUT STD_LOGIC_VECTOR(DataWidth - 1 DOWNTO 0));
end entity;

architecture arch of keras_model_hls_top_bigpong_weights_layer_2_bias_V is
    component keras_model_hls_top_bigpong_weights_layer_2_bias_V_rom is
        port (
            clk : IN STD_LOGIC;
            addr0 : IN STD_LOGIC_VECTOR;
            ce0 : IN STD_LOGIC;
            q0 : OUT STD_LOGIC_VECTOR);
    end component;



begin
    keras_model_hls_top_bigpong_weights_layer_2_bias_V_rom_U :  component keras_model_hls_top_bigpong_weights_layer_2_bias_V_rom
    port map (
        clk => clk,
        addr0 => address0,
        ce0 => ce0,
        q0 => q0);

end architecture;


