%define ASCII_ZERO 0x30

section .text
  global to_num

to_num: ; dil: char -> void
  add dil, ASCII_ZERO
  ret
