#include <stdio.h>
#include <unistd.h>

int main(void) {
    printf("Before exec\n");
    execl("/bin/ls", "ls", "-l", (char *)NULL);
    perror("exec failed");
    return 1;
}
