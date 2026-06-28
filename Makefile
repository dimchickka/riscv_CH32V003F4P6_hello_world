# Компилятор и утилиты
CC = riscv-none-elf-gcc  #Наш компилятор
OBJCOPY = riscv-none-elf-objcopy  #утилита для конвертации .elf → .hex

# Флаги компилятора
CFLAGS = -march=rv32ec -mabi=ilp32e -nostdlib -T link.ld
#-march=rv32ec — целевая архитектура:
#rv32 — 32-битный RISC-V
#e — embedded (только 16 регистров вместо 32)
#c — compressed instructions (16-битные инструкции)
#--------------
#-mabi=ilp32e — ABI для embedded RISC-V; ABI = Application Binary Interface
#--------------
#-nostdlib — не подключать стандартную библиотеку C (нам не нужна)
#--------------
#-T link.ld — использовать наш линкер скрипт


# Файлы
TARGET = blink
SRC = main.S

# Правила сборки
all:
	$(CC) $(CFLAGS) -o $(TARGET).elf $(SRC)
	$(OBJCOPY) -O ihex $(TARGET).elf $(TARGET).hex

clean:
	rm -f $(TARGET).elf $(TARGET).hex

myCommand:
	rm -f $(TARGET).elf