.586
.model flat, stdcall
.stack 4096

ExitProcess PROTO, dwExitCode:DWORD

.data
valX     REAL8 2.0
valM     REAL8 0.5
minusOne REAL8 -1.0
three    REAL8 3.0
five     REAL8 5.0
fx       REAL8 ?
res      REAL8 0.0

.code
calc_j PROC
  fld valX
  fmul valX
  fstp fx

  fld valX
  fcomp valM
  fstsw ax
  sahf
  je  branch3
  jb  finish

  fld valM
  fcomp minusOne
  fstsw ax
  sahf
  ja  branch1
  jmp branch2

branch1:
  fld fx
  fabs
  fmul valM
  fmul three
  fld fx
  fmul five
  faddp st(1), st
  fsin
  fstp res
  jmp finish

branch2:
  fld fx
  fabs
  fmul valM
  fmul five
  fld fx
  fmul three
  faddp st(1), st
  fcos
  fstp res
  jmp finish

branch3:
  fld fx
  fadd valM
  fld st(0)
  fmulp st(1), st
  fstp res

finish:
  ret
calc_j ENDP

main:
  call calc_j
  INVOKE ExitProcess, 0
END main
