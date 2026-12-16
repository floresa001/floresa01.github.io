#!/bin/bash
#Feature-2: Random Password Generator by Talha

generate_password() {
    while true
    do
        password=$(LC_ALL=C tr -dc 'A-Za-z0-9!@#$%^&*()_+=-' < /dev/urandom | head -c 12)

        if [[ "$password" =~ [A-Z] ]] &&
           [[ "$password" =~ [a-z] ]] &&
           [[ "$password" =~ [0-9] ]] &&
           [[ "$password" =~ [[:punct:]] ]]
        then
            break
        fi
    done

    clear

    cols=$(tput cols)
    lines=$(tput lines)

    row=$(( (lines - 1) / 2 ))
    col=$(( (cols - 30) / 2 ))

    tput cup "$row" "$col"
    echo "Generated Password: $password"
}

generate_password
