PROJECT_DIR := $(dir $(realpath $(firstword $(MAKEFILE_LIST))))
all:
	tcc '$(PROJECT_DIR)src/main.s' '$(PROJECT_DIR)src/main.c' -std=c11 -Os -s -ffunction-sections -fdata-sections -fno-ident -flto -nostdlib -nostdinc -fno-stack-protector -ffreestanding -fno-builtin -fno-builtin-memset -Wall -Wextra -Wl,-z,norelro -o '$(PROJECT_DIR)build'
