CC = gcc
CFLAGS = -Wall -I../include
SRC_DIR = ../src
TARGET = tracert_tool
BIN_DIR ?= .

OBJ = main.o tracert.o redes.o

all: $(TARGET)

$(TARGET): $(OBJ)
	@$(CC) $(OBJ) -o $(BIN_DIR)/$(TARGET)

main.o: main.c ../include/tracert.h ../include/redes.h
	@$(CC) $(CFLAGS) -c main.c -o main.o

tracert.o: $(SRC_DIR)/tracert.c ../include/tracert.h ../include/redes.h
	@$(CC) $(CFLAGS) -c $(SRC_DIR)/tracert.c -o tracert.o

redes.o: $(SRC_DIR)/redes.c ../include/redes.h
	@$(CC) $(CFLAGS) -c $(SRC_DIR)/redes.c -o redes.o

clean:
	@rm -f *.o
