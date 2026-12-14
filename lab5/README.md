# Лабораторная работа 5 (MASM)

Вариант 8. Двумерный массив (матрица 3×4 из DD): подсчитать количество отрицательных элементов. Обращение к элементам через `matrix[ebx][esi]` (EBX — смещение строки, ESI — смещение столбца).

Результат для заданной матрицы — код возврата **5**.

## Файлы

- `lab5.asm` — исходный код
- `lab5.lst` — листинг
- `Отчет_лаб5.docx` — отчёт

## Как собрать в Visual Studio (x86)

1. Создать пустой проект C++ (**Empty Project**).
2. ПКМ по проекту → **Build Dependencies → Build Customizations…** → отметить **masm**.
3. Добавить `.asm`-файлы в проект (Source Files → Add → Existing Item). В свойствах файла *Item Type* должно быть **Microsoft Macro Assembler**.
4. Платформа — **x86** (Win32), не x64.
5. Properties → Linker → System → SubSystem: **Console**.
6. Для листинга: Properties → Microsoft Macro Assembler → Listing File → *Generate Listing* = **Yes**.
7. Собрать и запустить (F5). Результат — код возврата процесса, он виден в окне Output: `exited with code N`.
