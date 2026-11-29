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
   **Convergence, the limit, and its UNIQUENESS are now built** (`std/real/limit.b4m`); the
   infinite SUM still needs them plus a notion of partial-sum convergence.
2. **Functions between two sorts** — **DONE.** `std/function.b4m` is a two-sorted theory, so a
   homomorphism (ℤ/N)ˣ → ℂˣ is an ordinary function.
3. **Dirichlet characters**, now unblocked by 2.
4. **The L-series**, given 1 and 3.
5. **Analytic continuation** — Mathlib's `LFunction` IS the continuation, so the statement is
   about the continued function, not the series. Expected to be the hardest.

The ε-toolkit those all depend on is in place: ℝ has TWO, `div` and halving, `abs` has the
triangle inequality in both the additive and the midpoint form, and ℕ has `max` to fuse two
thresholds. Limit uniqueness needed every one of them, which is why it came first.

## Landed so far

- `std/field.b4m` gained `div` (`79e4160`), a definition block, because `s.re = 1/2` needs it
  and every field in the tower had `recip` and no `div`.
- `std/real/abs.b4m` — absolute value, needed to state any ε–N condition.
- `std/real/sequence.b4m` — the real-sequence SORT, and `std/real/limit.b4m` — the ε–N
  `convergesTo`/`converges`, the guarded `lim`, and UNIQUENESS of the limit, proved.
- the ε/2 toolkit on ℝ (TWO, `div`, halving), `absIsPositiveOnNonzero` at the ordered-ring
  layer, and `max`/`min` with 20 facts across ℕ, ℤ, ℚ, ℝ, ordered ring and ordered field —
  all of which limit uniqueness turned out to need.
- `std/function.b4m` became genuinely two-sorted, which closed the cross-sort-function gap.
