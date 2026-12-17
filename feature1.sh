# Feature1: Length Evaluation by Jayden Montague

check_length() {
    local password="$1"          # the password we were given
    local length=${#password}    # ${#var} gives the number of characters

    if [ $length -lt 8 ]; then
        LENGTH_SCORE=0
        LENGTH_MESSAGE="Too short (under 8 characters)"
    elif [ $length -lt 12 ]; then
        LENGTH_SCORE=1
        LENGTH_MESSAGE="OK length (8-11 characters)"
    elif [ $length -lt 16 ]; then
        LENGTH_SCORE=2
        LENGTH_MESSAGE="Good length (12-15 characters)"
    else
        LENGTH_SCORE=3
        LENGTH_MESSAGE="Excellent length (16+ characters)"
    fi

    LENGTH_VALUE=$length
}
