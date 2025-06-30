PROJECT_NAME = doios

CROSS = tools/aarch64-none-elf/bin/aarch64-none-elf-
CC = $(CROSS)gcc
AS = $(CROSS)as
LD = $(CROSS)ld
OBJCOPY = $(CROSS)objcopy

all: $(PROJECT_NAME).bin

init/init.o: init/init.c
	$(CC) -c $< -o $@

boot/startup.o: boot/startup.s
	$(AS) -c $< -o $@

$(PROJECT_NAME).elf: init/init.o boot/startup.o
	$(LD) -Tlink.ld $^ -o $@

$(PROJECT_NAME).bin: $(PROJECT_NAME).elf
	$(OBJCOPY) -O binary $< $@

clean:
	rm -rf init/init.o boot/startup.o $(PROJECT_NAME).elf $(PROJECT_NAME).bin
