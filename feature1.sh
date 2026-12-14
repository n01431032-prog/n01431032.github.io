#Feature1 Visual score indicator by Rashid
#Feature1 is pre-approved by Jayden 

#!/bin/bash
# Visual Strength Indicator

show_strength_indicator() {
    local score=$1
    local i

    if (( score < 0 )); then
        score=0
    elif (( score > 100 )); then
        score=100
    fi

    echo "Password score: $score/100"

    if (( score < 40 )); then
        echo "Strength: Weak"
    elif (( score < 70 )); then
        echo "Strength: Medium"
    elif (( score < 90 )); then
        echo "Strength: Strong"
    else
        echo "Strength: Very Strong"
    fi

    # Each block represents 10 points.
    printf "["
    for ((i=0; i<10; i++)); do
        if (( i < score / 10 )); then
            printf "#"
        else
            printf "-"
        fi
    done
    echo "] $score%"
}
