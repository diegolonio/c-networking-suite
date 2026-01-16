# Directorios de las herramientas
TOOLS = arp_scanner ping port_scanner tracert_route udp

# Regla por defecto: compilar todo
all:
	@for tool in $(TOOLS); do \
		echo "-*Compilando $$tool...*-"; \
		$(MAKE) -C $$tool BIN_DIR=$(CURDIR); \
	done
	@echo "-*Compilación completa*-"

# Limpiar objetos en subcarpetas y binarios en la raíz
clean:
	@for tool in $(TOOLS); do \
		$(MAKE) -C $$tool clean BIN_DIR=$(CURDIR); \
	done
	@rm -f arp_scanner ping_tool port_scanner tracert_tool udp_tool
	@echo "-*Limpieza completada*-"

.PHONY: all clean
