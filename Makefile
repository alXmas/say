CC := cc
CFLAGS := -std=c17 -Wall -Wextra -Wpedantic -Wconversion -Wshadow -g -O1 -fsanitize=address,undefined
LDFLAGS := -fsanitize=address,undefined
TARGET := say
SRCS := src/say.c

.PHONY: all test

all: $(TARGET)

$(TARGET): $(SRCS) Makefile
	$(CC) $(CFLAGS) $(SRCS) -o $(TARGET) $(LDFLAGS)

test:
	$(MAKE) -B $(TARGET)
	bash test/test_say.sh "$(abspath $(TARGET))"
