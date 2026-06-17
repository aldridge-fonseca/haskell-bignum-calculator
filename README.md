# BigNum Calculator

A Haskell library and command-line calculator for arbitrary-precision integer arithmetic.

The library implements addition, subtraction, multiplication, and exponentiation on integers of effectively unlimited size by storing numbers as lists of 3-digit blocks. A simple CLI calculator is included for interactive use.

## What it does

- Represents integers as lists of 3-digit blocks (0-999), stored least-significant block first
- Supports addition, subtraction, multiplication, and exponentiation
- Provides pretty-printing with comma-separated thousands
- Includes a CLI calculator that reads expressions from stdin
- Comes with a test suite demonstrating arithmetic operations

## Representation

Numbers are stored as a list of 3-digit blocks with the least-significant block first. For example:

- `9,073,201` is stored as `[201, 73, 9]`
- `1,000` is stored as `[0, 1]`
- `0` is stored as `[0]`

This block-based approach avoids overflow on fixed-width integers and allows calculations on numbers of arbitrary size.

## Project structure

```text
haskell-bignum-calculator/
├── README.md
├── LICENSE
├── src/
│   ├── BigNum.hs
│   └── Calculator.hs
├── test/
│   ├── BigNumTest.hs
│   ├── input.txt
│   └── expected-output.txt
└── .gitignore
```

## Key files

- `src/BigNum.hs`: Core library with `BigNum` type and arithmetic operations (`bigAdd`, `bigSubtract`, `bigMultiply`, `bigPowerOf`, `bigEq`).
- `src/Calculator.hs`: CLI calculator that reads expressions like `999999999999999999999 * 2` from stdin and prints the result.
- `test/BigNumTest.hs`: Test suite that runs through addition, subtraction, multiplication, and exponentiation examples.
- `test/input.txt`: Sample calculator input for manual testing.
- `test/expected-output.txt`: Expected output for the sample input.

## How to run it

Run the test suite:

```bash
runhaskell test/BigNumTest.hs
```

Run the interactive calculator:

```bash
runhaskell src/Calculator.hs
```

Then enter expressions (one per line, empty line to quit):

```
999999999999999999999 * 2
1000000000000 + 1000000000000
12345678901234567890 ^ 2
```

## Example test output

The test suite demonstrates the core operations:

```text
Addition
[1998,1]
[1455,1]
[1455,681]
[1455,681]
[1455,681]

Subtraction
[999]
[962,8]
[1,0]
[0]

Multiplication
[12]
[0]
[393,296,5,12]
[393,296,5,12,291,456,128,493]

Power Of
[56]
[1]
```

## License

MIT
