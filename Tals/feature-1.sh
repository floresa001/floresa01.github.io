#!/bin/bash
#Feature-1: Main Menu and User Input by Talha

while true
do
    echo "=============================="
    echo "     PASSWORD STRENGTH CHECKER"
    echo "=============================="
    echo "1. Check Password"
    echo "2. Generate Password"
    echo "3. Exit"
    echo "=============================="

    read -p "Enter your choice: " choice

    case $choice in
        1)
            read -p "Enter a password: " password
            echo
            echo

            validate_password "$password"
            calculate_strength "$password_score"

            source Hua/feature2.sh
            source Hua/feature1.sh

            unset password
            ;;

        2)
            bash Tals/feature2.sh
            ;;

        3)
            echo "Thank you for using Password Strength Checker!"
            break
            ;;

        *)
            echo "Invalid choice. Please select 1, 2, or 3."
            ;;
    esac

    echo
    read -p "Press Enter to return to the main menu..."
    clear
done