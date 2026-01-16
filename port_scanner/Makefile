CC = gcc
CFLAGS = -Wall -I../include
SRC_DIR = ../src
TARGET = port_scanner
BIN_DIR ?= .

OBJ = main.o puertos.o redes.o

all: $(TARGET)

$(TARGET): $(OBJ)
	@$(CC) $(OBJ) -o $(BIN_DIR)/$(TARGET)

main.o: main.c ../include/puertos.h ../include/redes.h
	@$(CC) $(CFLAGS) -c main.c -o main.o

puertos.o: $(SRC_DIR)/puertos.c ../include/puertos.h ../include/redes.h
	@$(CC) $(CFLAGS) -c $(SRC_DIR)/puertos.c -o puertos.o

redes.o: $(SRC_DIR)/redes.c ../include/redes.h
	@$(CC) $(CFLAGS) -c $(SRC_DIR)/redes.c -o redes.o

clean:
	@rm -f *.o
