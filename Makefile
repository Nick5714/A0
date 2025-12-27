# Compiler used
CC = clang
#The flags the compiler will use
CFLAGS = -std=c99 -Wall -pedantic -fPIC -I./src

# builds all .o, .so, and executables files specified
all: obj/main.o obj/util.o lib/libutil.so bin/a0

# Compiles main.c to an object file
obj/main.o: src/main.c src/util.h
	$(CC) $(CFLAGS) -c src/main.c -o obj/main.o

# Compiles util.c to an object file
obj/util.o: src/util.c src/util.h
	$(CC) $(CFLAGS) -c src/util.c -o obj/util.o

# Builds the shared library from util.o
lib/libutil.so: obj/util.o
	$(CC) -shared -fPIC obj/util.o -o lib/libutil.so

# Links main.o to the shared library to make the executable a0
bin/a0: obj/main.o lib/libutil.so
	$(CC) obj/main.o -Llib -lutil -o bin/a0

# Removes all .o files
clean:
	rm -f obj/*.o

#Removes all .o, .so, and executables files
cleaner: clean
	rm -f lib/*.so bin/a0
