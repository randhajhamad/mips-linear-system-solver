# MIPS Linear System Solver

A university project implemented in MIPS Assembly for solving systems of linear equations.

The program reads equations from a text file, extracts the coefficients, builds the corresponding matrices, and solves the system using determinant-based calculations.

## What the Program Does

- Reads equations from an input text file
- Parses coefficients for `x`, `y`, and `z`
- Supports 2x2 and 3x3 systems
- Calculates matrix determinants
- Solves systems using Cramer's Rule
- Detects cases where `det(A) = 0`
- Prints the results to the screen or prepares them for file output

## Main File

`main.asm` contains the main implementation, including file handling, equation parsing, matrix construction, determinant calculations, and system solving.

## Example Inputs

The repository includes sample equation files such as:

- `equations.txt`
- `equation2.txt`
- `equation3.txt`

These can be used to test different systems of equations.

## Additional Files

Some Assembly files are included for testing specific parts of the implementation, such as determinant calculation and menu handling.

## Technologies

- MIPS Assembly
- File I/O
- Matrix operations
- Determinants
- Cramer's Rule

## Project Type

University team project.
