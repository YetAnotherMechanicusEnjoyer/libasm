%define NEWLINE 0xA
%define ASCII_ZERO 0x30

section .rodata
  test_1 db "hello   world", 0
  sep_1 db " ", 0

  test_2 db "  alpha beta  ", 0
  sep_2 db " ", 0

  test_3 db "red-green_blue", 0
  sep_3 db "-_", 0

  test_4 db "   ", 0
  sep_4 db " ", 0

  test_5 db 0
  sep_5 db " ", 0

  test_6 db "12", 0
  test_7 db "12a", 0
  test_8 db "-12", 0
  test_9 db "zer", 0

  null_msg db "(NULL)", NEWLINE, 0
  newline db NEWLINE, 0

section .text
  global tests

  extern slice
  extern strlen
  extern free
  extern putchar
  extern putstr
  extern is_num
  extern to_num

tests: ; rdi: string, rsi: separators
  call test_slice

  lea rdi, [rel test_1]
  lea rsi, [rel sep_1]
  call test_slice

  lea rdi, [rel test_2]
  lea rsi, [rel sep_2]
  call test_slice

  lea rdi, [rel test_3]
  lea rsi, [rel sep_3]
  call test_slice

  lea rdi, [rel test_4]
  lea rsi, [rel sep_4]
  call test_slice

  lea rdi, [rel test_5]
  lea rsi, [rel sep_5]
  call test_slice

  lea rdi, [rel test_5]
  call test_num

  lea rdi, [rel test_6]
  call test_num

  lea rdi, [rel test_7]
  call test_num

  lea rdi, [rel test_8]
  call test_num

  lea rdi, [rel test_9]
  call test_num

  xor eax, eax
  ret

test_num: ; rdi: string
  push r12

  mov r12, rdi
  call putstr

  lea rdi, [rel sep_5]
  call putstr

  mov rdi, r12
  call is_num

  mov rdi, rax
  call to_num
  call putchar

  mov rdi, NEWLINE
  call putchar

  pop r12
  ret

test_slice: ; rdi: string, rsi: separators
  push rbx
  push r12
  push r13
  push r14

  call slice
  test rax, rax
  jz .empty

  mov r12, rax
  xor rbx, rbx

.loop:
  mov rdi, [r12 + rbx * 8]
  test rdi, rdi
  jz .free_array

  call putstr

  lea rdi, [rel newline]
  call putstr

  mov rdi, [r12 + rbx * 8]
  call strlen
  inc rax

  mov r13, rax
  mov rdi, [r12 + rbx * 8]
  mov rsi, r13
  call free

  inc rbx
  jmp .loop

.free_array:
  mov rdi, r12
  lea rsi, [rbx * 8 + 8]
  call free
  jmp .exit

.empty:
  lea rdi, [rel null_msg]
  call putstr

.exit:
  pop r14
  pop r13
  pop r12
  pop rbx
  ret

