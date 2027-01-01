#ifndef SITE_H
#define SITE_H

long sys_mkdir(const char *path, long mode);
long sys_write_file(const char *path, const char *buf, long len);
void sys_exit(long code);

#endif
