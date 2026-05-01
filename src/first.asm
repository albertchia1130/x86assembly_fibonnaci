section .text
global main
extern printf

main:
  mov ecx, 1
  mov eax, 1
loop:
  pushad
  push ecx
  push message
  call printf
  add esp, 8
  popad
  mov  edx,ecx
  add  ecx,eax
  mov  eax,edx
  jno  loop
  ret

message db "Register = %d", 10, 0