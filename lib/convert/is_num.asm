%define ASCII_ZERO 0x30
%define ASCII_NINE 0x39
%define ASCII_MINUS 0x2D

section .text
  global is_num

is_num: ; rdi: string -> 0!1
  xor rax, rax
  xor rcx, rcx

  mov dl, byte [rdi + rcx]
  test dl, dl
  jz .exit

  cmp dl, ASCII_MINUS
  jne .loop_check
  inc rcx

.loop_check:
  mov dl, byte [rdi + rcx]
  test dl, dl
  jz .ok

  cmp dl, ASCII_ZERO
  jb .exit
  cmp dl, ASCII_NINE
  ja .exit

  inc rcx
  jmp .loop_check

.ok:
  inc al

.exit:
  ret
