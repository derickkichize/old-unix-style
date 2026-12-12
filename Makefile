CC = cc

CFLAGS   = -std=c89 -O2 -Wall -Wextra -Werror
INCLUDES = -Iincludes

SRC = src
OBJ = obj
BUILD = build

TARGET = $(BUILD)/ctype

all: $(TARGET)

$(OBJ):
	mkdir -p $(OBJ)

$(BUILD):
	mkdir -p $(BUILD)

$(OBJ)/ctype.o: $(SRC)/ctype.c includes/ctype.h | $(OBJ)
	$(CC) $(CPPFLAGS) $(CFLAGS) -c $< -o $@

$(OBJ)/main.o: $(SRC)/main.c includes/ctype.h | $(OBJ)
	$(CC) $(CPPFLAGS) $(CFLAGS) -c $< -o $@

$(TARGET): $(OBJ)/ctype.o $(OBJ)/main.o | $(BUILD)
	$(CC) $(CFLAGS) $^ -o $@

clean:
	rm -rf $(OBJ) $(BUILD)

.PHONY: all clean
