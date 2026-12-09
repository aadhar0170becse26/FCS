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
