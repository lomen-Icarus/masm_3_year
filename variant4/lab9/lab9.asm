.586
.model flat, stdcall
.stack 4096

ExitProcess PROTO, dwExitCode:DWORD
LoadLibraryA PROTO, lpLibFileName:DWORD
GetProcAddress PROTO, hModule:DWORD, lpProcName:DWORD
FreeLibrary PROTO, hLibModule:DWORD
GetStdHandle PROTO, nStdHandle:DWORD
WriteConsoleA PROTO, hConsole:DWORD, lpBuffer:DWORD, nChars:DWORD, lpWritten:DWORD, lpReserved:DWORD
Long2Str PROTO, L:DWORD

includelib long2str.lib

.data
num1     DD -12345
num2     DD 2026
dllName  DB 'long2str.dll', 0
funcName DB 'Long2Str', 0
crlf     DB 13, 10
hLib     DD 0
pFunc    DD 0
hOut     DD 0
cnt      DD 0

.code
print PROC pStr:DWORD
  mov esi, pStr
  mov ecx, 0
len_loop:
  cmp byte ptr [esi+ecx], 0
  je len_done
  inc ecx
  jmp len_loop
len_done:
  INVOKE WriteConsoleA, hOut, esi, ecx, OFFSET cnt, 0
  INVOKE WriteConsoleA, hOut, OFFSET crlf, 2, OFFSET cnt, 0
  ret
print ENDP

main:
  INVOKE GetStdHandle, -11
  mov hOut, eax

  INVOKE Long2Str, num1
  INVOKE print, eax

  INVOKE LoadLibraryA, OFFSET dllName
  mov hLib, eax
  cmp eax, 0
  je finish
  INVOKE GetProcAddress, hLib, OFFSET funcName
  mov pFunc, eax
  cmp eax, 0
  je free_lib
  push num2
  call pFunc
  INVOKE print, eax
free_lib:
  INVOKE FreeLibrary, hLib

finish:
  INVOKE ExitProcess, 0
END main
