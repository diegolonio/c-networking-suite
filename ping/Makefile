CC = gcc
CFLAGS = -Wall -I../include
SRC_DIR = ../src
TARGET = ping_tool
BIN_DIR ?= .

OBJ = main.o ping.o redes.o

all: $(TARGET)

$(TARGET): $(OBJ)
	@$(CC) $(OBJ) -o $(BIN_DIR)/$(TARGET)

main.o: main.c ../include/ping.h ../include/redes.h
	@$(CC) $(CFLAGS) -c main.c -o main.o

ping.o: $(SRC_DIR)/ping.c ../include/ping.h ../include/redes.h
	@$(CC) $(CFLAGS) -c $(SRC_DIR)/ping.c -o ping.o

redes.o: $(SRC_DIR)/redes.c ../include/redes.h
	@$(CC) $(CFLAGS) -c $(SRC_DIR)/redes.c -o redes.o

clean:
	@rm -f *.o
