#Feature2:Repeated characters and simple sequences by Bryan Mazzali

password="$1"

if [ -z "$password" ]; then
    echo "Please enter a password"
    exit 1
fi

lower=$(echo "$password" | tr 'A-Z' 'a-z')

# common patterns to look for
sequences="1234 2345 3456 4567 5678 6789 4321 9876 abcd bcde cdef dcba"
repeats="0000 1111 2222 3333 4444 5555 6666 7777 8888 9999 aaaa bbbb cccc dddd eeee"

penalty=0

# check for sequences
for seq in $sequences
do
    if echo "$lower" | grep -q "$seq"; then
        echo "Found a sequence ($seq) in your password."
        penalty=$((penalty + 15))
    fi
done

# check for repeated characters
for rep in $repeats
do
    if echo "$lower" | grep -q "$rep"; then
        echo "Found repeated characters ($rep) in your password."
        penalty=$((penalty + 15))
    fi
done

if [ $penalty -eq 0 ]; then
    echo "No repeated characters or sequences found."
else
    echo "Make your password unique instead of using patterns like 1234 or 4444."
fi

echo "Penalty: -$penalty"
