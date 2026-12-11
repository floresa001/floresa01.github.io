# Password Strength Checker

## Description

Password Strength Checker is a Bash application created by ART Squad. It allows users to check how strong their passwords are, identify common passwords and predictable patterns, and receive suggestions on how to improve password security. Users can also generate a random password that meets the project's requirements.

## Installation

1. Download or clone the project from GitHub.
2. Open a Linux terminal.
3. Navigate to the project folder.
4. Give the scripts permission to execute:

```bash
chmod +x *.sh
```

5. Start the program by running:

```bash
./password_checker.sh
```

## Usage

Examples of how to use the project.

The program displays a text-based menu with three options:

1. Check Password
2. Generate Password
3. Exit

After completing an operation, users can return to the main menu or exit the program.

## Main Purpose of the Script

The purpose of this project is to help users evaluate a password, understand what makes it weak, and improve their desired password of their choice. Users can also generate a random password that meets the project’s requirements to go by fast.

## Features

- Accept a password entered by the user.
- Check password length, uppercase letters, numbers, and special characters.
- Identify common passwords and predictable patterns.
- Evaluate password strength using five levels: Very Weak, Weak, Medium, Strong, and Very Strong.
- Display which password requirements are met or missing in their password.
- Provide suggestions to improve weak passwords.
- Generate a random password that meets the required length and character requirements
- Allow users to return to the main menu or exit of the program.

## Required Input from the User

Users would select an option from the main menu.

**For Check Password:**  
The user enters a password they want to be evaluated.

**For Generate Password:**  
The program automatically generates a random password that meets all the defined requirements.

**Exit:**  
No additional input is required.

## Expected Output

The program displays password analysis results in the Linux terminal, including:

- Pass or Fail results for each password requirement.
- An overall password strength rating.
- Warnings about common passwords or predictable patterns.
- Suggestions for improving the password.
- A newly generated password when the generation option is selected.

## Project Files

### Angel Flores – Password Validation and Pattern Detection

**Feature 1: Password Requirements Validation**

`password_validator.sh` – Checks password length, uppercase letters, lowercase letters, numbers, and special characters.

**Feature 2: Password Strength Scoring**

`strength_calculator.sh` – Calculates password strength and assigns one of five ratings: Very Weak, Weak, Medium, Strong, or Very Strong.

### Hua Hsien Chen– Password Strength Evaluation and Feedback

**Feature 1: Common Password and Pattern Detection**

`pattern_checker.sh` – Detects common passwords and predictable patterns.

`common_passwords.txt` – Stores a list of common passwords for comparison.

**Feature 2: Password Improvement Suggestions**

`password_feedback.sh` – Displays password requirements, warnings, and suggestions for improving weak passwords.

### Talha Asama – Main Menu and Password Generation

**Feature 1: Main Menu and User Input**

`password_checker.sh` – Displays the main menu, accepts user input, connects the other scripts, and allows users to exit the program.

**Feature 2: Random Password Generator**

`password_generator.sh` – Generates a secure random password that meets all defined requirements, including minimum length, uppercase and lowercase letters, numbers, and special characters.

## Authors

- Angel Gabriel Flores Martinez
- Hua Hsien Chen (Russel)
- Talha Asama
