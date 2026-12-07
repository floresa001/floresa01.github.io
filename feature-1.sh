#!/bin/bash
# Feature 1: Password Requirements Validation by Angel Flores

validate_password() {
    local password="$1"
    local score=0

    if [[ ${#password} -ge 8 ]]; then
        echo "Pass - At least 8 characters"
        ((score += 1))
    else
        echo "Fail - At least 8 characters"
    fi

    if [[ $password == *[[:upper:]]* ]]; then
        echo "Pass - Uppercase letter"
        ((score += 1))
    else
        echo "Fail - Uppercase letter"
    fi

    if [[ $password == *[[:lower:]]* ]]; then
        echo "Pass - Lowercase letter"
        ((score += 1))
    else
        echo "Fail - Lowercase letter"
    fi

    if [[ $password == *[[:digit:]]* ]]; then
        echo "Pass - Number"
        ((score += 1))
    else
        echo "Fail - Number"
    fi

    if [[ $password == *[[:punct:]]* ]]; then
        echo "Pass - Special character"
        ((score += 1))
    else
        echo "Fail - Special character"
    fi

    password_score=$score
}