.586
.model flat, stdcall

.data
buf DB 12 DUP(0)

.code
DllMain PROC hInst:DWORD, reason:DWORD, reserved:DWORD
  mov eax, 1
  ret
DllMain ENDP

Long2Str PROC L:DWORD
  push ebx
  push esi
  push edi
  mov eax, L
  mov edi, OFFSET buf+11
  mov byte ptr [edi], 0
  mov esi, 0
  cmp eax, 0
  jge conv
  neg eax
  mov esi, 1
conv:
  mov ebx, 10
digit:
  mov edx, 0
  div ebx
  add dl, '0'
  dec edi
  mov [edi], dl
  cmp eax, 0
  jne digit
  cmp esi, 0
  je done
  dec edi
  mov byte ptr [edi], '-'
done:
  mov eax, edi
  pop edi
  pop esi
  pop ebx
  ret
Long2Str ENDP
END DllMain
