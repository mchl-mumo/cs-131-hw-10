# CS 131 HW 10: Propositions as Types, Programs as Proofs

The assignment itself (what to prove, and why) is on the course site:
**https://www.cs.hmc.edu/~bang/cs131/assignments/hw10/**

This README only covers the mechanics.

## Files

- `HW10.hs`: the **only file you edit**. Replace each typed hole (`_`) in Parts 1–3 with a real proof. Part 4 is
  optional and starts out commented out. Don't change any type signature or provided definition.
- `run-tests`: checks your work.
- `test/`: the sanity checks that `run-tests` runs. Don't edit them.

## Exploring in GHCi

From the top of the repo, on the course server:

```
ghci -fdefer-typed-holes HW10.hs
```

GHC reports the type expected at each hole and the variables you have available. After each change, use `:reload`.
Deferred holes are a development aid only. They don't count as proofs.

## Checking your work

```
./run-tests
```

It runs three checks:

1. The strict check from the assignment page, `ghc -fno-code -fno-defer-typed-holes -Werror=incomplete-patterns HW10.hs`.
   It lists any function that still has a hole or a type error.
2. A scan for forbidden shortcuts such as `undefined`, `error`, and `admit`.
3. A few sanity checks that run your proofs on ordinary values.

The strict check is the one that matters. A proof is correct when it type-checks and uses only legitimate proof
steps.

## Submitting

```
./run-tests > testing.log
```

On Gradescope, paste the entire contents of `testing.log`, upload `HW10.hs`, and answer the short questions. Commit and
push your work to your repo as well.
