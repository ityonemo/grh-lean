# Building toward the Lean GRH statements in 2b4m

**The deliverable is what gets BUILT in `std`, plus an honest list of what is still missing.**
Unlike `examples/music-of-primes` — which audits a given argument top-down with holes — this
works BOTTOM-UP: the statements are given, the path to them is ours, and the path is the point.

That matches the project's standing rule (`agents/2b4m-cheatsheet.md`): bottom-up when the
statement is given, top-down when it is yours to invent. Here the five statements are fixed by
`grh/src/Statements.lean`; every layer beneath them is a design decision we have to make.

## The target

Sixteen lines, five theorems, every term Mathlib's:

```lean
def DirichletLZerosOnLine : Prop :=
  ∀ (N : ℕ) [NeZero N] (χ : DirichletCharacter ℂ N) (s : ℂ),
    0 < s.re → s.re < 1 → DirichletCharacter.LFunction χ s = 0 → s.re = 1 / 2
```

The ~300,000-line PROOF beneath it (Shimura varieties, Galois representations, p-adic Hodge
theory, Kisin modules, Siegel–Weil) is out of reach and is not the question. The question is
what `std` needs in order to say this at all, and then to say it meaningfully.

## Method

One layer at a time, each landing in `std/` properly — strictly checked, `--library` clean, with
the facts a consumer would want rather than the minimum to typecheck. A layer that cannot be
built honestly gets recorded in `GAPS.md` as a DESIGN question rather than axiomatized into
existence.

`attempt-statement.b4m` is the probe that establishes the shape: with `DirichletCharacter` and
`lFunction` left opaque, the statement CHECKS. So 2b4m can express the proposition; everything
missing is vocabulary. That bounds the problem usefully.

## Order of work, and why

1. **Infinite sums and convergence** — everything analytic rests on it, and `std/sequence.b4m`
   folds only a finite range. This was the first real design question, not the easiest step.
   **Convergence and the limit are now built** (`std/real/sequence.b4m`); the infinite SUM still
   needs them plus a notion of partial-sum convergence.
2. **Functions between two sorts** — **DONE.** `std/function.b4m` is a two-sorted theory, so a
   homomorphism (ℤ/N)ˣ → ℂˣ is an ordinary function.
3. **Dirichlet characters**, now unblocked by 2.
4. **The L-series**, given 1 and 3.
5. **Analytic continuation** — Mathlib's `LFunction` IS the continuation, so the statement is
   about the continued function, not the series. Expected to be the hardest.

Before going further on any of these: ℝ needs a constant TWO and halving, and `abs` needs the
TRIANGLE INEQUALITY. Limit UNIQUENESS blocks on all three, and every ε/2 argument will too.

## Landed so far

- `std/field.b4m` gained `div` (`79e4160`), a definition block, because `s.re = 1/2` needs it
  and every field in the tower had `recip` and no `div`.
- `std/real/abs.b4m` — absolute value, needed to state any ε–N condition.
- `std/real/sequence.b4m` — real sequences, the ε–N `convergesTo`/`converges`, and a guarded
  `lim`. Uniqueness of the limit is owed, not shown; `GAPS.md` says exactly what it needs.
- `std/function.b4m` became genuinely two-sorted, which closed the cross-sort-function gap.
