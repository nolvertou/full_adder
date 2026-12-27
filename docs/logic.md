# Full-adder logic

The full adder computes the two-bit arithmetic result of its three one-bit
inputs:

```text
{carry_out, sum} = a + b + carry_in
sum               = a ^ b ^ carry_in
carry_out         = (a & b) | (a & carry_in) | (b & carry_in)
```

| a | b | carry_in | carry_out | sum |
|---|---|----------|-----------|-----|
| 0 | 0 | 0        | 0         | 0   |
| 0 | 0 | 1        | 0         | 1   |
| 0 | 1 | 0        | 0         | 1   |
| 0 | 1 | 1        | 1         | 0   |
| 1 | 0 | 0        | 0         | 1   |
| 1 | 0 | 1        | 1         | 0   |
| 1 | 1 | 0        | 1         | 0   |
| 1 | 1 | 1        | 1         | 1   |
