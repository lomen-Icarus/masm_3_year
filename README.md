# Лабораторные работы по ассемблеру (MASM), вариант 8

Каждая лаба лежит в своей папке, внутри исходники `.asm`, листинги `.lst`, отчёт `.docx` (где он есть) и свой README.

| Лаба | Тема | Папка |
|---|---|---|
| 1 | Арифметические операции | [lab1](lab1) |
| 2 | Ветвления | [lab2](lab2) |
| 3 | Циклы | [lab3](lab3) |
| 4 | Пока не добавлена | [lab4](lab4) |
| 5 | Двумерный массив (матрица 3×4) | [lab5](lab5) |
| 6 | Строковые команды и макросы | [lab6](lab6) |
| 7 | Вещественные числа на FPU | [lab7](lab7) |
| 8 | Функции (процедуры), без C++ | [lab8](lab8) |
| 9 | Динамические библиотеки (DLL) | [lab9](lab9) |
| 10 | Защищённый режим Intel x86 (TASM, DOSBox) | [lab10](lab10) |

## Как собрать в Visual Studio (x86), лабы 1–9

1. Создать пустой проект C++ (**Empty Project**).
2. ПКМ по проекту → **Build Dependencies → Build Customizations…** → отметить **masm**.
3. Добавить `.asm`-файлы в проект (Source Files → Add → Existing Item). В свойствах файла *Item Type* должно быть **Microsoft Macro Assembler**.
4. Платформа — **x86** (Win32), не x64.
5. Properties → Linker → System → SubSystem: **Console**.
6. Для листинга: Properties → Microsoft Macro Assembler → Listing File → *Generate Listing* = **Yes**.
7. Собрать и запустить (F5). Результат — код возврата процесса, он виден в окне Output: `exited with code N`.

Лаба 9 собирается из двух проектов (DLL и программа), лаба 10 — в DOSBox через TASM; подробности в README этих папок.

## Вариант 4 (лабы 9 и 10)

| Лаба | Задание | Папка |
|---|---|---|
| 9 | DLL с функцией Long2Str (число → десятичная строка) | [variant4/lab9](variant4/lab9) |
| 10 | Обработчик INT 29d со звуковым сигналом в защищённом режиме | [variant4/lab10](variant4/lab10) |
