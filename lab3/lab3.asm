.586
.model flat, stdcall
.stack 4096

ExitProcess PROTO, dwExitCode:DWORD

.data
valN DD 10
Sum  DD ?

.code
main:
  mov esi, 0
  mov ecx, 1
  mov edi, -1

cycle:
  mov eax, ecx
  cdq
  mov ebx, 2
  idiv ebx
  add edx, 1
  imul edx, edi
  add esi, edx
  neg edi
  inc ecx
  cmp ecx, valN
  jle cycle

  mov Sum, esi
  INVOKE ExitProcess, Sum
END main
