#!/bin/bash
# Feature 2: Password Strength Scoring by Angel Flores

calculate_strength() {
    case "$1" in
        0|1) echo "Password strength: Very Weak" ;;
        2)   echo "Password strength: Weak" ;;
        3)   echo "Password strength: Medium" ;;
        4)   echo "Password strength: Strong" ;;
        5)   echo "Password strength: Very Strong" ;;
    esac
}