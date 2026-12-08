Multi-Base Calculator

A command-line calculator developed using C, Flex (Lex), and Bison (Yacc). It supports arithmetic operations, mathematical functions, variable assignments, bitwise operations, and multiple number systems.

Features
Basic Arithmetic: Addition (+), subtraction (-), multiplication (*), division (/), and modulo (%).
Power Operation: Exponentiation using ^.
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

Follow these instructions to run the calculator on a new Ubuntu or Debian-based Linux computer after cloning this repository.

Step 1: Install Required Dependencies

Open a terminal and update the package list:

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


Replace YOUR_USERNAME with the GitHub account username that owns the repository.

Step 3: Enter the Project Directory
bash
cd calculator

Step 4: Generate the Parser Files Using Bison

Run:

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

Run:

bash
gcc lex.yy.c y.tab.c -o calculator -lm


The -lm option links the C mathematical library, which is required for mathematical functions such as sqrt(), sin(), and cos().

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
text
calc> 2 ^ 10
= 1024

calc> -2 ^ 2
= -4

3. Number System Support

The calculator accepts the following number formats:

Number System	Prefix	Example
Decimal	None	42
Binary	0b	0b101
Octal	0o	0o17
Hexadecimal	0x	0xFF

Example:

text
calc> 0xFF + 0b101 + 0o17
= 275
  hex: 0x113   oct: 0o423   bin: 0b100010011

4. Variable Assignment

Variables can store values for later calculations.

text
calc> x = 10
x = 10

calc> x * 2 + 1
= 21

5. Bitwise Operations
text
calc> 12 & 10
= 8

calc> 12 | 3
= 15

calc> 1 << 4
= 16

6. Mathematical Functions

The calculator supports:

Function	Description
sin(x)	Sine
cos(x)	Cosine
tan(x)	Tangent
sqrt(x)	Square root
log(x)	Natural logarithm
log10(x)	Base-10 logarithm
abs(x)	Absolute value

Example:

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

Examples include:

text
calc> 10 / 0
Error: division by zero

calc> y + 1
Error: variable 'y' has no value yet

8. Exit the Calculator

Type either command to exit:

text
quit


or

text
exit


You can also press Ctrl + D to send the end-of-input signal.

Running on Another Computer

Whenever you download or clone this project onto another Ubuntu computer, you only need to install the dependencies and follow the compilation steps.

The complete command sequence is:

bash
sudo apt update
sudo apt install git flex bison build-essential -y

git clone https://github.com/Mohammed-Arman-Alam/Compiler-Lab.git

cd calculator

bison -y -d calculator.y
flex calculator.l
gcc lex.yy.c y.tab.c -o calculator -lm

./calculator


Important: The generated files and executable can be regenerated from the original .l and .y source files. Therefore, recompiling the project is recommended after cloning it onto another computer.

Important Notes
^ represents exponentiation (power), not bitwise XOR.
Bitwise operations require whole numbers.
Shift amounts must be between 0 and 62.
Trigonometric functions use radians.
Variable names are case-sensitive.
The calculator supports up to 100 variables.
Integer results are displayed in hexadecimal, octal, and binary formats.
Author

Developed as a C programming project using Flex and Bison.