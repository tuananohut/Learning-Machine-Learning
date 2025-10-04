#!/bin/sh

set -xe

g++ -Wall -Wextra -o double double.c -lm
g++ -Wall -Wextra -o gates gates.c -lm
g++ -Wall -Wextra -o xor xor.c -lm
