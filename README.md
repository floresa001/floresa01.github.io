# Password Strength Checker

## Project Description

The Password Strength Checker is a Bash application created by ART Squad. It helps users evaluate the strength of a password, understand which security requirements are missing, and receive suggestions to improve it.

Users can also generate a random password that meets the project's requirements.

## Features

- Accepts a password entered by the user.
- Checks password length, uppercase letters, lowercase letters, numbers, and special characters.
- Detects common passwords and predictable patterns.
- Rates password strength using five levels:
  - Very Weak
  - Weak
  - Medium
  - Strong
  - Very Strong
- Displays which password requirements pass or fail.
- Provides suggestions for improving weak passwords.
- Generates a random password that meets the required criteria.
- Allows users to return to the main menu or exit the program.

## Installation

1. Clone or download this project's repository.
2. Open a Linux terminal.
3. Navigate to the project folder.
4. Give the scripts permission to execute:

```bash
chmod +x *.sh
```

5. Run the main program:

```bash
./password_checker.sh
```

## Usage

When the program starts, a menu with three options will appear:

1. **Check Password** – Enter a password to check its strength, view the requirements it meets, and receive improvement suggestions.
2. **Generate Password** – Automatically generate a random password that meets the project's requirements.
3. **Exit** – Close the program.

After completing an operation, users can return to the main menu.

## Project Files

### Angel Flores – Password Validation and Strength Scoring
- `password_validator.sh` – Checks password length, uppercase letters, lowercase letters, numbers, and special characters.
- `strength_calculator.sh` – Calculates the password score and assigns one of five strength ratings.

### Hua Hsien Chen (Russel) – Pattern Detection and Feedback
- `pattern_checker.sh` – Detects common passwords and predictable patterns.
- `common_passwords.txt` – Contains a list of common passwords.
- `password_feedback.sh` – Displays warnings and suggestions to help users improve their passwords.

### Talha Asama – Main Menu and Password Generation
- `password_checker.sh` – Displays the main menu, accepts user input, connects the different features, and allows users to exit.
- `password_generator.sh` – Generates a random password that meets the project's requirements.

## Authors

- Angel Gabriel Flores Martinez
- Hua Hsien Chen (Russel)
- Talha Asama
