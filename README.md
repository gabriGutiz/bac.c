# bac.c — Boolean Algebra in C

## Planned features

- [ ] Generate an equation from a truth table
- [ ] Simplify an equation
- [ ] Generate a truth table from an equation
- [ ] Evaluate an equation with supplied input values
- [ ] Read a programming-like file and create equations from it

## Equation syntax

| Symbol | Operation | Meaning |
|--------|-----------|---------|
| `()` | Grouping | Defines precedence |
| `.` | AND | Conjunction |
| `+` | OR | Disjunction |
| `!` | NOT | Negation |

## Planned command-line usage

### Equation to truth table

`tt` command generates a truth table from an equation.
`-v` sets the variable order;
`-n` sets the output column name;
`-o` writes the table to a file;
`-c` prints only the output bits.

```sh
bac tt -v x,y -n xor -eq '(x . !y) + (!x . y)'
```

```csv
x, y, xor
0, 0, 0
0, 1, 1
1, 0, 1
1, 1, 0
```

Write the table to a file:

```sh
bac tt -v x,y -o xor.csv -n xor -eq '(x . !y) + (!x . y)'
```

Print the output column as compact bits:

```sh
bac tt -v x,y -c -eq '(x . !y) + (!x . y)'
```

```text
0110
```

Rows follow the order given by `-v` and count from all-zero to all-one, with the first variable changing slowest. For `-v x,y`, the rows are `00, 01, 10, 11`; compact bits follow that same row order.

### Simplify an equation

`sim` prints a simplified equivalent equation:

```sh
bac sim -eq '(x + y) . !(x . y)'
```

```text
(x . !y) + (!x . y)
```

### Truth table to equation

`eq` can read a CSV truth table or compact output bits. A CSV has one column per variable and a final output column; its header supplies the variable and output names.

From a CSV file:

```csv
x, y, xor
0, 0, 0
0, 1, 1
1, 0, 1
1, 1, 0
```

```sh
bac eq -csv xor.csv
```

From compact bits, give `-v` in the order used to produce the bits:

```sh
bac eq -v x,y 0110
```

Both examples produce:

```text
(x . !y) + (!x . y)
```

### Possible scripting interface

This is a future idea, not part of the planned command-line usage above:

```sh
bac xor.bool
```

```bool
// XOR truth table
x, y;                  // semicolons are optional
xor = tt x, y: 0 1 1 0 // defines the truth table based on x and y
xore = eq xor          // creates the equation from the truth table
print xore             // stdout: (x . !y) + (!x . y)
export xore xor.csv    // writes the equation to xor.csv
```
