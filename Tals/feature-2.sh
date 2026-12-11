#!/bin/bash
#Feature-2: Random Password Generator by Talha

generate_password() {
    while true
    do
        password=$(LC_ALL=C tr -dc 'A-Za-z0-9!@#$%^&*()_+=-' < /dev/urandom | head -c 12)

        if [[ "$password" =~ [A-Z] ]] &&
           [[ "$password" =~ [a-z] ]] &&
           [[ "$password" =~ [0-9] ]] &&
           [[ "$password" =~ [\!\@\#\$\%\^\&\*\(\)_\+\-\=] ]]
        then
            break
        fi
    done

    echo "Generated Password: $password"
}

generate_password
