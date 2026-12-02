#!/bin/bash
# =====================================================================
# COMP1236 Group Project - Fall 2026
# File:    Group_No_Application.sh
# Team:    Maksym Vorobiov, ZhaoMiao Li, Roma Stirmanov
# Run in Git Bash:  bash Group_No_Application.sh
# =====================================================================


# =====================================================================
# PASSWORD
# Owner: Maksym Vorobiov
# =====================================================================



# =====================================================================
# MAIN MENU + LOOP
# Owner: <name>
# =====================================================================



# =====================================================================
# TASK 1 - HEXAGONAL NUMBERS
# Owner: Maksym Vorobiov
# =====================================================================



# =====================================================================
# TASK 2 - SQUARE NUMBERS
# Owner: ZhaoMiao Li
# =====================================================================

# AI-assisted implementation; review and declare use according to course rules.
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



# =====================================================================
# CONTINUE / EXIT
# Owner: Roma Stirmanov
# =====================================================================

