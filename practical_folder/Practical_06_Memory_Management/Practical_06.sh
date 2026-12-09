#!/bin/bash
mkdir -p ~/practical6 && cd ~/practical6

echo "===== free ====="
free -h
free -m
free -t

echo "===== vmstat (3 updates, 1 second apart) ====="
vmstat 1 3

echo "===== Program 1: sbrk_demo.c ====="
cat > sbrk_demo.c <<'EOF'
#include <stdio.h>
#include <unistd.h>

int main() {
    void *initial_brk = sbrk(0);
    printf("Initial program break: %p\n", initial_brk);
    sbrk(4096);
    void *new_brk = sbrk(0);
    printf("After sbrk(4096):      %p\n", new_brk);
    return 0;
}
EOF
gcc -Wall sbrk_demo.c -o sbrk_demo
./sbrk_demo

echo "===== Program 2: malloc_demo.c ====="
cat > malloc_demo.c <<'EOF'
#include <stdio.h>
#include <stdlib.h>

int main() {
    int *a = (int *)malloc(5 * sizeof(int));
    if (a == NULL) { perror("malloc failed"); return 1; }
    for (int i = 0; i < 5; i++) {
        a[i] = (i + 1) * 10;
        printf("a[%d] = %d (Address: %p)\n", i, a[i], (void *)&a[i]);
    }
    free(a);
    printf("Memory freed successfully.\n");
    return 0;
}
EOF
gcc -Wall malloc_demo.c -o malloc_demo
./malloc_demo

echo "===== Program 3: paging_demo.c ====="
cat > paging_demo.c <<'EOF'
#include <stdio.h>
#include <unistd.h>

int main() {
    long page_size = sysconf(_SC_PAGESIZE);
    long logical_addr = 5000;
    long page_num = logical_addr / page_size;
    long offset = logical_addr % page_size;
    printf("System Page Size: %ld bytes\n", page_size);
    printf("Logical Address: %ld -> Page Number: %ld, Offset: %ld\n", logical_addr, page_num, offset);
    return 0;
}
EOF
gcc -Wall paging_demo.c -o paging_demo
./paging_demo
