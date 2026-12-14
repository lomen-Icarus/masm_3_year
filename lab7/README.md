# Лабораторная работа 7 (MASM)

Вариант 8. Вычисления с вещественными числами на FPU в подпрограмме `calc_j`:

- j = sin(5·f(x) + 3m·|f(x)|), при −1 < m < x
- j = cos(3·f(x) + 5m·|f(x)|), при x > m
- j = (f(x) + m)², при x = m

f(x) = x², x = 2.0, m = 0.5. Вещественные переменные объявлены через `REAL8` (8-байтовый double).

Результат j записывается в переменную `res`: j = sin(26) ≈ **0.7626**. Программа завершается с кодом 0, а значение `res` смотрится в отладчике Visual Studio: точка останова на `INVOKE ExitProcess, 0`, затем окно Watch (`res`) или Memory (`&res`).

## Файлы

- `lab7.asm` — исходный код
- `lab7.lst` — листинг
- `Отчет_лаб7.docx` — отчёт

## Как собрать в Visual Studio (x86)

1. Создать пустой проект C++ (**Empty Project**).
2. ПКМ по проекту → **Build Dependencies → Build Customizations…** → отметить **masm**.
3. Добавить `.asm`-файлы в проект (Source Files → Add → Existing Item). В свойствах файла *Item Type* должно быть **Microsoft Macro Assembler**.
4. Платформа — **x86** (Win32), не x64.
5. Properties → Linker → System → SubSystem: **Console**.
6. Для листинга: Properties → Microsoft Macro Assembler → Listing File → *Generate Listing* = **Yes**.
7. Собрать и запустить под отладчиком (F5) с точкой останова перед выходом, результат смотреть в Watch.
