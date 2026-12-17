# Feature2: Character Variety Detection by Jayden Montague
check_variety() {
    local password="$1"

    # Start by assuming the password has none of the types
    HAS_LOWER=0
    HAS_UPPER=0
    HAS_DIGIT=0
    HAS_SPECIAL=0

    # =~ means "contains a match for this pattern"
    if [[ "$password" =~ [[:lower:]] ]]; then
        HAS_LOWER=1
    fi
    if [[ "$password" =~ [[:upper:]] ]]; then
        HAS_UPPER=1
    fi
    if [[ "$password" =~ [[:digit:]] ]]; then
        HAS_DIGIT=1
    fi
    # [^[:alnum:]] means "anything that is NOT a letter or number"
    if [[ "$password" =~ [^[:alnum:]] ]]; then
        HAS_SPECIAL=1
    fi

    VARIETY_COUNT=$((HAS_LOWER + HAS_UPPER + HAS_DIGIT + HAS_SPECIAL))
}
