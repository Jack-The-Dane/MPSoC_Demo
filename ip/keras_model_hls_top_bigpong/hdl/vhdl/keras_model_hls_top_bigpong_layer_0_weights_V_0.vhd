-- ==============================================================
-- Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2020.2 (64-bit)
-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- ==============================================================
library ieee; 
use ieee.std_logic_1164.all; 
use ieee.std_logic_unsigned.all;

entity keras_model_hls_top_bigpong_layer_0_weights_V_0_rom is 
    generic(
             DWIDTH     : integer := 8; 
             AWIDTH     : integer := 7; 
             MEM_SIZE    : integer := 72
    ); 
    port (
          addr0      : in std_logic_vector(AWIDTH-1 downto 0); 
          ce0       : in std_logic; 
          q0         : out std_logic_vector(DWIDTH-1 downto 0);
          clk       : in std_logic
    ); 
end entity; 


architecture rtl of keras_model_hls_top_bigpong_layer_0_weights_V_0_rom is 

signal addr0_tmp : std_logic_vector(AWIDTH-1 downto 0); 
type mem_array is array (0 to MEM_SIZE-1) of std_logic_vector (DWIDTH-1 downto 0); 
signal mem : mem_array := (
    0 => "00000000", 1 => "11000110", 2 => "11001110", 3 => "00110000", 
    4 => "00101101", 5 => "00100001", 6 => "11011001", 7 => "11011100", 
    8 => "10111101", 9 => "00011110", 10 => "11110001", 11 => "11110000", 
    12 => "00011110", 13 => "00100110", 14 => "00010101", 15 => "11100011", 
    16 => "11001110", 17 => "11011101", 18 => "10110100", 19 => "11010100", 
    20 => "00001111", 21 => "11111111", 22 => "00010100", 23 => "11010100", 
    24 => "00000000", 25 to 26=> "01001001", 27 => "00000101", 28 => "00101010", 
    29 => "00111111", 30 => "00001010", 31 => "00110101", 32 => "10111110", 
    33 => "11010111", 34 => "00100001", 35 => "11010001", 36 => "00011000", 
    37 => "00000001", 38 => "01000011", 39 => "00110011", 40 => "11110110", 
    41 => "00000010", 42 => "00110100", 43 => "00011101", 44 => "11101100", 
    45 => "10101000", 46 => "00011001", 47 => "11111010", 48 => "00100000", 
    49 => "00000011", 50 => "00001011", 51 => "00000010", 52 => "11000011", 
    53 => "11100100", 54 => "00110011", 55 => "11101010", 56 => "00110111", 
    57 => "11011110", 58 => "11100111", 59 => "00001111", 60 => "00000010", 
    61 => "11111011", 62 => "00111111", 63 => "00010001", 64 => "11001111", 
    65 => "00011111", 66 => "11101001", 67 => "00010111", 68 => "00111011", 
    69 => "11101101", 70 => "00011010", 71 => "11101000" );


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

entity keras_model_hls_top_bigpong_layer_0_weights_V_0 is
    generic (
        DataWidth : INTEGER := 8;
        AddressRange : INTEGER := 72;
        AddressWidth : INTEGER := 7);
    port (
        reset : IN STD_LOGIC;
        clk : IN STD_LOGIC;
        address0 : IN STD_LOGIC_VECTOR(AddressWidth - 1 DOWNTO 0);
        ce0 : IN STD_LOGIC;
        q0 : OUT STD_LOGIC_VECTOR(DataWidth - 1 DOWNTO 0));
end entity;

architecture arch of keras_model_hls_top_bigpong_layer_0_weights_V_0 is
    component keras_model_hls_top_bigpong_layer_0_weights_V_0_rom is
        port (
            clk : IN STD_LOGIC;
            addr0 : IN STD_LOGIC_VECTOR;
            ce0 : IN STD_LOGIC;
            q0 : OUT STD_LOGIC_VECTOR);
    end component;



begin
    keras_model_hls_top_bigpong_layer_0_weights_V_0_rom_U :  component keras_model_hls_top_bigpong_layer_0_weights_V_0_rom
    port map (
        clk => clk,
        addr0 => address0,
        ce0 => ce0,
        q0 => q0);

end architecture;


