-- ==============================================================
-- Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2020.2 (64-bit)
-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- ==============================================================
library ieee; 
use ieee.std_logic_1164.all; 
use ieee.std_logic_unsigned.all;

entity keras_model_hls_top_bigpong_layer_3_weights_V_0_0_rom is 
    generic(
             DWIDTH     : integer := 8; 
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
    0 => "10100000", 1 => "11101110", 2 => "00010000", 3 => "11010010", 
    4 => "11111101", 5 => "10100010", 6 => "01010101", 7 => "11100111", 
    8 => "00101101", 9 => "00110100", 10 => "00100001", 11 => "11001111", 
    12 => "00010011", 13 => "00111010", 14 => "10110000", 15 => "10011110", 
    16 => "00100100", 17 => "11011100", 18 => "01000001", 19 => "10011001", 
    20 => "00001101", 21 => "00011010", 22 => "11011100", 23 => "11101100", 
    24 => "00010110", 25 => "10100011", 26 => "10110111", 27 => "10101111", 
    28 => "11011100", 29 => "01000100", 30 => "00010100", 31 => "11010010", 
    32 => "11111100", 33 => "01001111", 34 => "11011111", 35 => "01001111", 
    36 => "00010000", 37 => "01100001", 38 => "11010011", 39 => "00110111", 
    40 to 41=> "10101101", 42 => "10100101", 43 => "01000101", 44 => "10110100", 
    45 => "10101111", 46 => "01011100", 47 => "11010010", 48 => "10111010", 
    49 => "11001100", 50 => "00110110", 51 => "11100100", 52 => "00110010", 
    53 => "11111111", 54 => "10100010", 55 => "11101100", 56 => "01010110", 
    57 => "11000001", 58 => "10010100", 59 => "01000100", 60 => "11110010", 
    61 => "11110000", 62 => "01110001", 63 => "11101010", 64 => "00111110", 
    65 => "11010100", 66 => "01011011", 67 => "01000101", 68 => "11011110", 
    69 => "00011110", 70 => "00101100", 71 => "10010101", 72 => "01101011", 
    73 => "10101101", 74 => "10110001", 75 => "11000101", 76 => "01010000", 
    77 => "11000111", 78 => "00010011", 79 => "00011101", 80 => "10010111", 
    81 => "11111010", 82 => "11100010", 83 => "00100000", 84 => "10101110", 
    85 => "01011011", 86 => "00100110", 87 => "11011001", 88 => "11100101", 
    89 => "00101111", 90 => "01100000", 91 => "11101101", 92 => "10010100", 
    93 => "10011101", 94 => "01010111", 95 => "10111011", 96 => "11010000", 
    97 => "11001001", 98 => "00010010", 99 => "01000000", 100 => "00100010", 
    101 => "01010111", 102 => "00000000", 103 => "00010010", 104 => "11001111", 
    105 => "01001111", 106 => "11000000", 107 => "00010101", 108 => "10110000", 
    109 => "11101111", 110 => "00000100", 111 => "00000111", 112 => "11011101", 
    113 => "00111100", 114 => "11000101", 115 => "01001111", 116 => "01000000", 
    117 => "10110111", 118 => "01000110", 119 => "11111000", 120 => "00001100", 
    121 => "00100001", 122 => "11011011", 123 => "10110001", 124 => "11001111", 
    125 => "10111111", 126 => "10101110", 127 => "11000011", 128 => "11100011", 
    129 => "10101000", 130 => "01001110", 131 => "00010001", 132 => "01011110", 
    133 => "00001011", 134 => "01000001", 135 => "00000100", 136 => "11000110", 
    137 => "11010010", 138 => "00100001", 139 => "01001000", 140 => "10101000", 
    141 => "10101010", 142 => "00001011", 143 => "11101000", 144 => "10111100", 
    145 => "00101101", 146 => "01000101", 147 => "10011010", 148 => "00110100", 
    149 => "01000111", 150 => "11101010", 151 => "11000001", 152 => "10011101", 
    153 => "00010111", 154 => "00011110", 155 => "00111110", 156 => "00110011", 
    157 => "10101101", 158 => "01000111", 159 => "10111010" );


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
        DataWidth : INTEGER := 8;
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


