# Algorithms-in-H-Sharp

Algorithms and data structures implemented in **[H#](https://github.com/HackerOS-Linux-System/H-Sharp)**
(the compiled language for HackerOS), managed and tested with **[bit](https://github.com/HackerOS-Linux-System/bit)**
(`Bit.hk`). The layout and scope are inspired by [TheAlgorithms/Rust](https://github.com/TheAlgorithms/Rust),
but every algorithm is rewritten idiomatically for H#.

- **180 algorithm files** in **19 categories**, each one a self-contained `.h#` file
- **298 `#[test]` functions** — every file ships with its own tests, all passing on `h# 1.0.0`
- Plain edition-2026 H#, no dependencies except `std -> test`
- Full index: [DIRECTORY.md](DIRECTORY.md)

```hsharp
using "2026"
use "std -> test" from "test"

pub fn gcd(a: int, b: int) -> int is
    let mut x: int = abs(a)
    let mut y: int = abs(b)
    while y != 0 is
        let t: int = x % y
        x = y
        y = t
    end
    return x
end

#[test]
fn test_gcd() is
    assert_eq(gcd(48, 18), 6)
end
```

## Quick start

```bash
# 1. toolchain: h# compiler + std library (see https://github.com/HackerOS-Linux-System/H-Sharp)
hacker unpack h#          # on HackerOS
hacker unpack h#-utils

# 2. run all tests
bit test                  # whole repository
bit test sorting          # one category
bit test bubble_sort      # one file
scripts/run-tests.sh      # same thing; falls back to `h# test` when bit is missing
```

Run a single file directly, no bit required:

```bash
h# test src/sorting/bubble_sort.h#
```

## Categories

| Category | What is inside |
|----------|----------------|
| `sorting` | bubble, insertion, selection, merge, quick, heap, counting, radix, shell, bucket, comb, gnome, cocktail, odd-even, pancake |
| `searching` | linear, binary, jump, interpolation, exponential, ternary, Fibonacci, bounds, quickselect, saddleback |
| `math` | gcd/lcm, factorial, Fibonacci, fast power, sieve, primes, Catalan, Pascal, Newton sqrt, matrices, integration, statistics, Gaussian elimination |
| `number_theory` | extended Euclid, CRT, Euler totient, Miller–Rabin, divisors, linear sieve, nCr mod p |
| `bit_manipulation` | set bits, Hamming, reverse bits, XOR tricks, Gray code, power-of-two checks |
| `conversions` | bases 2–36, Roman numerals, temperature, RGB/hex, IPv4, lengths, number to words |
| `ciphers` | Caesar, ROT13, Atbash, Vigenère, XOR, rail fence, affine, Morse, Base64, Polybius, columnar |
| `string` | palindromes, anagrams, Levenshtein, KMP, Rabin–Karp, Z, Manacher, Horspool, text statistics |
| `dynamic_programming` | coin change, knapsack, LCS, LIS, Kadane, rod cutting, subset sum, grid paths, matrix chain, egg drop, word break |
| `data_structures` | stack, queue, min-heap, union-find, Fenwick, segment tree, trie, BST, linked list, hash table, sparse table |
| `graph` | BFS, DFS, Dijkstra, Bellman–Ford, Floyd–Warshall, topological sort, Kruskal, Prim, SCC, bipartite, grids |
| `backtracking` | N-queens, permutations, combinations, sudoku, graph colouring, knight's tour, rat in a maze |
| `greedy` | activity selection, fractional knapsack, jump game, gas station, rain water |
| `geometry` | convex hull, polygon area, point in polygon, closest pair, segment intersection |
| `compression` | run-length, Huffman, LZ77, move-to-front |
| `hashing` | djb2, FNV-1a, Adler-32, CRC-32, Bloom filter |
| `general` | Hanoi, two-sum, balanced brackets, intervals, Luhn, spiral matrix, sliding window, Game of Life, … |
| `financial` | compound interest, loan payment, NPV / IRR |
| `machine_learning` | linear regression, k-NN, k-means |

## H# conventions used in this repository

H# has a few behaviours that shape how the algorithms are written:

- **Arrays and structs are reference types.** `let b = a` aliases; a function taking `mut arr: [int]` mutates the
  caller's array. Sorting functions therefore work **in place** and return nothing; functions that must not touch
  their input copy it first (`quick_select`, `merge_intervals`, `statistics`).
- **Strings are bytes.** Use `byte_at(s, i)` (an `int`), `string_slice(s, a, b)` and `str_from_byte(n)`.
  `s[i]` is not a character accessor.
- **`{` and `}` inside a string literal start interpolation** (`"x = {x}"`). The only file that needs literal braces
  (`general/valid_parentheses.h#`) builds them with `str_from_byte(123)` / `str_from_byte(125)`.
- `arr.push(x)` and `arr.pop()` mutate in place. `grid[r].push(x)` on a nested array is not accepted by the C++ backend —
  bind the row first (`let mut row = grid[r]; row.push(x)`).
- `bytes` is a keyword, and a struct field called `len` collides with a builtin — pick other names.
- Integers are 64-bit: factorials are exact up to `20!`, Fibonacci up to `F(92)`; modular code multiplies
  `a * b % m` only for `m < 2^31` (Miller–Rabin uses double-and-add for larger moduli).
- Test failures are reported as `assertion failed in <test>: assert_eq: left=… right=…`; for strings use
  `assert_true(a == b)` (the README of H# explains why).

## Adding an algorithm

1. Create `src/<category>/<name>.h#`.
2. Start with a one-sentence `;;` description (it becomes the entry in `DIRECTORY.md`), then `using "2026"` and
   `use "std -> test" from "test"`.
3. Keep the file **self-contained** — `bit test` compiles each file on its own.
4. Add `#[test]` functions that cover typical input, edge cases (empty, single element, negatives) and failure paths.
5. `scripts/run-tests.sh <name>` and then `scripts/gen-directory.sh`.

See [CONTRIBUTING.md](CONTRIBUTING.md) for the full checklist.

## Po polsku (skrót)

Repozytorium zawiera 180 algorytmów i struktur danych napisanych w H# (z testami `#[test]`), zorganizowanych
w kategorie wzorowane na TheAlgorithms/Rust. Testy uruchamiasz przez `bit test` (konfiguracja w `Bit.hk`) lub
pojedynczo `h# test src/sorting/bubble_sort.h#`. Każdy plik jest samodzielny i zawiera własne testy.

## License

MIT — see [LICENSE](LICENSE).
