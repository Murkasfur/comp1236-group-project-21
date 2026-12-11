#!/bin/bash
# =====================================================================
# COMP1236 Group Project - Fall 2026
# File:    Group_21_Application.sh
# Team:    Maksym Vorobiov, ZhaoMiao Li, Roma Stirmanov
#          All team members worked on this project.
# Run in Git Bash:  bash Group_21_Application.sh
# =====================================================================


# =====================================================================
# PASSWORD
# Owner: Maksym Vorobiov
# =====================================================================

# Give the user three attempts to enter the correct password.
check_password() {
    local correct_pass="k99"
    local max_attempts=3
    local attempts=0
    local user_pass

    while [ "$attempts" -lt "$max_attempts" ]; do
        if ! read -r -p "Enter password: " user_pass; then
            echo
            echo "Input ended. Exiting program."
            exit 1
        fi

        if [ "$user_pass" = "$correct_pass" ]; then
            echo "Access granted!"
            return 0
        fi

        attempts=$((attempts + 1))
        if [ "$attempts" -eq 2 ]; then
            echo "Incorrect password. WARNING: You only have 1 attempt left!"
        elif [ "$attempts" -lt "$max_attempts" ]; then
            echo "Incorrect password. Please try again."
        fi
    done

    echo "Maximum password attempts exceeded. Exiting program."
    exit 1
}


# =====================================================================
# MAIN MENU + LOOP
# Owner: All team members
# =====================================================================

show_options() {
    echo "H / h : Task 1 - Hexagonal Numbers"
    echo "S / s : Task 2 - Square Numbers"
    echo "Q / q : Task 3 - Quadratic Sequences"
}

# Show the menu, run the selected task, and repeat until the user exits.
main_menu() {
    local choice

    while true; do
        echo
        echo "---APPLICATION MENU---"
        show_options

        while true; do
            if ! read -r -p "Please select an option (H, S, or Q): " choice; then
                echo
                echo "Input ended. Exiting program."
                exit 1
            fi

            case "$choice" in
                H|h)
                    echo "You selected: Task 1 - Hexagonal Numbers"
                    task1_hexagonal_numbers
                    break
                    ;;
                S|s)
                    echo "You selected: Task 2 - Square Numbers"
                    task2_square_numbers
                    break
                    ;;
                Q|q)
                    echo "You selected: Task 3 - Quadratic Sequences"
                    task3_quadratic_sequence
                    break
                    ;;
                *)
                    echo "Invalid choice '$choice'. Please enter H, S, or Q."
                    show_options
                    ;;
            esac
        done

        echo
        ask_continue
    done
}


# =====================================================================
# INPUT CHECK (used by Task 1 and Task 3)
# =====================================================================

# Ask until the user enters a whole number from $2 to $3.
# The answer is stored in the variable "number".
read_number() {
    while true; do
        if ! read -r -p "$1 ($2-$3): " number; then
            echo
            echo "Input ended. Exiting program."
            exit 1
        fi

        # Reject empty input, non-digits, leading zeroes and very long numbers
        case "$number" in
            ''|*[!0-9]*|0[0-9]*|????????*)
                ;;
            *)
                if [ "$number" -ge "$2" ] && [ "$number" -le "$3" ]; then
                    break
                fi
                ;;
        esac
        echo "Invalid input. Please enter a whole number from $2 to $3."
    done
}


# =====================================================================
# TASK 1 - HEXAGONAL NUMBERS
# Owner: Maksym Vorobiov
# =====================================================================

task1_hexagonal_numbers() {
    local a b n hex odd_count even_count odd_sum even_sum

    # Set range
    while true; do
        read_number "Enter the start of the range (a)" 0 1000000
        a=$number
        read_number "Enter the end of the range (b)" 0 1000000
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

    # Generate hexagonal numbers n(2n - 1) up to b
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

    # Print totals
    echo
    echo "Total odd hexagonal numbers: $odd_count"
    echo "Total even hexagonal numbers: $even_count"
    echo "Sum of odd hexagonal numbers:  $odd_sum"
    echo "Sum of even hexagonal numbers: $even_sum"
}


# =====================================================================
# TASK 2 - SQUARE NUMBERS
# Owner: ZhaoMiao Li
# =====================================================================

