#Feature 2:Actionable Feedback (By Rashid)

#!/bin/bash
# Actionable Feedback

actionable_feedback() {
    local password="$1"
    local suggestions=0

    echo "Password Feedback:"

    if (( ${#password} < 10 )); then
        echo "- Use at least 10 characters."
        suggestions=$((suggestions + 1))
    fi

    if [[ ! $password =~ [a-z] ]]; then
        echo "- Add a lowercase letter."
        suggestions=$((suggestions + 1))
    fi

    if [[ ! $password =~ [A-Z] ]]; then
        echo "- Add an uppercase letter."
        suggestions=$((suggestions + 1))
    fi

    if [[ ! $password =~ [0-9] ]]; then
        echo "- Add a number."
        suggestions=$((suggestions + 1))
    fi

    if [[ ! $password =~ [[:punct:]] ]]; then
        echo "- Add a special character."
        suggestions=$((suggestions + 1))
    fi

    if (( suggestions == 0 )); then
        echo "Your password meets the requirements!"
    fi
}
