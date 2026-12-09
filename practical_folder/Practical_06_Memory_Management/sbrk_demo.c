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
