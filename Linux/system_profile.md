# Linux System Profile

Use your own Linux terminal to collect these values. Do not leave the placeholders in the final submission.

| Component | Specification |
|---|---|
| CPU model | Add the exact model shown by `lscpu` |
| Number of cores | Add the core count from `lscpu` |
| Total RAM | Add the total from `free -h` |
| Available RAM | Add the available value from `free -h` |
| Primary storage size | Add the primary disk size from `lsblk` |
| Storage type | Identify whether the primary drive is SSD or HDD |
| Operating system | Add the distribution name and version from `/etc/os-release` |
| Kernel version | Add the kernel version from `uname -a` |

## Commands used to collect system information

```bash
lscpu
free -h
lsblk -o NAME,SIZE,ROTA,TYPE,MOUNTPOINT
cat /etc/os-release
uname -a
```

Use the output from your own computer to fill in the table. For `lsblk`, the ROTA column is commonly 0 for SSD/NVMe and 1 for a rotational HDD. Check the actual device rather than guessing.

## Binary Number Representation

### 1. Convert decimal 75 to binary

Divide the number by 2 and record each remainder.

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 ÷ 2 | 37 | 1 |
| 37 ÷ 2 | 18 | 1 |
| 18 ÷ 2 | 9 | 0 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Read the remainders from bottom to top:

**75₁₀ = 1001011₂**

### 2. Convert binary 110101 to decimal

Use the positional weights from right to left, starting at power 0.

```text
Binary digits:  1   1   0   1   0   1
Powers of 2:    5   4   3   2   1   0
Calculation:   1×32 + 1×16 + 0×8 + 1×4 + 0×2 + 1×1
              = 32 + 16 + 0 + 4 + 0 + 1
              = 53
```

**110101₂ = 53₁₀**

### 3. Why computers use binary

Computers use binary because electronic circuits can reliably represent two states, such as ON and OFF, which are represented by 1 and 0.

## Evidence

Paste the real outputs of the required Linux commands into `commands_output.txt` and add a screenshot of your terminal to the repository's `Screenshots/` folder.
