#!/bin/bash
# Task 3 - Quadratic Sequence: Term = a*n^2 + b*n + c

# Ask until the user enters a whole number from $2 to 1000.
# The answer is stored in the variable "number".
# The 1000 limit keeps the product small enough for Bash arithmetic.
read_number() {
    while true; do
        if ! read -r -p "$1 ($2-1000): " number; then
            echo
            echo "Input ended. Task 3 stopped."
            exit 1
        fi

        case "$number" in
            ''|*[!0-9]*|0[0-9]*|?????*)
                echo "Invalid input. Please enter a whole number from $2 to 1000."
                ;;
            *)
                if [ "$number" -ge "$2" ] && [ "$number" -le 1000 ]; then
                    break
                fi
                echo "Invalid input. Please enter a whole number from $2 to 1000."
                ;;
        esac
    done
}

# Coefficients
read_number "Enter a" 0
a=$number
read_number "Enter b" 0
b=$number
read_number "Enter c" 0
c=$number

# Range of positions
while true; do
    read_number "Enter the position of the first term (n1)" 1
    n1=$number
    read_number "Enter the position of the last term (n2)" 1
    n2=$number

    if [ "$n1" -le "$n2" ]; then
        break
    fi
    echo "Invalid range: n1 must be less than or equal to n2."
done

read_number "Enter x to check if the product is a multiple of it" 1
x=$number

echo
echo "Terms of ${a}n^2 + ${b}n + $c for n in [$n1, $n2]:"

sum=0
prime_count=0
n=$n1
while [ "$n" -le "$n2" ]; do
    term=$((a * n * n + b * n + c))

    # Remember the first term for the product
    if [ "$n" -eq "$n1" ]; then
        first=$term
    fi

    # A prime is greater than 1 and has no divisor from 2 up to its square root
    prime=yes
    if [ "$term" -lt 2 ]; then
        prime=no
    fi
    divisor=2
    while [ $((divisor * divisor)) -le "$term" ]; do
        if [ $((term % divisor)) -eq 0 ]; then
            prime=no
            break
        fi
        divisor=$((divisor + 1))
    done

    if [ "$prime" = yes ]; then
        echo "n = $n: $term (Prime)"
        prime_count=$((prime_count + 1))
    else
        echo "n = $n: $term (Not prime)"
    fi

    sum=$((sum + term))
    n=$((n + 1))
done

# After the loop, "term" still holds the last term
product=$((first * term))

echo
echo "Total prime numbers: $prime_count"
echo "Sum of all terms: $sum"
if [ $((product % x)) -eq 0 ]; then
    echo "Product of first and last terms: $first * $term = $product (a multiple of $x)"
else
    echo "Product of first and last terms: $first * $term = $product (not a multiple of $x)"
fi
