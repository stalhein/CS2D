#include "log.h"

#include <stdio.h>
#include <stdarg.h>

void logMessage(LogLevel level,
        const char *file,
        int line,
        const char *fmt,
        ...)
{
    static const char *names[] = {
        "DEBUG",
        "INFO ",
        "ERROR"
    };

    fprintf(stderr, "[%s] %s:%d: ", names[level], file, line);

    va_list args;
    va_start(args, fmt);
    vfprintf(stderr, fmt, args);
    va_end(args);

    fprintf(stderr, "\n");
}
