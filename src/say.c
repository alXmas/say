#include <stdio.h>
#include <stdlib.h>

int main(int argc, char *argv[])
{
  if (argc == 0) {
    return EXIT_SUCCESS;
  }

  for (int i = 1; i < argc; i++) {
    printf("%s ", argv[i]);
  }
  return EXIT_SUCCESS;
}
