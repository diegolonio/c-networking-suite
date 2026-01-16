CC = gcc
CFLAGS = -Wall -I../include
LIBS = -lsqlite3
SRC_DIR = ../src
TARGET = arp_scanner
BIN_DIR ?= .

OBJ = main.o scanner_arp.o redes.o

all: $(TARGET)

$(TARGET): $(OBJ)
	@$(CC) $(OBJ) $(LIBS) -o $(BIN_DIR)/$(TARGET)

main.o: main.c ../include/scanner_arp.h ../include/redes.h
	@$(CC) $(CFLAGS) -c main.c -o main.o

scanner_arp.o: $(SRC_DIR)/scanner_arp.c ../include/scanner_arp.h ../include/redes.h
	@$(CC) $(CFLAGS) -c $(SRC_DIR)/scanner_arp.c -o scanner_arp.o

redes.o: $(SRC_DIR)/redes.c ../include/redes.h
	@$(CC) $(CFLAGS) -c $(SRC_DIR)/redes.c -o redes.o

clean:
	@rm -f *.o
