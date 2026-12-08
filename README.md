Multi-Base Calculator

A command-line calculator developed using C, Flex (Lex), and Bison (Yacc). It supports arithmetic operations, mathematical functions, variable assignments, bitwise operations, and multiple number systems.

The calculator can evaluate expressions using decimal, binary, octal, and hexadecimal numbers and display integer results in multiple formats.

Features
Basic Arithmetic: Addition (+), subtraction (-), multiplication (*), division (/), and modulo (%).
Power Operation: Exponentiation using (^).
Bitwise Operations: AND (&), OR (|), left shift (<<), and right shift (>>).
Multiple Number Systems: Supports decimal, binary, octal, and hexadecimal numbers.
Variable Assignment: Store values in variables and reuse them in expressions.
Mathematical Functions: sin, cos, tan, sqrt, log, log10, and abs.
Error Handling: Handles invalid expressions, division by zero, undefined variables, and invalid mathematical operations.
Multiple Output Formats: Displays integer results in decimal, hexadecimal, octal, and binary.
Technologies Used
C
Flex (Lex)
Bison (Yacc)
GCC
Linux / Ubuntu
Project Structure
text
calculator/
│
├── calculator.l       # Flex source file (Lexical Analyzer)
├── calculator.y       # Bison source file (Parser and Grammar)
├── lex.yy.c           # Generated Flex C source
├── y.tab.c            # Generated Bison C source
├── y.tab.h            # Generated Bison header
├── calculator         # Compiled executable (Linux)
├── README.md          # Project documentation
└── .gitignore         # Git ignore configuration

Installation and Setup

Follow these instructions to run the calculator on a new Ubuntu or Debian-based Linux computer.

Step 1: Install Required Dependencies

First, update the package list:

bash
sudo apt update


Install Git, Flex, Bison, and GCC build tools:

bash
sudo apt install git flex bison build-essential -y


These packages are required to download, generate, and compile the project.

Step 2: Clone the Repository

Clone the project from GitHub:

bash
git clone https://github.com/Mohammed-Arman-Alam/Compiler-Lab.git

Step 3: Enter the Project Directory

Navigate to the calculator directory:

bash
cd calculator

Step 4: Generate the Parser Files Using Bison

Run the following command:

bash
bison -y -d calculator.y


This generates:

y.tab.c
y.tab.h
Step 5: Generate the Lexer Using Flex

Run:

bash
flex calculator.l


This generates:

lex.yy.c
Step 6: Compile the Calculator

Compile the generated C files using GCC:

bash
gcc lex.yy.c y.tab.c -o calculator -lm


The -lm option links the C mathematical library, which is required for functions such as sqrt(), sin(), and cos().

Step 7: Run the Calculator

Execute:

bash
./calculator


The calculator is now ready to accept expressions.

Usage and Examples

After starting the calculator, enter expressions at the calc> prompt.

1. Basic Arithmetic
text
calc> 2 + 3
= 5

calc> 2 + 3 * 4
= 14

calc> 10 / 4
= 2.5

2. Power Operations

Use the ^ operator for exponentiation.

text
calc> 2 ^ 10
= 1024

calc> -2 ^ 2
= -4

3. Multiple Number Systems

The calculator supports four number systems:

Number System	Prefix	Example
Decimal	None	42
Binary	0b	0b101
Octal	0o	0o17
Hexadecimal	0x	0xFF

Example:

text
calc> 0xFF + 0b101 + 0o17
= 275
  hex: 0x113
  oct: 0o423
  bin: 0b100010011

4. Variable Assignment

Variables can store values for later calculations.

text
calc> x = 10
x = 10

calc> x * 2 + 1
= 21

5. Bitwise Operations

The calculator supports the following bitwise operators:

Operator	Operation	Example
&	Bitwise AND	12 & 10
`	`	Bitwise OR
<<	Left Shift	1 << 4
>>	Right Shift	16 >> 2

Examples:

text
calc> 12 & 10
= 8

calc> 12 | 3
= 15

calc> 1 << 4
= 16

6. Mathematical Functions

The calculator supports the following mathematical functions:

Function	Description
sin(x)	Sine
cos(x)	Cosine
tan(x)	Tangent
sqrt(x)	Square root
log(x)	Natural logarithm
log10(x)	Base-10 logarithm
abs(x)	Absolute value

Examples:

text
calc> sqrt(25)
= 5

calc> abs(-7.5)
= 7.5

calc> log10(100)
= 2


Note: Trigonometric functions use radians rather than degrees.

7. Error Handling

The calculator handles errors without terminating the program.

Some examples of supported error handling:

Division by zero:

text
calc> 10 / 0
Error: division by zero


Undefined variable:

text
calc> y + 1
Error: variable 'y' has no value yet


Other invalid expressions and mathematical operations are also handled.

8. Exit the Calculator

Type either of the following commands to exit:

text
quit


or

text
exit


You can also press Ctrl + D to send the end-of-input signal.

Running on Another Computer

Whenever you clone or download this project onto another Ubuntu computer, you only need to install the dependencies and compile the source files.

Complete Command Sequence
bash
# Update package list
sudo apt update

# Install dependencies
sudo apt install git flex bison build-essential -y

# Clone the repository
git clone https://github.com/Mohammed-Arman-Alam/Compiler-Lab.git

# Enter the calculator directory
cd calculator

# Generate parser files
bison -y -d calculator.y

# Generate lexer
flex calculator.l

# Compile the calculator
gcc lex.yy.c y.tab.c -o calculator -lm

# Run the calculator
./calculator


Important: The generated files and executable can be regenerated from the original .l and .y source files. Therefore, recompiling the project after cloning it onto another computer is recommended.

Important Notes
^ represents exponentiation (power), not bitwise XOR.
Bitwise operations require whole numbers.
Shift amounts must be between 0 and 62.
Trigonometric functions use radians.
Variable names are case-sensitive.
The calculator supports up to 100 variables.
Integer results are displayed in decimal, hexadecimal, octal, and binary formats.
Author

Developed as a C programming project using Flex and Bison.

License

This project is available for educational and learning purposes.