#!/bin/bash

echo ""
echo "===== Password Improvement Suggestions ====="

# Check password length
if [ "${#password}" -lt 8 ]
then
echo "- Please enter at least 8 characters."
fi

# Check uppercase letters
if ! echo "$password" | grep -q "[A-Z]"
then
echo "- Enter at least 1 uppercase letters."
fi

# Check lowercase letters
if ! echo "$password" | grep -q "[a-z]"
then
echo "- Enter at least 1 lowercase letters."
fi

# Check numbers
if ! echo "$password" | grep -q "[0-9]"
then
echo "- Enter at least 1 numbers."
fi

# Check special characters
if ! echo "$password" | grep -q "[[:punct:]]"
then
echo "- Enter at least 1 special characters."
fi

# Common and predictable password feedback
if [ "$common" -eq 1 ]
then
echo "- Avoid commonly used and predictable passwords."
fi

# Sequential number feedback
if [ "$numbers" -eq 1 ]
then
echo "- Avoid sequential numbers such as 123."
fi

# Sequential letter feedback
if [ "$letters" -eq 1 ]
then
echo "- Avoid sequential letters such as abc."
fi

# Repeated character feedback
if [ "$repeated" -eq 1 ]
then
echo "- Avoid repeated characters such as aaa."
fi

if [ "$common" -eq 0 ] &&
   [ "$numbers" -eq 0 ] &&
   [ "$letters" -eq 0 ] &&
   [ "$repeated" -eq 0 ] &&
   [ "${#password}" -ge 8 ] &&
   echo "$password" | grep -q "[A-Z]" &&
   echo "$password" | grep -q "[a-z]" &&
   echo "$password" | grep -q "[0-9]" &&
   echo "$password" | grep -q "[[:punct:]]"
then
echo "Your password meets all security requirements. No improvements are needed."
else
echo "Please enter a long, unique, and unpredictable password."
fi