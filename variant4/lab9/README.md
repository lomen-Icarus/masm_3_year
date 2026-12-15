# Лабораторная работа 9 (MASM), вариант 4. DLL с функцией Long2Str

`Long2Str(L)` возвращает десятичное символьное представление числа `L` (function Long2Str(L: longint): pchar).
Число переводится делением на 10, отрицательное получает знак `-`. Строка пишется в буфер библиотеки, в EAX возвращается её адрес.

* `long2str.asm` + `long2str.def` — библиотека `long2str.dll` (stdcall)
* `lab9.asm` — демонстрация, обе строки выводятся в консоль через `WriteConsoleA`:
  * неявное связывание (`Long2Str PROTO` + `includelib long2str.lib`): L = -12345 → `-12345`;
  * явное связывание (`LoadLibraryA` + `GetProcAddress`): L = 2026 → `2026`.
* Код возврата: 0.

Сборка из командной строки (x86 Native Tools Command Prompt): `build.bat`.

Сборка в Visual Studio: одно решение, два проекта (оба x86, Build Customizations → masm):
1. Проект `long2str`: Configuration Type = Dynamic Library (.dll), добавить `long2str.asm`,
   Linker → Input → Module Definition File = `long2str.def`.
2. Проект `lab9`: Application (.exe), SubSystem = Console, добавить `lab9.asm`, Linker → General → Additional Library Directories = папка с `long2str.lib`
   (обычно `$(SolutionDir)Debug`). `long2str.dll` должна лежать рядом с `lab9.exe`.
   Project Dependencies: `lab9` зависит от `long2str`.

Листинги `.lst` составлены вручную в формате ML 14.43; после сборки в VS их стоит заменить настоящими.
