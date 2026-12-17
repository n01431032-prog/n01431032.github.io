#!/bin/bash
# Password Checker - main script
# Usage:  ./password_checker.sh            (asks you to type passwords)
#         ./password_checker.sh MyPass1!   (checks the password you give)

# Find the folder this script is in, so the feature files can be found
FOLDER="$(dirname "$0")"

# Load the 6 feature files (this makes their functions available)
source "$FOLDER/Feature1.sh"
source "$FOLDER/Feature2.sh"
source "$FOLDER/Feature3.sh"
source "$FOLDER/Feature4.sh"
source "$FOLDER/Feature5.sh"
source "$FOLDER/Feature6.sh"

# Shows a yes/no for a character type
show_yes_no() {
    if [ $1 -eq 1 ]; then
        echo "Yes"
    else
        echo "No"
    fi
}

# Runs both features on one password and prints the results
check_password() {
    local password="$1"

    check_length "$password"      # from Feature1.sh
    check_variety "$password"     # from Feature2.sh

    local total=$((LENGTH_SCORE + VARIETY_COUNT))

    # Turn the total score (0 to 7) into a rating
    if [ $total -le 2 ]; then
        RATING="Very Weak"
    elif [ $total -le 4 ]; then
        RATING="Weak"
    elif [ $total -eq 5 ]; then
        RATING="Good"
    elif [ $total -eq 6 ]; then
        RATING="Strong"
    else
        RATING="Very Strong"
    fi

    echo ""
    echo "--- Length ---"
    echo "Characters: $LENGTH_VALUE"
    echo "Result: $LENGTH_MESSAGE"
    echo "--- Character Types ---"
    echo "Lowercase: $(show_yes_no $HAS_LOWER)"
    echo "Uppercase: $(show_yes_no $HAS_UPPER)"
    echo "Numbers:   $(show_yes_no $HAS_DIGIT)"
    echo "Special:   $(show_yes_no $HAS_SPECIAL)"
    echo "--- Overall ---"
    echo "Score: $total out of 7"
    echo "Rating: $RATING"
}

# ----- Main program starts here -----

if [ $# -gt 0 ]; then
    # The user typed a password after the script name ($1)
    check_password "$1"
else
    # No argument, so ask the user in a loop
    echo "=== Password Checker ==="
    echo "Type 'quit' to stop."

    while true; do
        echo ""
        read -p "Enter a password: " user_password

        if [ "$user_password" = "quit" ]; then
            echo "Goodbye!"
            break
        fi

        check_password "$user_password"
    done
fi
