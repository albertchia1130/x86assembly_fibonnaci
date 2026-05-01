# Compiler and flags
CC = nasm
LD = gcc
LDFLAGS = -m32 
CCFLAGS = -f elf32

# Directories
SRC_DIR = src
OBJ_DIR = obj
BIN_DIR = bin

# Target executable
TARGET = $(BIN_DIR)/assprog

# Find all source files
SRCS = $(wildcard $(SRC_DIR)/*.asm)

# Generate object file names
OBJS = $(patsubst $(SRC_DIR)/%.asm,$(OBJ_DIR)/%.o,$(SRCS))

# Default target
all: $(TARGET)

# Link object files into final executable
$(TARGET): $(OBJS)
	@mkdir -p $(BIN_DIR)
	$(LD) $(OBJS) -o $@ $(LDFLAGS)

# Compile source files into object files
$(OBJ_DIR)/%.o: $(SRC_DIR)/%.asm
	@mkdir -p $(OBJ_DIR)
	$(CC)  $(CCFLAGS) $< -o $@

run:
	./$(TARGET)

# Clean build files
clean:
	rm -rf $(OBJ_DIR) $(BIN_DIR)

# Rebuild everything
re: clean all

.PHONY: all clean re# Compiler and flags

