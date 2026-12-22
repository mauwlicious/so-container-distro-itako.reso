#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <fcntl.h>
#include <unistd.h>
#include <limits.h>

#define DEV "/dev/itakoreso"

int main(int argc, char **argv)
{
    const char *pid = argc > 1 ? argv[1] : "1";
    const char *names[] = {"uts", "ipc", "pid", "net", "user", "cgroup", "mnt"};
    char buf[1024], path[PATH_MAX], link[PATH_MAX];
    int fd = open(DEV, O_RDWR);
    ssize_t n;

    if (fd < 0) {
        perror("open " DEV);
        return 1;
    }
    if (write(fd, pid, strlen(pid)) < 0) {
        perror("write");
        close(fd);
        return 1;
    }
    n = read(fd, buf, sizeof(buf) - 1);
    if (n < 0) {
        perror("read");
        close(fd);
        return 1;
    }
    buf[n] = '\0';

    printf("--- keluaran driver ---\n%s", buf);
    printf("--- pembanding dari /proc/%s/ns ---\n", pid);
    for (unsigned i = 0; i < sizeof(names) / sizeof(*names); i++) {
        snprintf(path, sizeof(path), "/proc/%s/ns/%s", pid, names[i]);
        ssize_t k = readlink(path, link, sizeof(link) - 1);
        if (k > 0) {
            link[k] = '\0';
            printf("%-7s %s\n", names[i], link);
        }
    }

    close(fd);
    return 0;
}
