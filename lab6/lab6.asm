.586
.model flat, stdcall
.stack 4096

ExitProcess PROTO, dwExitCode:DWORD

SWAP_EVEN MACRO w1, w2, len, cnt
  LOCAL cycle, finish
  cld
  lea esi, w1
  lea edi, w2
  inc esi
  inc edi
  mov ecx, len
  shr ecx, 1
  jecxz finish
cycle:
  lodsb
  mov ah, [edi]
  stosb
  mov [esi-1], ah
  inc esi
  inc edi
  inc cnt
  loop cycle
finish:
ENDM

.data
word1   DB 'slon'
word2   DB 'sneg'
wordLen DD 4
num     DD 0

.code
main:
  SWAP_EVEN word1, word2, wordLen, num
  INVOKE ExitProcess, num
END main
