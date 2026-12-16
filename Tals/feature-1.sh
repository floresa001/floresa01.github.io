#!/bin/bash
#Feature-1: Main Menu and User Input by Talha

# Set terminal text colours using tput (0-7)
CYAN=$(tput setaf 6)
GREEN=$(tput setaf 2)
RED=$(tput setaf 1)
RESET=$(tput sgr0)
BOLD=$(tput bold)

while true
do
    clear
    
    lines=$(tput lines)
    cols=$(tput cols)
    

    row=$(( (lines - 8) / 2 ))
    col=$(( (cols - 30) / 2 ))


    tput cup "$row" "$col"
    echo "${CYAN}${BOLD}============================="
    tput cup "$((row+1))" "$col"
    echo "  PASSWORD STRENGTH CHECKER"
    tput cup "$((row+2))" "$col"
    echo "==============================${RESET}"
    tput cup "$((row+3))" "$col"
    echo "${GREEN}1. Check Password${RESET}"
    tput cup "$((row+4))" "$col"
    echo "2. Generate Password"
    tput cup "$((row+5))" "$col"
    echo "${RED}3. Exit${RESET}"
    tput cup "$((row+6))" "$col"
    echo "${CYAN}==============================${RESET}"
    tput cup "$((row+7))" "$col"
    read -p "Enter your choice: " choice

    case $choice in
        1)
            tput cup "$((row+9))" "$col"
            read -p "Enter a password: " password
            echo
            echo

            validate_password "$password"

            source Hua/feature2.sh
            #Limit the strength rating if any check fails
            if [ "$common" -eq 1 ] || [ "$numbers" -eq 1 ] || [ "$letters" -eq 1 ] || [ "$repeated" -eq 1 ]
            then
                if [ "$password_score" -gt 3 ]
                then
                    password_score=3
                fi
            fi

            calculate_strength "$password_score"

            source Hua/feature1.sh

            unset password
            ;;

        2)
            tput cup "$((row+9))" "$col"
            bash Tals/feature2.sh
            ;;

        3)
            echo "${GREEN}Thank you for using Password Strength Checker!${RESET}"
            break
            ;;

        *)
            echo "${RED}Invalid choice. Please select 1, 2, or 3.${RESET}"
            ;;
    esac

    echo
    tput cuf "$col" # Align the prompt horizontally
    #read -p can't do the tput correctly
    echo "Press Enter to return to the main menu..."
    read

    clear
done