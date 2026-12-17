#!/usr/bin/env bash
# ===============================================================
# Password Checker - Length Evaluation & Character Variety Detection
# Run ./pw_checker.sh -h for usage.
# ===============================================================
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/lib/length_eval.sh"
source "$SCRIPT_DIR/lib/char_variety.sh"

# ---------- colours (only when writing to a terminal) ----------
if [[ -t 1 ]]; then
    RED=$'\e[31m'; GRN=$'\e[32m'; YEL=$'\e[33m'; CYN=$'\e[36m'; BLD=$'\e[1m'; RST=$'\e[0m'
else
    RED=""; GRN=""; YEL=""; CYN=""; BLD=""; RST=""
fi

usage() {
    cat <<USAGE
${BLD}Usage:${RST} $(basename "$0") [OPTION]

  -p <password>   Analyse a single password
  -f <file>       Analyse every line of a file (one password per line)
  -l              With -p/-f: show length evaluation only
  -v              With -p/-f: show character variety only
  -i              Interactive menu (default when no option is given)
  -h              Show this help

Note: passwords typed on the command line are saved in shell history.
      Prefer interactive mode (-i), which hides what you type.
USAGE
}

colour_for() {   # colour_for <level>
    case "$1" in
        Excellent|Good)       printf '%s' "$GRN" ;;
        Acceptable|Fair)      printf '%s' "$YEL" ;;
        *)                    printf '%s' "$RED" ;;
    esac
}

mask() {         # show first char, hide the rest
    local p="$1"
    (( ${#p} <= 1 )) && { printf '%s' "$p"; return; }
    printf '%s%s' "${p:0:1}" "$(printf '*%.0s' $(seq 2 ${#p}))"
}

yesno() { (( $1 )) && printf '%sYes%s' "$GRN" "$RST" || printf '%sNo%s' "$RED" "$RST"; }

# ---------- report functions ----------
show_length() {
    evaluate_length "$1"
    printf '\n%s== Length Evaluation ==%s\n' "$BLD$CYN" "$RST"
    printf '  Length  : %d characters (minimum %d)\n' "$LENGTH_VALUE" "$MIN_LENGTH"
    printf '  Rating  : %s%s%s\n' "$(colour_for "$LENGTH_LEVEL")" "$LENGTH_LEVEL" "$RST"
    printf '  Score   : %d / %d\n' "$LENGTH_SCORE" "$LENGTH_MAX_SCORE"
    (( LENGTH_VALUE < MIN_LENGTH )) && \
        printf '  Tip     : add at least %d more character(s)\n' $(( MIN_LENGTH - LENGTH_VALUE ))
    return 0
}

show_variety() {
    detect_char_variety "$1"
    printf '\n%s== Character Variety ==%s\n' "$BLD$CYN" "$RST"
    printf '  Lowercase letters : %s\n' "$(yesno $HAS_LOWER)"
    printf '  Uppercase letters : %s\n' "$(yesno $HAS_UPPER)"
    printf '  Digits            : %s\n' "$(yesno $HAS_DIGIT)"
    printf '  Special symbols   : %s\n' "$(yesno $HAS_SPECIAL)"
    printf '  Types used        : %d / 4\n' "$VARIETY_COUNT"
    printf '  Unique characters : %d\n' "$UNIQUE_CHARS"
    printf '  Rating            : %s%s%s\n' "$(colour_for "$VARIETY_LEVEL")" "$VARIETY_LEVEL" "$RST"
    printf '  Score             : %d / %d\n' "$VARIETY_SCORE" "$VARIETY_MAX_SCORE"
    [[ -n $MISSING_TYPES ]] && printf '  Tip               : add %s\n' "$MISSING_TYPES"
    return 0
}

analyze_password() {
    local pw="$1"
    printf '\n%sPassword: %s%s' "$BLD" "$(mask "$pw")" "$RST"
    show_length  "$pw"
    show_variety "$pw"
    local total=$(( LENGTH_SCORE + VARIETY_SCORE ))
    local max=$(( LENGTH_MAX_SCORE + VARIETY_MAX_SCORE ))
    printf '\n%sCombined score (length + variety): %d / %d%s\n' "$BLD" "$total" "$max" "$RST"
}

analyze_file() {
    local file="$1" mode="$2" line n=0
    if [[ ! -r $file ]]; then
        echo "Error: cannot read file '$file'" >&2
        return 1
    fi
    printf '%-4s %-14s %-6s %-11s %-6s %-10s %s\n' "#" "Password" "Len" "Length" "Types" "Variety" "Score"
    printf -- '-%.0s' {1..66}; echo
    while IFS= read -r line || [[ -n $line ]]; do
        [[ -z $line ]] && continue
        (( n++ ))
        evaluate_length "$line"; detect_char_variety "$line"
        printf '%-4d %-14s %-6d %-11s %-6s %-10s %d/50\n' "$n" "$(mask "$line")" \
            "$LENGTH_VALUE" "$LENGTH_LEVEL" "$VARIETY_COUNT/4" "$VARIETY_LEVEL" \
            $(( LENGTH_SCORE + VARIETY_SCORE ))
    done < "$file"
    echo "Checked $n password(s)."
}

# ---------- interactive mode ----------
read_password() {   # read_password <prompt>  -> sets PW
    read -r -s -p "$1" PW; echo
}

interactive_menu() {
    local choice file
    while true; do
        printf '\n%s=== Password Checker ===%s\n' "$BLD$CYN" "$RST"
        echo "  1) Full analysis (length + variety)"
        echo "  2) Length evaluation only"
        echo "  3) Character variety only"
        echo "  4) Check passwords from a file"
        echo "  5) Quit"
        read -r -p "Choose [1-5]: " choice
        case $choice in
            1) read_password "Enter password (hidden): "; analyze_password "$PW" ;;
            2) read_password "Enter password (hidden): "; show_length "$PW" ;;
            3) read_password "Enter password (hidden): "; show_variety "$PW" ;;
            4) read -r -p "File path: " file; analyze_file "$file" ;;
            5) echo "Goodbye!"; break ;;
            *) echo "${RED}Invalid choice. Enter a number from 1 to 5.${RST}" ;;
        esac
    done
    PW=""
}

# ---------- argument parsing ----------
main() {
    local password="" file="" only=""
    local have_p=0
    (( $# == 0 )) && { interactive_menu; return; }

    while getopts ":p:f:lvih" opt; do
        case $opt in
            p) password="$OPTARG"; have_p=1 ;;
            f) file="$OPTARG" ;;
            l) only="length" ;;
            v) only="variety" ;;
            i) interactive_menu; return ;;
            h) usage; return 0 ;;
            :) echo "Option -$OPTARG requires an argument." >&2; usage; return 1 ;;
            \?) echo "Unknown option: -$OPTARG" >&2; usage; return 1 ;;
        esac
    done

    if [[ -n $file ]]; then
        analyze_file "$file"
    elif (( have_p )); then
        case $only in
            length)  show_length  "$password" ;;
            variety) show_variety "$password" ;;
            *)       analyze_password "$password" ;;
        esac
    else
        usage; return 1
    fi
}

main "$@"
