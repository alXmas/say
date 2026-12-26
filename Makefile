CC := cc
CFLAGS := -std=c23 -Wall -Wextra -Wpedantic -Wconversion -Wshadow -g -O1 -fsanitize=address,undefined
LDFLAGS := -fsanitize=address,undefined
TARGET := say
SRCS := src/say.c

.PHONY: all

all: $(TARGET)

$(TARGET): $(SRCS)
	$(CC) $(CFLAGS) $(SRCS) -o $(TARGET) $(LDFLAGS)
