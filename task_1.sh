#!/usr/bin/env bash

# Step 1: Get range [a, b] from user
read -p "Enter the start of the range (a): " a
read -p "Enter the end of the range (b): " b

# Validate input
if [ "$a" -gt "$b" ]; then
    echo "Invalid range: 'a' must be less than or equal to 'b'."
    exit 1
fi

echo "Hexagonal numbers in range [$a, $b]:"

# Generate and print hexagonal numbers
n=1
while true; do
    hex=$(( n * (2 * n - 1) ))

    if [ "$hex" -gt "$b" ]; then
        break
    fi

    if [ "$hex" -ge "$a" ]; then
        echo "$hex"
    fi

    n=$(( n + 1 ))
done
