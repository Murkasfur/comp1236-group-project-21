#!/usr/bin/env bash

# Ask until the user enters a whole number from 0 to 1000000.
# The answer is stored in the variable "number".
read_number() {
    while true; do
        if ! read -r -p "$1 (0-1000000): " number; then
            echo
            echo "Input ended. Task 1 stopped."
            exit 1
        fi

        case "$number" in
            ''|*[!0-9]*|0[0-9]*|????????*)
                echo "Invalid input. Please enter a whole number from 0 to 1000000."
                ;;
            *)
                if [ "$number" -le 1000000 ]; then
                    break
                fi
                echo "Invalid input. Please enter a whole number from 0 to 1000000."
                ;;
        esac
    done
}

# Set range
while true; do
    read_number "Enter the start of the range (a)"
    a=$number
    read_number "Enter the end of the range (b)"
    b=$number

    if [ "$a" -le "$b" ]; then
        break
    fi
    echo "Invalid range: 'a' must be less than or equal to 'b'."
done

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
