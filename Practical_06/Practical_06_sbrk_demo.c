#include <stdio.h>
#include <unistd.h>

int main(void) {
    void *before;
    void *after;

    before = sbrk(0);
    printf("Program break before: %p\n", before);

    if (sbrk(1024) == (void *)-1) {
        perror("sbrk");
        return 1;
    }

    after = sbrk(0);
    printf("Program break after: %p\n", after);
    return 0;
}
