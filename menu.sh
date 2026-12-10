#!/bin/bash

#password
CORRECT_PASS="k99"
attempts=0
max_attempts=3
authenticated=false

while [ $attempts -lt $max_attempts ]; do
    read -p "Enter password: " user_pass

    if [ "$user_pass" == "$CORRECT_PASS" ]; then
        echo "Access granted!"
        authenticated=true
        break
    else
        ((attempts++))
        if [ $attempts -eq 2 ]; then
            echo "Incorrect password. WARNING: You only have 1 attempt left!"
        elif [ $attempts -lt $max_attempts ]; then
            echo "Incorrect password. Please try again."
        fi
    fi
done

if [ "$authenticated" = false ]; then
    echo "Maximum password attempts exceeded. Exiting program."
    exit 1
fi

while true; do
    echo "---APPLICATION MENU---"
    echo "H / h : Task 1 - Hexagonal Numbers"
    echo "S / s : Task 2 - Square Numbers"
    echo "Q / q : Task 3 - Quadratic Sequences"

#choices
    while true; do
        read -p "Please select an option (H, S, or Q): " choice

        case "$choice" in
            H|h)
            #1
                echo "You selected: Task 1 - Hexagonal Numbers"
                bash "./task 1.sh"
                break
                ;;
            S|s)
            #2
                echo "You selected: Task 2 - Square Numbers"
                bash "./task 2.sh"
                break
                ;;
            Q|q)
            #3
                echo "You selected: Task 3 - Quadratic Sequences"
                bash "./task 3.sh"
                break
                ;;
            *)
                echo "Invalid choice '$choice'. Please enter H, S, or Q."
                echo "H / h : Task 1 - Hexagonal Numbers"
                echo "S / s : Task 2 - Square Numbers"
                echo "Q / q : Task 3 - Quadratic Sequences"
                ;;
        esac
    done

    #next
    while true; do
        read -p "Would you like to continue with another task or exit? (C - continue / E - exit): " next_action
        case "$next_action" in
            C|c)
                #break
                break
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
done
