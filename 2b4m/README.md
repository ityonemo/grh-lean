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

1. **Infinite sums and convergence** — **DONE.** Everything analytic rests on it, and it was
   the first real design question rather than the easiest step. The limit layer
   (`std/real/sequence/limit.b4m`) has the ε–N condition, uniqueness, the algebra, order, the
   squeeze theorem, monotone convergence, Cauchy and subsequences; a series
   (`std/real/sequence/series.b4m`) is the limit of its partial sums, with the comparison test
   and absolute convergence in `series/convergence.b4m` and the geometric series in
   `series/geometric.b4m`.
2. **Functions between two sorts** — **DONE.** `std/function.b4m` is a PRIMITIVE two-sorted
   theory — `Fn` is a sort, so `apply` is total — and a homomorphism (ℤ/N)ˣ → ℂˣ is an ordinary
   function.
3. **Dirichlet characters** — **DONE.** `std/theories/dirichlet/character.b4m`: χ is a
   homomorphism (ℤ/N)ˣ → ℂˣ, three axioms, and eight theorems that transfer from
   `std/group/homomorphism.b4m` because both ends were already group-modelled.
4. **The L-series** — **DONE.** `std/theories/dirichlet/lseries.b4m` defines it from χ
   extended by zero (`std/theories/dirichlet/extended.b4m`) and n^s
   (`std/{real,complex}/exp.b4m`) over the complex series layer
   (`std/complex/sequence/series.b4m`), and `theLSeriesConvergesAboveTheCriticalLine` proves
   it converges for Re(s) > 1. `sum` stays guarded by `summable` because the series diverges
   below the line.
5. **Analytic continuation** — Mathlib's `LFunction` IS the continuation, so the statement is
   about the continued function, not the series. Expected to be the hardest.

The ε-toolkit those all depend on is in place: ℝ has TWO, `div` and halving, `abs` has the
triangle inequality in both the additive and the midpoint form, and ℕ has `max` to fuse two
thresholds. Limit uniqueness needed every one of them, which is why it came first.

With 1-4 done, analytic continuation (5) is the open design question and the likely stopping
point.

## Landed so far

- `std/field.b4m` gained `div` (`79e4160`), a definition block, because `s.re = 1/2` needs it
  and every field in the tower had `recip` and no `div`.
- `std/real/abs.b4m` — absolute value, needed to state any ε–N condition.
- `std/real/sequence.b4m` — the real-sequence SORT, modelling the abstract
  `std/function/sequence.b4m` (a sequence IS a function from ℕ), with its builders DERIVED from
  the spec construction rather than assumed.
- `std/real/sequence/limit.b4m` — 24 theorems: the ε–N `convergesTo`/`converges`, the guarded
  `lim`, uniqueness, the algebra, order, squeeze, boundedness, monotone convergence, Cauchy,
  subsequences.
- `std/real/sequence/series.b4m` and `series/convergence.b4m` — `Series` as its own sort with
  the sequence corpus lifted through a model, `summableTo`/`summable`/guarded `sum`, uniqueness
  of the total, the comparison test, the series sum and negation rules, and absolute
  convergence.
- `std/real/sequence/series/geometric.b4m` — the closed form for every ratio, and the powers of
  a sub-unit ratio converging to zero with existence derived.
- the ε/2 toolkit on ℝ (TWO, `div`, halving), `absIsPositiveOnNonzero` at the ordered-ring
  layer, and `max`/`min` with 20 facts across ℕ, ℤ, ℚ, ℝ, ordered ring and ordered field —
  all of which limit uniqueness turned out to need.
- `std/function.b4m` was re-rooted on a PRIMITIVE `Fn`, which closed the cross-sort-function
  gap and removed the relational carving predicate every caller used to mention.
- `std/complex/units.b4m` — ℂˣ as a guarded group model, 7 theorems. The three closure facts it
  nominates need only the FIELD axioms, so none of it touches an order, which is why
  `std/field/units.b4m` (built on an ORDERED field) could not serve.
