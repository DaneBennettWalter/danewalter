CC = gcc
NASM = nasm
CFLAGS = -O2 -Wall -Wextra -std=c11
DIST = dist

.PHONY: all clean serve

all: sitegen
	rm -rf $(DIST)
	./sitegen
	mkdir -p $(DIST)/fonts $(DIST)/assets
	cp -a fonts/. $(DIST)/fonts/
	cp -a assets/og.png $(DIST)/assets/og.png
	cp CNAME $(DIST)/CNAME

sitegen: src/site.c src/site_data.c src/sys.asm src/site.h
	$(NASM) -f elf64 src/sys.asm -o sys.o
	$(CC) $(CFLAGS) -c src/site.c -o site.o
	$(CC) $(CFLAGS) -c src/site_data.c -o site_data.o
	$(CC) -o sitegen site.o site_data.o sys.o

serve: all
	python3 -m http.server 4173 --directory $(DIST)

clean:
	rm -rf sitegen sys.o site.o site_data.o $(DIST)
