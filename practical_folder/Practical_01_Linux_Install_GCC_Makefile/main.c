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
