#!/usr/bin/env bash

# Set range
read -p "Enter the start of the range (a): " a
read -p "Enter the end of the range (b): " b

# Input is real
if [ "$a" -gt "$b" ]; then
    echo "Invalid range: 'a' must be less than or equal to 'b'."
    exit 1
fi

echo "Hexagonal numbers in range [$a, $b]:"

odd_count=0
even_count=0
odd_sum=0
even_sum=0

# Numberssss
n=1
while true; do
    hex=$(( n * (2 * n - 1) ))

    if [ "$hex" -gt "$b" ]; then
        break
    fi

    if [ "$hex" -ge "$a" ]; then
        if [ $((hex % 2)) -eq 0 ]; then
            echo "$hex (Even)"
            even_count=$((even_count + 1))
            even_sum=$((even_sum + hex))
        else
            echo "$hex (Odd)"
            odd_count=$((odd_count + 1))
            odd_sum=$((odd_sum + hex))
        fi
    fi

    n=$(( n + 1 ))
done

#Print totals
echo "."
echo "Total odd hexagonal numbers: $odd_count"
echo "Total even hexagonal numbers: $even_count"
echo "Sum of odd hexagonal numbers:  $odd_sum"
echo "Sum of even hexagonal numbers: $even_sum"
