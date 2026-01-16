CC = gcc
CFLAGS = -Wall -I../include
SRC_DIR = ../src
TARGET = udp_tool
BIN_DIR ?= .

OBJ = main.o udp.o redes.o

all: $(TARGET)

$(TARGET): $(OBJ)
	@$(CC) $(OBJ) -o $(BIN_DIR)/$(TARGET)

main.o: main.c ../include/udp.h ../include/redes.h
	@$(CC) $(CFLAGS) -c main.c -o main.o

udp.o: $(SRC_DIR)/udp.c ../include/udp.h ../include/redes.h
	@$(CC) $(CFLAGS) -c $(SRC_DIR)/udp.c -o udp.o

redes.o: $(SRC_DIR)/redes.c ../include/redes.h
	@$(CC) $(CFLAGS) -c $(SRC_DIR)/redes.c -o redes.o

clean:
	@rm -f *.o
