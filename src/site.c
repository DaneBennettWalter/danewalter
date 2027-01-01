#include "site.h"

#include <stddef.h>
#include <string.h>

extern const char *const site_paths[];
extern const char *const site_bodies[];
extern const int site_count;

static void ensure_parents(const char *path) {
    char buf[256];
    int i = 0;

    while (path[i] != '\0' && i < 255) {
        buf[i] = path[i];
        if (path[i] == '/' && i > 0) {
            buf[i] = '\0';
            sys_mkdir(buf, 0755);
            buf[i] = '/';
        }
        i++;
    }
}

int main(void) {
    int i;

    sys_mkdir("dist", 0755);

    for (i = 0; i < site_count; i++) {
        char full[256];
        int n = 0;
        const char *prefix = "dist/";
        const char *path = site_paths[i];

        while (prefix[n] != '\0') {
            full[n] = prefix[n];
            n++;
        }
        for (int j = 0; path[j] != '\0' && n < 255; j++, n++) {
            full[n] = path[j];
        }
        full[n] = '\0';

        ensure_parents(full);
        if (sys_write_file(full, site_bodies[i], (long)strlen(site_bodies[i])) < 0) {
            sys_exit(1);
        }
    }

    return 0;
}