# Returns 0 on completion or 1 if input ends. All task variables are local.
task2_square_numbers() {
    local position quantity x maximum input_ok count square n sum_count sum
    printf '=== Task 2 - Square Numbers ===\n'

    # Validate before using the input in arithmetic. Reject leading zeroes.
    input_ok=no
    while true; do
        if ! read -r -p 'Enter starting position (1-1000000): ' position; then
            printf '\nInput ended. Task 2 stopped.\n'
            break
        fi
        case "$position" in
            ''|*[!0-9]*|0[0-9]*) printf 'Enter a whole decimal number without leading zeroes.\n'; continue ;;
        esac
        if [ "${#position}" -gt 7 ]; then
            printf 'Input is outside the supported range.\n'
            continue
        fi
        if [ "$position" -lt 1 ] || [ "$position" -gt 1000000 ]; then
            printf 'Input is outside the supported range.\n'
            continue
        fi
        input_ok=yes
        break
    done
    # Return to the caller on EOF instead of exiting the group application.
    if [ "$input_ok" != yes ]; then
        return 1
    fi

    # Validate before using the input in arithmetic. Reject leading zeroes.
    input_ok=no
    while true; do
        if ! read -r -p 'How many odd-position squares should be printed (1-1000): ' quantity; then
            printf '\nInput ended. Task 2 stopped.\n'
            break
        fi
        case "$quantity" in
            ''|*[!0-9]*|0[0-9]*) printf 'Enter a whole decimal number without leading zeroes.\n'; continue ;;
        esac
        if [ "${#quantity}" -gt 4 ]; then
            printf 'Input is outside the supported range.\n'
            continue
        fi
        if [ "$quantity" -lt 1 ] || [ "$quantity" -gt 1000 ]; then
            printf 'Input is outside the supported range.\n'
            continue
        fi
        input_ok=yes
        break
    done
    # Return to the caller on EOF instead of exiting the group application.
    if [ "$input_ok" != yes ]; then
        return 1
    fi

    # Validate before using the input in arithmetic. Reject leading zeroes.
    input_ok=no
    while true; do
        if ! read -r -p 'Enter positive integer x for the factor check (1-1000000): ' x; then
            printf '\nInput ended. Task 2 stopped.\n'
            break
        fi
        case "$x" in
            ''|*[!0-9]*|0[0-9]*) printf 'Enter a whole decimal number without leading zeroes.\n'; continue ;;
        esac
        if [ "${#x}" -gt 7 ]; then
            printf 'Input is outside the supported range.\n'
            continue
        fi
        if [ "$x" -lt 1 ] || [ "$x" -gt 1000000 ]; then
            printf 'Input is outside the supported range.\n'
            continue
        fi
        input_ok=yes
        break
    done
    # Return to the caller on EOF instead of exiting the group application.
    if [ "$input_ok" != yes ]; then
        return 1
    fi

    # An even starting position advances to the next odd position.
    if [ $((position % 2)) -eq 0 ]; then
        position=$((position + 1))
        printf 'Starting at the next odd position: %s\n' "$position"
    fi

    count=0
    while [ "$count" -lt "$quantity" ]; do
        square=$((position * position))
        printf 'Position %s: %s' "$position" "$square"
        if [ $((x % square)) -eq 0 ]; then
            printf ' - is a factor of %s\n' "$x"
        else
            printf ' - is not a factor of %s\n' "$x"
        fi
        position=$((position + 2))
        count=$((count + 1))
    done

    printf '\nSums of two consecutive squares\n'
    input_ok=no
    while true; do
        if ! read -r -p 'Enter maximum sum (0-1000000): ' maximum; then
            printf '\nInput ended. Task 2 stopped.\n'
            break
        fi
        case "$maximum" in
            ''|*[!0-9]*|0[0-9]*) printf 'Enter a whole decimal number without leading zeroes.\n'; continue ;;
        esac
        if [ "${#maximum}" -gt 7 ]; then
            printf 'Input is outside the supported range.\n'
            continue
        fi
        if [ "$maximum" -gt 1000000 ]; then
            printf 'Input is outside the supported range.\n'
            continue
        fi
        input_ok=yes
        break
    done
    if [ "$input_ok" != yes ]; then
        return 1
    fi

    n=1
    sum_count=0
    sum=$((n * n + (n + 1) * (n + 1)))
    while [ "$sum" -le "$maximum" ]; do
        printf '%s^2 + %s^2 = %s\n' "$n" "$((n + 1))" "$sum"
        sum_count=$((sum_count + 1))
        n=$((n + 1))
        sum=$((n * n + (n + 1) * (n + 1)))
    done
    printf 'Total consecutive-square sums found: %s\n' "$sum_count"
    return 0
}


# =====================================================================
# TASK 3 - QUADRATIC SEQUENCE
# Owner: Roma Stirmanov
# =====================================================================

# Term = a*n^2 + b*n + c
# The 1000 limit keeps the product small enough for Bash arithmetic.
task3_quadratic_sequence() {
    local a b c n1 n2 x n term first sum prime prime_count divisor product

    # Coefficients
    read_number "Enter a" 0 1000
    a=$number
    read_number "Enter b" 0 1000
    b=$number
    read_number "Enter c" 0 1000
    c=$number

    # Range of positions
    while true; do
        read_number "Enter the position of the first term (n1)" 1 1000
        n1=$number
        read_number "Enter the position of the last term (n2)" 1 1000
        n2=$number

        if [ "$n1" -le "$n2" ]; then
            break
        fi
        echo "Invalid range: n1 must be less than or equal to n2."
    done

    read_number "Enter x to check if the product is a multiple of it" 1 1000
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
}


# =====================================================================
# CONTINUE / EXIT
# Owner: Roma Stirmanov
# =====================================================================

# Return to the menu on C, or end the application on E.
ask_continue() {
    local next_action

    while true; do
        if ! read -r -p "Would you like to continue with another task or exit? (C - continue / E - exit): " next_action; then
            echo
            echo "Input ended. Exiting program."
            exit 1
        fi

        case "$next_action" in
            C|c)
                return 0
                ;;
            E|e)
                echo "Exiting application."
                exit 0
                ;;
            *)
                echo "Invalid input. Please enter C or E."
                ;;
        esac
    done
}


# =====================================================================
# START
# =====================================================================

check_password
main_menu
