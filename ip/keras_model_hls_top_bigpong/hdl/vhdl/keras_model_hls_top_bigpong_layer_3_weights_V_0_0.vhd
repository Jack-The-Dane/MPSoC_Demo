-- ==============================================================
-- Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2020.2 (64-bit)
-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- ==============================================================
library ieee; 
use ieee.std_logic_1164.all; 
use ieee.std_logic_unsigned.all;

entity keras_model_hls_top_bigpong_layer_3_weights_V_0_0_rom is 
    generic(
             DWIDTH     : integer := 9; 
             AWIDTH     : integer := 8; 
             MEM_SIZE    : integer := 160
    ); 
    port (
          addr0      : in std_logic_vector(AWIDTH-1 downto 0); 
          ce0       : in std_logic; 
          q0         : out std_logic_vector(DWIDTH-1 downto 0);
          clk       : in std_logic
    ); 
end entity; 


architecture rtl of keras_model_hls_top_bigpong_layer_3_weights_V_0_0_rom is 

signal addr0_tmp : std_logic_vector(AWIDTH-1 downto 0); 
type mem_array is array (0 to MEM_SIZE-1) of std_logic_vector (DWIDTH-1 downto 0); 
signal mem : mem_array := (
    0 => "101111101", 1 => "000001011", 2 => "000110110", 3 to 4=> "110110010", 
    5 => "110000100", 6 => "111001101", 7 => "000010001", 8 => "110111001", 
    9 => "111010000", 10 => "000010100", 11 => "000001110", 12 => "001001101", 
    13 => "110111011", 14 => "110100010", 15 => "111101111", 16 => "111101000", 
    17 => "111101001", 18 => "000100110", 19 => "000110001", 20 => "000101000", 
    21 => "111001011", 22 => "111110001", 23 => "000000111", 24 => "000010101", 
    25 => "000001111", 26 => "000011100", 27 => "111011000", 28 => "001001011", 
    29 => "111001100", 30 => "101110101", 31 => "110010111", 32 => "110000101", 
    33 => "000111000", 34 => "110111010", 35 => "000000000", 36 => "001011111", 
    37 => "111101110", 38 => "101100001", 39 => "101110000", 40 => "111110000", 
    41 => "110100101", 42 => "110101001", 43 => "101111111", 44 => "110110100", 
    45 => "111000110", 46 => "000111101", 47 => "110111100", 48 => "110011011", 
    49 => "111100110", 50 => "000000111", 51 => "111101000", 52 => "111100101", 
    53 => "110100011", 54 => "000101100", 55 => "000111000", 56 => "111110111", 
    57 => "000111111", 58 => "000111101", 59 => "111100111", 60 => "110111011", 
    61 => "110010001", 62 => "110101101", 63 => "111001000", 64 => "000011001", 
    65 => "111000010", 66 => "001111010", 67 => "000111110", 68 => "110001101", 
    69 => "001010101", 70 => "000011001", 71 => "000011111", 72 => "000111111", 
    73 => "000011000", 74 => "110111100", 75 => "111001010", 76 => "000111100", 
    77 => "111001010", 78 => "111001011", 79 => "111010101", 80 => "001000011", 
    81 => "110010011", 82 => "110101011", 83 => "111011001", 84 => "000001110", 
    85 => "111101011", 86 => "111001111", 87 => "000100011", 88 => "111101001", 
    89 => "001001010", 90 => "110010010", 91 => "111010001", 92 => "000111010", 
    93 => "001010010", 94 => "110110101", 95 => "111100111", 96 => "001011011", 
    97 to 98=> "001010001", 99 => "111010110", 100 => "111010001", 101 => "110100011", 
    102 => "111001100", 103 => "001001011", 104 => "000111111", 105 => "110111101", 
    106 => "000000001", 107 => "110111110", 108 => "001100010", 109 => "000110011", 
    110 => "001001111", 111 => "110110111", 112 => "001000100", 113 => "000100110", 
    114 => "001010110", 115 => "110100101", 116 => "001001010", 117 => "000010100", 
    118 => "111111001", 119 => "110001010", 120 => "111111101", 121 => "001001010", 
    122 => "111111111", 123 => "101101110", 124 => "000011100", 125 => "111000111", 
    126 => "110111000", 127 => "000110100", 128 => "000100001", 129 to 130=> "111110010", 
    131 => "001110011", 132 => "001000011", 133 => "001000000", 134 => "001001011", 
    135 => "110100000", 136 => "111011101", 137 => "000101000", 138 => "001010010", 
    139 => "000001101", 140 => "101000000", 141 => "000101110", 142 => "111001010", 
    143 => "110010101", 144 => "110111100", 145 => "000011110", 146 => "111011111", 
    147 => "110101110", 148 => "000001111", 149 => "000101101", 150 => "111011010", 
    151 => "111101010", 152 => "111110000", 153 => "101110011", 154 => "000010110", 
    155 => "111111100", 156 => "111101110", 157 => "110001111", 158 => "000010110", 
    159 => "101000101" );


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

entity keras_model_hls_top_bigpong_layer_3_weights_V_0_0 is
    generic (
        DataWidth : INTEGER := 9;
        AddressRange : INTEGER := 160;
        AddressWidth : INTEGER := 8);
    port (
        reset : IN STD_LOGIC;
        clk : IN STD_LOGIC;
        address0 : IN STD_LOGIC_VECTOR(AddressWidth - 1 DOWNTO 0);
        ce0 : IN STD_LOGIC;
        q0 : OUT STD_LOGIC_VECTOR(DataWidth - 1 DOWNTO 0));
end entity;

architecture arch of keras_model_hls_top_bigpong_layer_3_weights_V_0_0 is
    component keras_model_hls_top_bigpong_layer_3_weights_V_0_0_rom is
        port (
            clk : IN STD_LOGIC;
            addr0 : IN STD_LOGIC_VECTOR;
            ce0 : IN STD_LOGIC;
            q0 : OUT STD_LOGIC_VECTOR);
    end component;



begin
    keras_model_hls_top_bigpong_layer_3_weights_V_0_0_rom_U :  component keras_model_hls_top_bigpong_layer_3_weights_V_0_0_rom
    port map (
        clk => clk,
        addr0 => address0,
        ce0 => ce0,
        q0 => q0);

end architecture;


