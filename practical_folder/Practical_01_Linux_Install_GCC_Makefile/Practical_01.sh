#!/bin/bash
# Part A (Ubuntu in Oracle VirtualBox) is done through the VirtualBox GUI:
#   New -> VM name Ubuntu-Lab -> Linux / Ubuntu (64-bit) -> 2048 MB RAM
#   -> VDI, dynamically allocated, ~20 GB -> attach Ubuntu ISO -> Start.
# The commands below cover Part B (GCC) and Part C (makefile).

echo "===== Part B: Install and verify GCC ====="
sudo apt update
sudo apt install -y build-essential
gcc --version

echo "===== Time stamping ====="
mkdir -p ~/g9 && cd ~/g9
echo "hello g9" > g9.txt
stat g9.txt
touch -a -t 200001181025.16 g9.txt      # change access time
touch -m -t 200001181025.16 g9.txt      # change modify time
stat g9.txt

echo "===== Compile and run hello.c ====="
mkdir -p ~/practical1 && cd ~/practical1
cat > hello.c <<'EOF'
#include <stdio.h>
int main() {
    printf("Hello\n");
    return 0;
}
EOF
cat hello.c
gcc hello.c
./a.out

echo "===== Part C: Multi-file program with makefile ====="
cat > calc.h <<'EOF'
int add(int, int);
int sub(int, int);
int mul(int, int);
EOF

cat > add.c <<'EOF'
#include "calc.h"
int add(int a, int b) {
    return a + b;
}
EOF

cat > sub.c <<'EOF'
#include "calc.h"
int sub(int a, int b) {
    return a - b;
}
EOF

cat > mul.c <<'EOF'
#include "calc.h"
int mul(int a, int b) {
    return a * b;
}
EOF

cat > main.c <<'EOF'
#include <stdio.h>
#include "calc.h"
int main() {
    int a, b, c;
    printf("Welcome to main\n");
    a = add(3, 4);
    printf("Sum is %d\n", a);
    b = sub(3, 2);
    printf("Sub is %d\n", b);
    c = mul(3, 2);
    printf("Mul is %d\n", c);
    return 0;
}
EOF

cat > makefile <<'EOF'
test.exe: main.o add.o sub.o mul.o
	gcc -o test.exe main.o add.o sub.o mul.o
main.o: main.c calc.h
	gcc -c main.c
add.o: add.c calc.h
	gcc -c add.c
sub.o: sub.c calc.h
	gcc -c sub.c
mul.o: mul.c calc.h
	gcc -c mul.c
clean:
	rm -f *.o *.exe
EOF

make
./test.exe
