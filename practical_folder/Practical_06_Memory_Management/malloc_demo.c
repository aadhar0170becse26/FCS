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
