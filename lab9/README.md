# Лабораторная работа 9 (MASM). DLL с функцией DelBlanks

`DelBlanks(pStr, newLen)` равномерно удаляет пробелы между словами (после каждого слова по одному пробелу за проход,
последний пробел между словами не удаляется), пока длина строки не станет равна `newLen`.
Возвращает 1 (true), если длина достигнута, и 0 (false), если удалять больше нечего или строка изначально не длиннее `newLen`.
В методичке последняя фраза задания звучит как «при **не**успешном завершении результат равен true», это опечатка, сделано по смыслу.

* `delblanks.asm` + `delblanks.def` — библиотека `delblanks.dll`
* `lab9.asm` — демонстрация:
  * неявное связывание (`DelBlanks PROTO` + `includelib delblanks.lib`): `'mama   myla    ramu'`, Len = 15 → `'mama myla  ramu'`, результат 1;
  * явное связывание (`LoadLibraryA` + `GetProcAddress`): `'ya   lyublyu  assembler'`, Len = 19 → `'ya lyublyu assembler'`, результат 0.
* Код возврата: `res1*10 + res2` = **10**.

Сборка из командной строки (x86 Native Tools Command Prompt): `build.bat`.

Сборка в Visual Studio: одно решение, два проекта (оба x86, Build Customizations → masm):
1. Проект `delblanks`: Configuration Type = Dynamic Library (.dll), добавить `delblanks.asm`,
   Linker → Input → Module Definition File = `delblanks.def`.
2. Проект `lab9`: Application (.exe), добавить `lab9.asm`, Linker → General → Additional Library Directories = папка, где лежит `delblanks.lib`
   (обычно `$(SolutionDir)Debug`). `delblanks.dll` должна лежать рядом с `lab9.exe`.
   Project Dependencies: `lab9` зависит от `delblanks`.
