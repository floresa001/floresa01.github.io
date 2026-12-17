#!/bin/bash
# Feature 1: Password Requirements Validation by Angel Flores

validate_password() {
    local password="$1"
    local score=0

    if [[ ${#password} -ge 8 ]]; then
        echo "At least 8 characters: PASS"
        ((score += 1))
    else
        echo "At least 8 characters: FAIL"
    fi

    if [[ $password == *[[:upper:]]* ]]; then
        echo "Uppercase letter: PASS"
        ((score += 1))
    else
        echo "Uppercase letter: FAIL"
    fi

    if [[ $password == *[[:lower:]]* ]]; then
        echo "Lowercase letter: PASS"
        ((score += 1))
    else
        echo "Lowercase letter: FAIL"
    fi

    if [[ $password == *[[:digit:]]* ]]; then
        echo "Number: PASS"
        ((score += 1))
    else
        echo "Number: FAIL"
    fi

    if [[ $password == *[[:punct:]]* ]]; then
        echo "Special character: PASS"
        ((score += 1))
    else
        echo "Special character: FAIL"
    fi

    password_score=$score
}