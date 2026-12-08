#include <stdio.h>
#include "Practical_01_calc.h"

int main(void) {
    int a, b, c;

    printf("Welcome to main\n");
    a = add(3, 4);
    printf("Sum is %d\n", a);
    b = sub(3, 2);
    printf("Subtraction is %d\n", b);
    c = mul(3, 2);
    printf("Multiplication is %d\n", c);
    return 0;
}
