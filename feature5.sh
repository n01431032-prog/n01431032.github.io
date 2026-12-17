#Feature1:Common words and names check by Bryan Mazzali
#Feature1 is pre-approved


password="$1"

# check if the user forgot to pass a password
if [ -z "$password" ]; then
    echo "Please enter a password"
    exit 1
fi

# make it lowercase so "Password" and "password" both match
lower=$(echo "$password" | tr 'A-Z' 'a-z')

# list of common words and names people use
words="password qwerty admin welcome letmein iloveyou monkey dragon football sunshine princess michael jennifer alex jordan sarah david chris"

penalty=0

for word in $words
do
    if echo "$lower" | grep -q "$word"; then
        echo "'$word' is a common word or name."
        echo "Replace '$word' with another word that isn't related to you in any way and also that isn't basic."
        penalty=$((penalty + 25))
    fi
done

if [ $penalty -eq 0 ]; then
    echo "No common words found."
fi

echo "Penalty: -$penalty"
