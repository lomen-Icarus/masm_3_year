# Лабораторная работа 6 (MASM)

Вариант 8. Строковые команды и макросы: поменять местами буквы двух слов одинаковой длины, стоящие на чётных позициях. Обмен оформлен макрокомандой `SWAP_EVEN` (cld, lodsb, stosb, loop).

Слова: `slon` и `sneg` → после обмена `snog` и `slen`. Код возврата — число обменов, **2**.

## Файлы

- `lab6.asm` — исходный код
- `lab6.lst` — листинг
- `Отчет_лаб6.docx` — отчёт

## Как собрать в Visual Studio (x86)

1. Создать пустой проект C++ (**Empty Project**).
2. ПКМ по проекту → **Build Dependencies → Build Customizations…** → отметить **masm**.
3. Добавить `.asm`-файлы в проект (Source Files → Add → Existing Item). В свойствах файла *Item Type* должно быть **Microsoft Macro Assembler**.
4. Платформа — **x86** (Win32), не x64.
5. Properties → Linker → System → SubSystem: **Console**.
6. Для листинга: Properties → Microsoft Macro Assembler → Listing File → *Generate Listing* = **Yes**.
7. Собрать и запустить (F5). Результат — код возврата процесса, он виден в окне Output: `exited with code N`.
