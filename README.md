# Password Strength Checker

A menu-driven command-line tool written in Bash that checks how strong a password is. It combines six features: length evaluation, character variety detection, actionable feedback, a visual strength indicator, a common words and names check, and a repeated characters and sequences check. It is built for students and beginners who want a quick way to test a password and learn how to improve it.

## Installation

1. Make sure you have Bash installed (it comes with Linux and macOS, and with Git Bash or WSL on Windows).
2. Clone the repository:
   ```bash
   git clone (https://github.com/n01431032-prog/n01431032.github.io/tree/main)
   cd n01431032.github.io
   ```
3. Make the scripts executable:
   ```bash
   chmod +x *.sh
   ```

All files must stay in the same folder:

| File | Purpose | Author |

| `password_checker.sh` | Main script with the menu. Loads and runs all features 
| `Feature1.sh` | Length Evaluation | Jayden |
| `Feature2.sh` | Character Variety Detection | Jayden |
| `feature3.sh` | Actionable Feedback | Rashid |
| `feature4.sh` | Visual Strength Indicator | Rashid |
| `feature5.sh` | Common Words and Names Check | Bryan |
| `feature6.sh` | Repeated Characters and Sequences Check | Bryan |

## Usage

**Menu mode.** Run the script with no arguments:

```bash
./password_checker.sh
```

```
==============================
   PASSWORD STRENGTH CHECKER
==============================
 1) Check a password (hidden typing)
 2) Check a password (visible typing)
 3) Check passwords from a file
 4) How scoring works
 5) Quit
------------------------------
Choose an option (1-5):
```

- **Option 1** hides what you type.
- **Option 2** shows what you type.
- **Option 3** checks every line of a text file (one password per line). The passwords themselves are not printed.
- **Option 4** explains the scoring.
- **Option 5** exits.

**Command-line mode.** Type a password after the script name to check it and exit. Use single quotes if it contains symbols like `!`:

```bash
./password_checker.sh 'Password1!'
```

Example output:

```
--- Length ---
Characters: 10
Result: OK length (8-11 characters)
--- Character Types ---
Lowercase: Yes
Uppercase: Yes
Numbers:   Yes
Special:   Yes
--- Common Words ---
'password' is a common word or name.
Replace 'password' with another word that isn't related to you in any way and also that isn't basic.
--- Repeats and Sequences ---
No repeated characters or sequences found.
--- Overall ---
Points: 5 out of 7 (71/100)
Penalties: -25 (common words), -0 (patterns)
Password score: 46/100
Strength: Medium
[####------] 46%
--- Feedback ---
Password Feedback:
Your password meets the requirements!
```

**How scoring works**

1. Length gives 0 to 3 points: under 8 characters is 0, 8 to 11 is 1, 12 to 15 is 2, and 16 or more is 3.
2. Each character type present (lowercase, uppercase, number, special) gives 1 point, for up to 4.
3. The 7 possible points are converted to a score out of 100.
4. Penalties are subtracted: 25 for each common word or name, and 15 for each sequence or repeat (such as `1234` or `aaaa`). The score never goes below 0.
5. The final score decides the strength: 0-39 Weak, 40-69 Medium, 70-89 Strong, 90-100 Very Strong.

| Password | Final score | Strength |
|----------|-------------|----------|
| `abc` | 14 | Weak |
| `abcd1111` | 12 | Weak |
| `Password1!` | 46 | Medium |
| `Tr0ub4dor&3xyz` | 85 | Strong |
| `Correct-Horse-Battery-9` | 100 | Very Strong |
