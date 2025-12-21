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
    0 => "11000000", 1 => "11100001", 2 => "00100011", 3 => "00111100", 
    4 => "00001101", 5 => "11100000", 6 => "11010001", 7 => "00011000", 
    8 => "11111000", 9 => "11001000", 10 => "10111011", 11 => "01000110", 
    12 => "00111011", 13 => "00010100", 14 => "00101111", 15 => "11100011", 
    16 => "00110100", 17 => "00011110", 18 => "00111000", 19 => "11011000", 
    20 => "11001001", 21 => "00111010", 22 => "11100110", 23 => "11010110", 
    24 => "11000010", 25 => "00001100", 26 => "00001101", 27 => "00101000", 
    28 => "00001001", 29 => "11000000", 30 => "00000010", 31 => "00011010", 
    32 => "11101110", 33 => "11000101", 34 => "00101000", 35 => "11111101", 
    36 => "10111110", 37 => "10111100", 38 => "00000110", 39 => "00000010", 
    40 => "11001011", 41 => "11000000", 42 => "11010110", 43 => "11101001", 
    44 => "00110101", 45 => "00001010", 46 => "11000110", 47 => "11010101", 
    48 => "00100111", 49 => "11100010", 50 => "00111001", 51 => "11101100", 
    52 => "10111110", 53 => "00001111", 54 => "11101011", 55 => "00111111", 
    56 => "00001011", 57 => "11001010", 58 => "00100111", 59 => "11011000", 
    60 => "00010000", 61 => "00001100", 62 => "00010011", 63 => "01000001", 
    64 => "00111011", 65 => "01000001", 66 => "11111110", 67 => "11011010", 
    68 => "11011011", 69 => "00111010", 70 => "11011100", 71 => "00100111" );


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