- `std/theories/dirichlet/character.b4m` — a Dirichlet character mod N, the first file under
  `std/theories/`. Three axioms and eight theorems, all transferred.
- `std/integer/mod-n-units.b4m` — `isUnit(cls(k)) iff gcd(k, N) = 1`, the criterion that decides
  unit-hood from an integer. Seven theorems, ZERO new axioms: both directions run through
  Bézout, which `std/integer/divides.b4m` already proves.
- **the analytic layer was RESTRUCTURED onto three abstract theories**, each modelled by ℝ and
  ℂ rather than transliterated: `std/real/metric.b4m` (a metric space — uniqueness, Cauchy,
  the `lim` facts), `std/function/sequence/series.b4m` (a series is the limit of its partial
  sums, over any carrier with `add`), and `std/function/sequence/series/normed.b4m` (`abs` and
  the finite triangle inequality). The split was measured by which proofs touch the values'
  order or arithmetic — see GAPS.md.
- `std/complex/sequence.b4m`, `std/complex/sequence/limit.b4m`, `std/complex/sequence/series.b4m`
  — ℂ's analytic layer, almost entirely one-line transfers through those models.
- `std/real/sequence/limit.b4m` gained `aCauchySequenceConverges` — ℝ's completeness in
  sequential form, from ONE instantiation of the least-upper-bound axiom. Seven supporting
  lemmas, no new axioms.
- `std/theories/dirichlet/extended.b4m` — χ extended by zero off the units, which is what an
  L-series sums over.
- `std/real/exp.b4m` — the real exponential and natural logarithm. `exp` is CONSTRUCTED as the
  total of its series (`std/real/exp-series.b4m`), so `expZero`/`expAdd`/`expIsPositive`/
  `logOfExp`/`expOfLog` are theorems rather than axioms, and `log` is an implicit definition
  with both determinacy obligations discharged. One axiom remains,
  `definitionOfTheAnalyticPower`, which genuinely defines `pow`. Continuity everywhere and
  surjectivity onto the positives are in `std/real/exp-continuity.b4m` — and they are what the
  growth keystone `1 + x <= exp(x)` is needed for, which the three identities alone cannot
  reach (every a^x with a > 0, a != 1 satisfies them).
- `std/complex/exp.b4m` — e^z = e^(re z)·cis(im z) as a `define` (no axiom), and x^s = e^(s·log x)
  guarded on a positive real base. Nine theorems, ONE axiom.
- **the p-series** — `std/real/sequence/series/p-series.b4m` proves Σ 1/n^k summable for k > 1
  by Cauchy condensation, built bottom-up over ℕ powers, nonincreasing series and the
  condensation test in `series/convergence.b4m`. Block starts are defined by RECURSION
  (`blockStart(n+1) = blockStart(n) + 2^n`) rather than as 2^n - 1, because `sub` on ℕ is
  guarded and `monus` carries no additive-cancellation fact.
- **|χ| = 1** — `std/theories/dirichlet/character.b4m`'s
  `theModulusOfACharacterValueIsOne`, reached without the group's cardinality: every unit of
  ℤ_n has FINITE multiplicative order (`std/integer/mod-n-units-order.b4m`, by pigeonhole on
  its powers against the units listing `std/integer/mod-n-listing.b4m` already provides), and
  `aPositiveRootOfUnityIsOne` takes any positive exponent rather than |G|. This avoids
  `anElementToTheGroupsLengthIsTheIdentity`, whose coset-and-group listing hypotheses would
  have been their own build.
- `std/complex/sequence/series.b4m` gained `aComplexSeriesWithSummableMagnitudesIsSummable` —
  the comparison bridge, taking a REAL series whose terms are the moduli, since convergence
  tests need an order on the values and ℂ has none.
- `std/theories/dirichlet/lseries.b4m` — the L-series and its convergence for Re(s) > 1.
