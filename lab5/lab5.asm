.586
.model flat, stdcall
.stack 4096

ExitProcess PROTO, dwExitCode:DWORD

ROWS_COUNT EQU 3
COLS_COUNT EQU 4

.data
matrix DD -3,  0,  7, -5
       DD  2, -8,  1,  4
       DD -6,  9,  0, -2
num    DD 0

.code
main:
  mov ebx, 0

row_cycle:
  mov esi, 0

col_cycle:
  mov eax, matrix[ebx][esi]
  cmp eax, 0
  jge next_element
  inc num

next_element:
  add esi, 4
  cmp esi, COLS_COUNT*4
  jl col_cycle
  add ebx, COLS_COUNT*4
  cmp ebx, ROWS_COUNT*COLS_COUNT*4
  jl row_cycle

  INVOKE ExitProcess, num
END main
