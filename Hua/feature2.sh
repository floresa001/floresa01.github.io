#!/bin/bash

# I learned some option from grep command that are useful for my feature
# -F: Treats the search pattern as plain text instead of a regular expression. 
#.    (pervent . * ? and so on.)

# -x: Matches the entire line instead of only part of it.

# -i: Ignores differences between uppercase and lowercase letters.

# -q: Suppresses the search output and returns an exit status.

# -E: Enables extended regular expressions, allowing multiple patterns to be searched using the OR operator (|).

# --: Marks the end of command options to prevent passwords starting with "-" from being treated as options.


# Check common and predictable passwords
if grep -F -x -i -q -- "$password" Hua/commonPasswords.txt || 
echo "$password" | grep -i -q "password"
then
common=1
echo "Common password: FAIL"
else
common=0
echo "Common password: PASS"
fi

# Check sequential numbers
if echo "$password" | grep -E -q "012|123|234|345|456|567|678|789|987|876|765|654|543|432|321|210"
then
numbers=1
echo "Sequential numbers: FAIL"
else
numbers=0
echo "Sequential numbers: PASS"
fi

# Check sequential letters
if echo "$password" | grep -E -i -q "abc|bcd|cde|def|efg|fgh|ghi|hij|ijk|jkl|klm|lmn|mno|nop|opq|pqr|qrs|rst|stu|tuv|uvw|vwx|wxy|xyz|zyx|yxw|xwv|wvu|vut|uts|tsr|srq|rqp|qpo|pon|onm|nml|mlk|lkj|kji|jih|ihg|hgf|gfe|fed|edc|dcb|cba"
then
letters=1
echo "Sequential letters: FAIL"
else
letters=0
echo "Sequential letters: PASS"
fi

# Check repeated characters
# '\(.\)\1\1' detects three consecutive identical characters, such as aaa, 111, or !!!.
if echo "$password" | grep -q '\(.\)\1\1'
then
repeated=1
echo "Repeated characters: FAIL"
else
repeated=0
echo "Repeated characters: PASS"
fi