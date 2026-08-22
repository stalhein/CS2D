#pragma once

typedef enum {
    LOG_DEBUG,
    LOG_INFO,
    LOG_ERROR
} LogLevel;

void logMessage(
        LogLevel level,
        const char *file,
        int line,
        const char *fmt,
        ...);

#define LOG_DEBUG(...) logMessage(LOG_DEBUG, __FILE__, __LINE__, __VA_ARGS__)
#define LOG_INFO(...) logMessage(LOG_INFO, __FILE__, __LINE__, __VA_ARGS__)
#define LOG_ERROR(...) logMessage(LOG_ERROR, __FILE__, __LINE__, __VA_ARGS__)
