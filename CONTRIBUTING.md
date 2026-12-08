# Contributing

Thanks for adding to Algorithms-in-H-Sharp! This is a learning-oriented collection: clarity beats cleverness.

## Checklist

- [ ] One algorithm (or a closely related family) per file under `src/<category>/<snake_case>.h#`
- [ ] First line is a `;;` comment: *what it does* — then complexity and any preconditions
- [ ] `using "2026"` or `"using 2027"` and `use "std -> test" from "test"` at the top
- [ ] File is self-contained (no `mod`, no other files of this repository)
- [ ] Public API is `pub fn`; helpers stay private
- [ ] At least two `#[test]` functions: typical behaviour **and** edge cases
- [ ] `scripts/run-tests.sh <your-file>` passes
- [ ] `scripts/gen-directory.sh` re-run and `DIRECTORY.md` committed

## Style

- 4-space indentation, `snake_case` for functions and variables, `PascalCase` for `struct` / `enum`
- Explicit types on `let` bindings: `let mut i: int = 0`
- Prefer `while` loops when the index is manipulated, `for x in arr` when it is only read
- No external dependencies besides `std -> test`
- Document non-obvious H# behaviour next to the code (see the conventions in the README)

## Do not

- Do not use `println`/`write` output as a substitute for tests
- Do not rely on array/struct copy semantics — they are references in H#
- Do not put `{` or `}` in string literals (interpolation); build them with `str_from_byte`
- Do not leave `assert_true(... || true)`-style assertions that cannot fail

## Running everything

```bash
bit test                 # all tests
bit test graph           # one category
scripts/gen-directory.sh --check   # verifies DIRECTORY.md (also run by CI)
```
