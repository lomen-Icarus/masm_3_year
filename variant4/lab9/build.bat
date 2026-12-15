@echo off
rem Build from "x86 Native Tools Command Prompt for VS"
ml /c /coff /Fl long2str.asm
link /DLL /DEF:long2str.def /SUBSYSTEM:WINDOWS long2str.obj
ml /c /coff /Fl lab9.asm
link /SUBSYSTEM:CONSOLE lab9.obj kernel32.lib long2str.lib
lab9.exe
echo Exit code: %ERRORLEVEL%
