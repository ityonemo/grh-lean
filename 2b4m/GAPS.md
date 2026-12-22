# What `std` needs for the Lean GRH statements

Two parts. Part 1 is what `std` needs, measured against the Lean statements: the design questions and the layers built
for them. Part 2 (the end of the file) is the phase-2 worklist: the Mathlib items the breakup placeholders stand for.

Measured against `grh/src/Statements.lean`. LIBRARY means buildable in `std` as it stands;
DESIGN means a 2b4m question has to be answered first.

## Established by probing, not guessed

**The statement is EXPRESSIBLE.** `attempt-statement.b4m` writes `DirichletLZerosOnLine` with
`DirichletCharacter` and `lFunction` left opaque, and it checks. So nothing about 2b4m's logic
blocks the proposition — every obstacle is vocabulary. That bounds the problem.

**ℝ already has completeness** (`std/real.b4m:111`), a least-upper-bound axiom taking the set as
a predicate argument. That is the hardest foundation for any limit notion, and it is in place.

**`foldUpTo` is finite** (`std/function/sequence.b4m`): it recurses on the upper bound `k`, so
`foldUpTo(s, k)` is the first k terms. Nothing in `std` takes a limit.

| # | Needed | Lean uses | Kind | Status |
|---|---|---|---|---|
| 0 | `div` on a field | `/` | LIBRARY | **DONE** `79e4160` — every field had `recip`, none had `div` |
| 1 | `s.re` | `Complex.re` | LIBRARY | **present** — `std/complex.b4m:143` |
| 1b | `abs` on ℝ | `abs` | LIBRARY | **DONE** `bb6cf25` — absent; the ε–N condition needs it |
| 2 | Limit of a sequence | `Filter.Tendsto` | **DESIGN** | **DONE** — `std/real/sequence/limit.b4m`: ε–N `convergesTo`, `converges`, guarded `lim`, UNIQUENESS, the algebra, order, squeeze, monotone convergence, Cauchy and subsequences |
| 3 | Infinite sum | `tsum`, `Summable` | **DESIGN** | **DONE** — `std/real/sequence/series.b4m`: `Series` as its own sort, `summableTo`/`summable`/guarded `sum`. `series/convergence.b4m` has the comparison test, the sum and negation rules, and absolute convergence; `series/geometric.b4m` the geometric series |
| 4 | Functions between TWO sorts | Lean's `→` | **DESIGN** | **DONE** — `std/function.b4m` is a PRIMITIVE two-sorted theory: `Fn` is a sort, `apply` total, `Left`/`Right` independent, so (ℤ/N)ˣ → ℂˣ is an ordinary function |
| 5 | Dirichlet character | `DirichletCharacter ℂ N` | LIBRARY | **DONE** — `std/theories/dirichlet/character.b4m`: χ a homomorphism (ℤ/N)ˣ → ℂˣ, three axioms, eight theorems transferred from `std/group/homomorphism.b4m` |
| 6 | L-series | `LFunction` | LIBRARY | **DONE** (one modulus, Re s > 1) — `std/theories/dirichlet/lseries.b4m`: `lSeries`, guarded `lFunction`, `theLSeriesConvergesAboveTheCriticalLine`, `theLSeriesIsSummableAboveTheCriticalLine`, `theLSeriesSumsToTheLFunction`; built from `extended.b4m` (χ extended by zero), `std/{real,complex}/exp.b4m` (n^s) and `std/complex/sequence/series.b4m`. Every modulus at once is open (Part 2 `DirichletCharacter`) |
| 7 | Analytic continuation | `LFunction` IS the continuation | **DESIGN** | open — no `std/theories/dirichlet/lfunction.b4m`; `lFunction` in `lseries.b4m` stops at Re s > 1; the `mathlib.b4m` placeholder `lFunction` is the continued function (Part 2) |
| 8 | `riemannZeta` | `riemannZeta` | LIBRARY | open — no `std/complex/zeta.b4m`; needs 7 (Part 2 `riemannZeta`, `zetaZerosAreSymmetric`) |
| 9 | Character primitivity | `IsPrimitive` | LIBRARY | open — `std/theories/dirichlet/character.b4m` has the kernel (`inKernelOfCharacter`) at one modulus but no `isPrimitive`, `isPrincipal`, `changeLevel` or `inverseCharacter` (Part 2) |
| 9b | Analytic order, log-derivative, residue | `analyticOrderNatAt`, `logDeriv`, tendsto at a punctured neighbourhood | LIBRARY | open — `std/complex/exp/derivative.b4m` is the derivative of exp only; no general complex derivative (Part 2 `analyticOrderAt`, `logDerivative`, `hasResidue`) |
| 9c | Number fields, places, ideals | `NumberField`, `FinitePlace`, `𝓞 F` | LIBRARY | open — no `std/field/number-field.b4m` (Part 2 `mathlib-dataexist.b4m` and `mathlib-lib.b4m` tables) |
| 9d | Legendre symbol, von Mangoldt | `legendreSym`, `vonMangoldt` | LIBRARY | open — `std/primes.b4m` has primes and classes only (Part 2) |
| 9e | Complex matrices, ordered by `PosSemidef` | `Matrix`, `det`, `‖·‖` | LIBRARY | open — no `std/matrix` (Part 2) |
| 9f | p-adic numbers, `PadicAlgCl` | `ℚ_[p]`, `ℂ_[p]` | LIBRARY | open — no `std/padic.b4m` (Part 2) |
| 9g | Linear independence of a family | `LinearIndependent` | LIBRARY | open — `std/ring/module.b4m` has modules, no `isLinearlyIndependent` (Part 2) |

## The open design questions, stated precisely

**2 — what is a limit, in a language with no totalizing functions? DECIDED, and built.**
The guarded-`oper` route won: `std/real/sequence.b4m` declares
`oper lim(s: Seq) => Real requires converges(s)`, with `convergesTo` the ε–N condition and
`converges` its existential closure. The relational alternative (`isLimit(s, L)`) was rejected
because the gcd precedent does not transfer: a total `gcd` would have to INVENT `gcd(0, 0)`,
whereas a limit invents nothing — where the guard holds the value genuinely exists. So this is
the `recip`/`sqrt`/`div` shape, not the `family-gcd` shape.

Two theorems make it usable: `pastSomeIndexEveryEntryIsNearTheLimit` (unfolds the ε–N condition
at `lim(s)`, which is the form a proof consumes) and `aSequenceWithALimitConverges` (exhibiting
a candidate discharges the guard, which is the only way in).

**UNIQUENESS IS PROVED** (`std/real/sequence/limit.b4m`, `aConvergentSequenceHasOneLimit`), so `lim`
names a description rather than a choice. The argument is the standard one: if two limits
differed, the distance between them would be positive, so each could be beaten by half of it
past some index, and the triangle inequality through a single entry past BOTH indices forces
that distance strictly below itself.

Closing it required four things ℝ did not have, all built first — which is why this was worth
doing before anything analytic leaned on `lim`:
  - the TRIANGLE INEQUALITY, and then `triangleInequalityThroughAMidpoint`, its `sub` form
  - a constant TWO, `div`, and the ε/2 toolkit (`halfOfAPositiveIsPositive`,
    `twoHalvesMakeAWhole`)
  - `absIsPositiveOnNonzero` — a nonzero difference has room to halve. Proved at
    `std/ring/order.b4m` (pure order + additive), transferred to ℝ
  - `max` on ℕ, to fuse the two thresholds into one index. This is what motivated building
    `max`/`min` across the whole tower

**4 — a cross-sort function. CLOSED.** `std/function.b4m` is a PRIMITIVE two-sorted theory:
`Fn` is a sort, so `apply` is total, and `Left`/`Right` are independent — a map between two
different sorts is an ordinary function, with `injective`/`surjective`/`invertible` stated over
`apply`. `functionFromSpec` is the only way to produce one. `std/function/homogeneous.b4m` is
the single-sorted specialization and holds `compose`/`identityFn`/`inverse`, which need
`Left = Right` to type — composition is not expressible at two sorts, since `apply(f, a)` yields
a `Right` where `apply(g, ·)` wants a `Left`.

**3 — what is an infinite sum? DECIDED, and built.** A series is the LIMIT OF ITS PARTIAL SUMS,
and that composition is the whole definition — `sumUpTo` folds, `limit.b4m` converges, and
`summableTo(s, total)` says the partial-sum sequence converges there. `sum` is GUARDED by
`summable`, the same relational/guarded pairing as `convergesTo`/`lim`: a divergent series has
no total, so a total `sum` would have to invent one.

`Series` IS ITS OWN SORT, modelling `std/real/sequence.b4m`. The separation keeps a term
sequence and a partial-sum sequence from being interchangeable, which matters because both are
live in every file above. It costs nothing: the sequence theory's pointwise builders are
THEOREMS, so `SeriesIsASequence` lifts them onto `Series` one line each and a lifted builder
yields a `Series` directly.

**7 — analytic continuation.** Mathlib's `LFunction` is not the Dirichlet series; it is its
continuation to ℂ minus a pole. So `DirichletLZerosOnLine` quantifies over a function that
agrees with the series only on `re s > 1`. Stating that needs a notion of "the unique analytic
function agreeing with f on a region", which needs analyticity, which needs limits. **This is
where the exercise most likely stops, and saying so precisely is the valuable outcome.**

## As built

- **#2 limits — COMPLETE.** `std/real/sequence.b4m` is the ℕ-indexed sequence SORT alone
  (separate from any fold, so one sequence can carry several). `std/real/sequence/limit.b4m` is
  the theory, at 24 theorems: the ε–N `convergesTo`, `converges`, guarded `lim`, uniqueness and
  `theLimitIsTheValueConvergedTo`; the algebra (sum, product, negation, each in a hypothesis and
  a builder-unpacking form); order in both directions; the squeeze theorem; boundedness via two
  running-maximum folds; monotone convergence (the one result needing ℝ's COMPLETENESS);
  `aConvergentSequenceIsCauchy`; and subsequences along a strictly increasing index map.
- **#3 infinite sums — COMPLETE for the core.** `std/real/sequence/series.b4m`: `Series` as its
  own sort with the sequence corpus lifted, the `sumUpTo` fold modelling the abstract
  `foldUpTo` at `combine = add`, `summableTo`/`summable`/guarded `sum`, and uniqueness of the
  total. `series/convergence.b4m` adds the comparison test, the series sum and negation rules,
  and absolute convergence. Ten theorems there, resting on the limit layer rather than on fresh
  ε reasoning.
- **the GEOMETRIC SERIES** — `series/geometric.b4m`. The closed form
  `(1 - r)·sumUpTo(k) = 1 - rᵏ` holds for EVERY ratio (induction on k), and for `0 <= r <= 1`
  with `r != 1` the powers provably CONVERGE TO ZERO — existence derived, not assumed. The
  remaining assembly (`sumUpTo -> 1/(1-r)` as a summability statement) is dividing the closed
  form by `(1-r)` and taking limits.
- **#5 Dirichlet characters — COMPLETE.** `std/theories/dirichlet/character.b4m`, the first
  file under `std/theories/` (the area for named theories, as distinct from the object layer).
  Three axioms — multiplicativity, nonvanishing, the kernel's definition — and eight theorems,
  every one a one-liner through a guarded model of `std/group/homomorphism.b4m`: χ(1) = 1,
  χ(u⁻¹) = χ(u)⁻¹, the kernel as a normal subgroup, and injectivity from a trivial kernel. Both
  ends of the map were already group-modelled, so the layer cost nothing but the definition.
- **#0 `div`** — `std/field.b4m` (`79e4160`), a definition block with `divByItselfIsOne` and
  `divByOneIsItself`. Additive for the four models over `field`: a model maps what it uses.
- **#1b `abs`** — `std/real/abs.b4m` (`bb6cf25`), a two-arm definition block, four theorems. It
  owes NOTHING: its conditions are literal complements, so `consistency: _` discharges by the
  propositional route and `totality:` autodetects. Total and correctly so.

## What building these layers taught

**The `recip`/`gcd` distinction decided #2.** `std/integer/family-gcd.b4m` went RELATIONAL
because a total `gcd` must invent `gcd(0, 0)` — the problem was TOTALIZATION, not partiality. A
limit is the other shape: `oper lim(s) => Real requires converges(s)` invents nothing, because
where the guard holds the value genuinely exists. So #2 is a guarded `oper`, like `recip` and
`sqrt`, and the relational route was not the precedent it first appeared to be. (Its UNIQUENESS
is a separate matter, and is still owed — see the debt above.)

**ℝ's order has no asymmetry axiom** — irreflexivity, transitivity and trichotomy only. Derive
it at the instance needed.

**ℝ had no TWO and no halving** — found while trying to prove limit uniqueness, since the ε/2
move every such argument makes was unavailable. Built, along with the rest of the toolkit above.

**`polynomial`'s admit gate was inconsistent with its own completion, and is FIXED.** A goal
built purely from `sub` (`sub(sub(m, ep), m) = neg(ep)`) was refused as having "no add/mul
structure", while padding either side with a vacuous `ZERO +` made the same identity pass —
a workaround that had spread to three sites. `readPolyOps` recorded `sub` but only a literal
`add`/`mul` set its admit flags, even though `completePolyOps` ALREADY supplies the missing
`add` for exactly that case. `sub` now counts toward the gate; `neg` alone still does not,
since `neg(e) = neg(k)` is congruence rather than ring algebra.

**`polynomial` resolves its ring lemmas by BARE name in the NAMED THEORY's namespace**, and
expects `definitionOfSubtraction`. ℤ declared that; ℚ and ℝ spelled the same axiom
`subDefinition`, so no `polynomial(real)` or `polynomial(rational)` goal could expand a `sub` —
a silent trap, since the 20 existing uses happened not to mention one. The corpus now uses one
name, and `definitionOfX` is the convention for a definitional axiom throughout.

**`tautology` cannot substitute an equation into another atom.** `abs(a) = neg(a)` beside
`less_than(abs(a), ZERO)` leaves both independent, and its countermodel says so explicitly. An
arm-by-arm `common_conclusion` with an explicit `rewrite` per arm is the shape that works. This
will recur throughout any ε–N reasoning.

**A MODEL RETYPES A TRANSFERRED PROOF, NOT A LOCAL STATEMENT.** This decided three designs. A
file wanting to write statements in its own vocabulary must DECLARE its sort and model the
generic theory, not alias the generic sort: `at(s, i)` with `s: function.Fn` is a sort error
however the model maps `Left`. What DOES cross is a theorem — which is why `Series` costs
nothing to separate from `Seq`, and why the sequence theory's pointwise builders lift onto it
one line each. A schema argument does not cross either: instantiate the LOCAL schema, which the
model discharges into the generic one.

**`--library` TREATS A `model` AS THE FIRST PROOF.** Every axiom and `intheory` must precede it,
which bit five times across this work. The diagnostic says "theorem/lemma/model" but reads as
being about theorems.

**A BUILDER CAN USUALLY BE DERIVED, NOT ASSUMED.** Five existence axioms became theorems once
the generic `functionFromSpec` was reachable: each spec `\i v. v = <expr>` picks exactly one
value per index, so the spec construction realizes it. `std/real/sequence.b4m` went from 6
axioms to 2 this way. Worth checking before writing `axiom ...Exists`.

**A WRONG PROOF CAN TYPECHECK ITS WAY A LONG WAY.** Bounding a nonnegative series' partial sums
by its total via `aLimitRespectsALowerBound` needs `sumUpTo(s, k)` to bound EVERY entry of the
partial-sum sequence — false for entries before `k`. The statement was well-formed and only an
inner step failed, so the checker could not flag the error as such. The fact actually needed was
a SUP property (`theLimitOfANondecreasingSequenceDominatesEveryEntry`), which was simply absent.

**ℝ's ORDER-MEETS-ARITHMETIC SURFACE WAS THIN.** Nine facts turned up missing while building
these layers, each verified absent first: `beatenByEveryPositiveMeansNonpositive`,
`aNonpositiveDifferenceMeansAtMost`, `aPositiveDifferenceMeansGreater`,
`lessOrEqualPlusLessThanAdds`, `negationFlipsAtMost`, `negationFlipsLessThan`,
`lessOrEqualSubRight`, `lessThanSubRight`, `subtractingAPositiveDecreases`,
`addingANonnegativeDoesNotDecrease`, `aPositiveIsNonzero`,
`aPositiveQuotientOfPositivesIsPositive`. Expect to pay this per new analytic layer.

**A SUBSEQUENCE ARGUMENT CAN REPLACE A MONOTONICITY ONE.** `rⁿ -> 0` looked like it needed power
monotonicity plus a nonincreasing-convergence theorem, neither of which existed. It does not:
`succ` is a strictly increasing INDEX MAP, so the shifted sequence is a SUBSEQUENCE and inherits
the limit, while being the pointwise product with the constant `r` it also converges to `L·r` —
forcing `L = L·r` and hence `L = 0`. The user suspected a shortcut existed before I did.

Both of the "missing" pieces turned out cheap when built anyway, and are now in the limit layer:
`aBoundedNonincreasingSequenceConverges` is FREE from the negation rule (negate, apply monotone
convergence, negate back), and `thePowersOfASubUnitAreNonincreasing` needs no induction at all —
`r^(k+1) = r^k·r <= r^k·1 = r^k` is one multiplication by a nonnegative.

**A character is cheap because BOTH ENDS were already groups.** `std/integer/mod-n.b4m` proved
U(n) a group through `UnitsGroup`, and `std/complex/units.b4m` proved ℂˣ one through
`CStarIsGroup`. A Dirichlet character is then a homomorphism between two things the corpus
already understands, and the whole of #5 is three axioms plus two model blocks. The work was
done in the object layer, before the named theory was reached.

**A model maps SYMBOLS, so a theory of MANY maps cannot be a sort of maps.**
`std/group/homomorphism.b4m` fixes a single `phi`, and the character theory had to do the same:
`evaluate(chi, u)` with a `Character` sort has the wrong ARITY to interpret a one-argument
`phi`, and no projection recovers it (`@`-projection discharges axioms, not symbol maps). A
fixed-`chi0` detour with a shim `oper` does check — probed, both theorems transferred — but the
shim is per-character and nothing generalizes back over a `const`, since a `const` is one
element. So the file fixes one `oper chi`, and several characters mean several `oper`s with the
file modelled once each.

**A definition block's clause has no name a model `<-` can take.** `inKernelOfCharacter` started
as a definition block, which is the style rule's preference, and the model could not discharge
`homomorphism.definitionOfKernelMembership` against it. An opaque `pred` with a named axiom is
what a MODEL SOURCE'S counterpart needs — the same shape `homomorphism.b4m` itself uses for
`inKernel`, and for the same reason.

**The coprimality bridge cost ZERO axioms, because `divides.b4m` had already done it.**
`isUnit(cls(k)) iff gcd(k, N) = 1` looks like number theory to prove; it is translation.
Bézout (`gcdIsCombination`), the unit-divisor characterization of coprimality
(`gcdOneImpliesUnitDivisors` / `unitDivisorsImplyGcdOne`) and the quotient's congruence
criterion (`clsCongruent`) were all in place, so the file composes them in both directions and
assumes nothing. The one thing it had to BUILD was the k = 0 edge `gcdIsCombination`'s
`a != ZERO` guard excludes — two lemmas, `mod(0, n) = 0` and `gcd(0, n) = n`, the second by a
single Euclidean step. Searching the existing surface before writing was worth more than any
proof technique here.

**n^s needed TWO new layers, and `cexp` cost nothing.** A Dirichlet series wants a complex
power, and ℂ had only `power(z, n)` for a NATURAL n. The chain is real `exp`/`log`, then
complex `exp`, then the power. Real `exp` is five axioms — exp(0) = 1, the addition law, strict
positivity, and the two round trips with `log` — the same adjoin-and-pin shape `trig.b4m` and
`sqrt.b4m` use. The complex exponential is then a `define`: e^z = e^(re z)·cis(im z) is Euler's
formula taken as the DEFINITION, so it adds NO axiom and its addition law follows from the real
one plus `cisAdd`. Only the power itself is axiomatic: x^s = e^(s·log x), ONE axiom.

**`pow` is guarded on a POSITIVE REAL base, and that is the honest domain.** A general z^s
needs a branch of the complex logarithm, and no branch is canonical — a total `pow` on all of
ℂ would invent a choice, which is exactly what the no-totalization rule forbids. On the
positive reals `log x` is the real logarithm and the value is unambiguous, and n^s for a
positive integer n is the case a Dirichlet series needs. `polar.power(z, n)` stays the separate
natural-exponent recursion; proving the two agree needs an induction neither file carries yet.

**Three `std/real/exp.b4m` theorems take a CONCLUSION GUARD as an explicit antecedent** — the
`sqrtMulNonneg` idiom. `log(xy)` in a conclusion is elaborated in the PARENT block, outside the
`assume` that would prove `xy > 0`, so the guard has to lead. A caller discharges it from
`x > 0` and `y > 0` with `positiveProduct`.

## The analytic layer, restructured (2026-12-01/02)

Everything above #6 is now built on THREE abstract theories, each modelled by both carriers
rather than transliterated per sort. The split was MEASURED, not guessed — by counting which
theorems' proofs touch the values' order or arithmetic:

```
std/real/metric.b4m          dist(a,b) => Real + 3 axioms; Seq, convergesTo, converges, lim, isCauchy
                             -> 7 theorems: uniqueness, Cauchy, `lim` facts, constant sequences
    ^ model                                        ^ model
std/real/sequence/limit.b4m                  std/complex/sequence/limit.b4m
  + order facts (monotone, squeeze, bounded)   (nothing order-specific exists for C)
  + arithmetic (sum, product, negation)

std/function/sequence/series.b4m   a series is the limit of its partial sums, any Value with `add`
                             -> 8 theorems; takes `convergesTo` as a PRIMITIVE and
                                `limitsAreUnique` as an OBLIGATION, so it carries no metric
    ^ model                                        ^ model
std/real/sequence/series.b4m (-281 lines)    std/complex/sequence/series.b4m (7 one-liners)

std/real/normed-series.b4m         + abs(v) => Real, the triangle inequality
                             -> the FINITE triangle inequality |sum_k| <= sum|.|_k, by induction
```

**Why `limit.b4m` could not itself be the source**, which is the structural lesson: it lets ONE
sort play two roles — the sequence's values AND epsilon (`forall a: Real` beside
`forall ep: Real`). A model maps a symbol once, so `Real: Complex` moves both and the epsilon
comparisons land on ℂ, which has no order. The metric layer separates them: `Point` is mapped,
`Real` is fixed. Measured error before the split:

    'less_than' is not mapped by the model: it still takes 'Real', the model's SOURCE sort,
    while the proof is in 'Complex'

**R's CAUCHY-COMPLETENESS is proved** (`aCauchySequenceConverges`), and the route is far cheaper
than this file previously claimed. The old note said it needed Bolzano–Weierstrass — a bounded
Cauchy sequence has a convergent SUBSEQUENCE — hence a recursively-built index map, which
`indexMapFromSpec` cannot produce. In fact ONE instantiation of `real.completeness` at the
predicate "x is eventually strictly below every entry" suffices: its sup IS the limit, and the
Cauchy condition is what makes it so. Seven supporting lemmas, no new axioms, no holes.

**What absolute convergence still needs:** `|S_j - S_i| <= T_j - T_i`, a tail-sum bound wanting a
second induction (on the gap `j - i`, not the index). Then it rests on `cauchySequencesConverge`
as a carrier obligation — a COMPLETENESS property, so it cannot live in the metric layer; ℝ
discharges it from the above, ℂ will from ℝ's via components.

## #10 abstract integral theory, #11 measure-theoretic constructs — THE LAST PREREQUISITE PHASE

User direction 2026-12-05. Both unbuilt; full write-up of #10 in `ABSTRACT-INTEGRAL-PLAN.md`
at the repo root.

**NOTHING ON THE CURRENT CRITICAL PATH IS BLOCKED ON EITHER.** Measured, not assumed:
`std/theories/dirichlet/lseries.b4m` imports no integral at all — L-series convergence is pure
series machinery. These are scheduled LAST among the prerequisites.

**What exists already:** `std/real/vector.b4m` — Riemann–Darboux, a `Value`-valued
integrand over a REAL parameter (partitions, mesh, 8 theorems, 11 axioms, no holes), with
`std/complex/integral.b4m` as its ℂ instance. Moved out of `std/normed/` this day, for the same
reason `std/real/metric.b4m` sits where it does: `abs`/`dist` map into `Real`, so the layer is a
theory ABOUT ℝ parameterized over a carrier.

### #10 — one abstract integral, modelled by every concrete one

**It is AXIOMATIC, not constructive, and that is the design rather than a compromise.**
Linearity is DERIVED from partitions in the Riemann integral and would be derived from simple
functions in a measure one; there is no construction the two share. So the abstract theory
ASSUMES linearity / interval-additivity / the norm bound / uniqueness and each carrier
discharges them — exactly how `std/function/sequence/series.b4m` takes `convergesTo` as a
primitive with `limitsAreUnique` as an obligation.

**It can prove nothing about INTEGRABILITY.** No "continuous functions are integrable", no
Lebesgue criterion, no Fubini — those are construction facts and stay per-integral. What
transfers is everything reading the integral as a linear additive functional: integration by
parts, the mean value inequality, change of variables, interval splitting, dominated bounds.

Against the one integral that exists, 5 of its 8 theorems are construction-independent
(uniqueness, the guarded/relational pairing, linearity, the bound-times-width estimate) and 3
are Riemann-specific. **The existing linearity proof is not wasted** — it stays where it is and
is re-aimed at a `<-` obligation.

**Why not now:** with ONE integral the layer costs its axioms plus the model wiring and returns
what `vector.b4m` already has. The second integral is what makes it pay, and what
reveals which axioms are genuinely shared rather than guessed from a single instance.

### #11 — measure-theoretic constructs, enough to carry the GRH

The Lean reference's analytic core rests on `MeasureTheory` throughout — `lintegral`, Bochner
integrals, `volume`, L² norms (`examples/grh-lean/grh-compact`, per ATTRIBUTION.md). So this is
what that development assumes, and sizing it is its own exercise, NOT done here. The list this
needs, to be filled when #11 is scoped:

- a σ-algebra and a measure (countable additivity), over an abstract carrier
- the Lebesgue integral of a measurable function; monotone and dominated convergence
- `volume` on ℝⁿ, enough for covolumes
- L² norms and the inner product the theta-lift estimates read
- Fubini / product measures, for the `integral_fintype_prod_eq_prod` family

**Also wanted, and a distinct third integral:** Riemann–Stieltjes `∫f dg`. Partial summation
(Abel summation) IS Riemann–Stieltjes against a step function, so if the explicit formula goes
that route it is needed; and when `g` is monotone it corresponds to a Lebesgue–Stieltjes
measure, which is the closest thing to "Riemann via measure".

**Riemann is NOT displaced by measure theory** — which is why these files coexist rather than
one superseding the other. Riemann is CHARACTERISED measure-theoretically (Lebesgue's criterion:
bounded `f` on `[a,b]` is Riemann-integrable iff its discontinuity set is null) and SUBSUMED by
Lebesgue (same value where both apply), but not CONSTRUCTED from a measure: its weakness
relative to Lebesgue comes from the partition structure, not from a measure. The connections are
theorems BETWEEN the two layers.

**Which integral each GRH route wants:**

| route | integral |
|---|---|
| explicit formula via contour/Mellin `∫ f(σ+it) dt` | ℂ-valued integrand, real parameter — `vector.b4m` ALREADY IS this |
| partial summation / Abel summation | Riemann–Stieltjes `∫f dg` — absent |
| the Lean reference's own analytic core | measure-theoretic — absent |


---

# Part 2 — what the breakup needs from Mathlib (the phase-2 worklist)

GRH phase 1 (`QUEUE.md`) breaks the Lean reference into 2b4m files under
`examples/grh-lean/2b4m/`. Where the reference uses something from Mathlib that std does not
have, phase 1 puts a placeholder in `examples/grh-lean/2b4m/mathlib.b4m`:

- an undefined symbol for a Mathlib definition;
- a `hole … cites "std/<file>:<name>"` for a Mathlib result, naming the std file and theorem it
  should become.

This file is the record of those placeholders: the phase-2 worklist. Each entry says what the
Mathlib item is, where it should land in std, and which 2b4m files use it. When phase 2 builds
one in std, its placeholder becomes an alias and its entry here is deleted.

### Definitions

| Mathlib | placeholder | meaning | std target | used by |
|---|---|---|---|---|
| `DirichletCharacter ℂ N`, every N | `sort DirichletCharacter`, `modulus` | a Dirichlet character together with its modulus | `std/theories/dirichlet/character.b4m` fixes one modulus; needs every modulus at once | `statements.b4m` |
| `χ = 1` | `isPrincipal` | the principal character | `std/theories/dirichlet/character.b4m` | `statements.b4m` |
| `DirichletCharacter.IsPrimitive` | `isPrimitive` | a primitive character | `std/theories/dirichlet/character.b4m` | `statements.b4m` |
| `χ⁻¹` | `inverseCharacter` | the inverse character | `std/theories/dirichlet/character.b4m` | `new/main.b4m` |
| `DirichletCharacter.changeLevel` | `changeLevel` | the character mod factor·N induced by χ | `std/theories/dirichlet/character.b4m` | `new/main.b4m` |
| the trivial character mod 1 | `TRIVIAL_CHARACTER` | | `std/theories/dirichlet/character.b4m` | `new/main.b4m` |
| `DirichletCharacter.LFunction` | `lFunction` | the analytic continuation of the L-series | `std/theories/dirichlet/lfunction.b4m` | `statements.b4m` |
| `DirichletCharacter.gammaFactor` | `gammaFactor` | the gamma factor of the functional equation | `std/theories/dirichlet/lfunction.b4m` | `lib/general/number-theory.b4m` |
| `riemannZeta` | `riemannZeta` | ζ, continued | `std/complex/zeta.b4m` | `statements.b4m` |
| `analyticOrderNatAt` | `analyticOrderAt` | the order of vanishing of an analytic function at a point | `std/complex/analytic.b4m` | `lib/analytic/landau.b4m` |
| `logDeriv` | `logDerivative` | f′/f | `std/complex/derivative.b4m` | `lib/analytic/landau.b4m` |
| `Tendsto (fun z ↦ (z - s) * g z) (𝓝[≠] s) (𝓝 v)` | `hasResidue` | g has at most a simple pole at s, with residue v | `std/complex/residue.b4m` | `lib/analytic/landau.b4m` |
| `Int.cast : ℤ → ℝ` | `intToReal` | | `std/real.b4m` (an embedding of ℤ, beside `toReal` for ℕ) | `lib/analytic/landau.b4m` |
| `χ n` | `characterValue` | a character's value at an integer | `std/theories/dirichlet/character.b4m` (`chi` and `extended.b4m`'s `extendedChi` exist at one modulus) | `lib/analytic/landau.b4m` |
| `legendreSym` | `legendreSymbol` | the Legendre symbol (n/d), d prime | `std/integer/legendre.b4m` | `lib/analytic/landau.b4m`, `lib/general/number-theory.b4m` |
| `ArithmeticFunction.vonMangoldt` | `vonMangoldt` | Λ | `std/primes/von-mangoldt.b4m` | `lib/analytic/landau.b4m` |
| `LSeriesHasSum` | `lSeriesHasSum` | ∑ f(n) n^(−s) converges to a value | `std/theories/dirichlet/lseries.b4m` (`lSeries`, `lFunction` at one modulus and Re s > 1 exist there; the predicate over an arbitrary coefficient sequence is absent, `std/complex/sequence/series.b4m` has `summableTo`) | `lib/analytic/landau.b4m` |
| functions ℝ → ℂ | `sort RealToComplexFn`, `applyRealToComplex` | | `std/function.b4m` modelled at ℝ → ℂ | `lib/analytic/landau.b4m` |
| `∫ t in Ioi 0, f t` | `integralOverPositiveReals` | the integral over (0, ∞) | `std/real/integral.b4m` (a measure integral) | `lib/analytic/landau.b4m` |
| `IntegrableOn f (Ioi 0)` | `isIntegrableOnPositiveReals` | | `std/real/integral.b4m` | `lib/analytic/landau.b4m` |
| `Measurable` | `isMeasurable` | a measurable function ℝ → ℝ | `std/real/measure.b4m` | `lib/analytic/landau.b4m` |
| `LinearIndependent ℂ y` | `isLinearlyIndependent`, in `new/trace/good-idempotent.b4m` beside the reference's own sort of row families | | `std/ring/module.b4m` (linear independence of a family) | `new/endgame/long-forms.b4m` |

### Results

| Mathlib | placeholder hole | std target |
|---|---|---|
| `DirichletCharacter.LFunction_modOne_eq` | `theLFunctionOfTheTrivialCharacterIsZeta` | `std/theories/dirichlet/lfunction.b4m` |
| `riemannZeta_def_of_ne_zero`, `completedRiemannZeta_one_sub`, `riemannZeta_zero` | `zetaZerosAreSymmetric` | `std/complex/zeta.b4m` |
| `Complex.Gammaℝ_ne_zero_of_re_pos` | `theGammaFactorHasNoZeroRightOfZero` | `std/theories/dirichlet/lfunction.b4m` |
| inverse character's modulus | `theInverseCharacterHasTheSameModulus` | `std/theories/dirichlet/character.b4m` |
| `DirichletCharacter.LFunction_changeLevel` | `aZeroCarriesToTheInducedCharacter` | `std/theories/dirichlet/lfunction.b4m` |
| `DirichletCharacter.changeLevel_eq_one_iff` | `anInducedCharacterIsPrincipalExactlyWhenTheOriginalIs` | `std/theories/dirichlet/character.b4m` |

### Mathlib results used by the proofs: std targets

One target per result; results on one topic share a file. A name in the target column is the theorem name the placeholder cites; `exists` means std already proves it, and the placeholder becomes an alias of the std theorem named in the last-but-one column. New files are listed after the table.

| Mathlib name | states | std target | exists in std now? | used in |
|---|---|---|---|---|
| `DirichletCharacter.LFunction_modOne_eq` | the L-function of the trivial character mod 1 is ζ | `std/theories/dirichlet/lfunction.b4m:theLFunctionOfTheTrivialCharacterIsZeta` | no | `mathlib.b4m` |
| `riemannZeta_def_of_ne_zero`, `completedRiemannZeta_one_sub`, `riemannZeta_zero` | the zeros of ζ are symmetric under s ↦ 1 − s | `std/complex/zeta.b4m:zetaZerosAreSymmetric` | no | `mathlib.b4m` |
| `Complex.Gammaℝ_ne_zero_of_re_pos` | the gamma factor has no zero where Re s > 0 | `std/theories/dirichlet/lfunction.b4m:theGammaFactorHasNoZeroRightOfZero` | no | `mathlib.b4m` |
| `DirichletCharacter.inv_modulus` (inverse modulus) | the inverse character has the same modulus | `std/theories/dirichlet/character.b4m:theInverseCharacterHasTheSameModulus` | no | `mathlib.b4m` |
| `DirichletCharacter.LFunction_changeLevel` | a zero of the L-function passes to the induced character | `std/theories/dirichlet/lfunction.b4m:aZeroCarriesToTheInducedCharacter` | no | `mathlib.b4m` |
| `DirichletCharacter.changeLevel_eq_one_iff` | an induced character is principal exactly when the original is | `std/theories/dirichlet/character.b4m:anInducedCharacterIsPrincipalExactlyWhenTheOriginalIs` | no | `mathlib.b4m` |
| `DirichletCharacter.conductor_ne_zero`, `primitiveCharacter_isPrimitive`, `changeLevel_primitiveCharacter` | a character is induced by its primitive character, of nonzero conductor | `std/theories/dirichlet/character.b4m:everyCharacterIsInducedByAPrimitiveCharacter` | no | `lib/general/number-theory.b4m` |
| `LFunctionTrivChar₁` facts | the L-function of the trivial character, with its pole removed | `std/theories/dirichlet/lfunction.b4m:theLFunctionOfTheTrivialCharacterWithItsPoleRemovedIsEntire` | no | `lib/general/number-theory.b4m` |
| `fourierTransform_eq_inv_mul_gaussSum`, `dft_dft`, `star_gaussSum_eq` | the Fourier transform of a primitive character is its Gauss sum times the conjugate character | `std/theories/dirichlet/gauss-sum.b4m:theGaussSumOfAPrimitiveCharacterIsTheFourierTransformOfTheCharacter` | no | `lib/analytic/polya-vinogradov.b4m` |
| `vonMangoldt_nonneg`, `vonMangoldt_le_log` | Λ(n) is nonnegative and at most log n | `std/primes/von-mangoldt.b4m:theVonMangoldtFunctionIsNonnegativeAndAtMostTheLogarithm` | no | `new/endgame/prime-error.b4m` |
| `Real.log_le_self` | log x ≤ x for x > 0 | `std/real/exp.b4m:theLogarithmIsAtMostItsArgument` | no | `new/endgame/prime-error.b4m` |
| `mellin*`, `hasSum_geometric`, `Complex.Gammaℝ` lemmas | the Mellin transform of the Gaussian theta series is differentiable and bounded on a right half plane | `std/complex/mellin.b4m:theMellinTransformOfAThetaSeriesIsDifferentiableOnARightHalfPlane` | no | `lib/analytic/dirichlet-theta.b4m` |
| `summable_absNorm_rpow`, `tendsto_tsum_of_dominated_convergence` | a dominated series of functions has the limit of its terms as sum | `std/complex/sequence/series.b4m:aDominatedSeriesOfFunctionsConvergesToTheSumOfTheLimits` | no | `lib/class-field/hecke-l.b4m` |
| `tsum_integral_apply` | a coordinate of a sum of integrals is the integral of the sum | `std/real/integral.b4m:aCoordinateOfASumOfIntegralsIsTheIntegralOfTheSum` | no | `new/filling/amplitude-sums.b4m` |
| `hasSum_geometric_of_lt_one` | a geometric series of ratio below one sums to the closed form | `std/real/sequence/series/geometric.b4m:aSubUnitGeometricSeriesSumsToTheClosedForm` | yes, same name | `lib/analytic/dirichlet-theta.b4m` |
| `Nat.ceil_lt_add_one`, `Nat.le_ceil` | the ceiling of x lies in [x, x + 1) | `std/real/integer-cut.b4m:theCeilingOfARealLiesBetweenItAndItPlusOne` | no | `new/data/magnitudes.b4m` |
| `measurePreserving_add_left`, `setIntegral_image_emb`, `measurableEmbedding_addLeft` | translation preserves measure and the integral over an image set | `std/real/measure.b4m:anIntegralOverATranslatedSetIsTheIntegralOverTheSet` | no | `lib/general/measure.b4m` |
| `Subgroup.index_mul_measure`, `quotient_finite_of_isOpen`, `map_mul_left_nhds_one`, `DoubleCoset.eq`, `IsCompact.relIndex_ne_zero` | index and measure of an open subgroup of a locally compact group multiply to the measure of the whole | `std/group/haar.b4m:theIndexOfAnOpenSubgroupTimesItsMeasureIsTheMeasureOfTheWhole` | no | `lib/general/linear-algebra.b4m` |
| `Behrend.exists_large_sphere` | a large set of integers contains no three-term progression | `std/integer/progression.b4m:aLargeSetOfIntegersWithNoThreeTermProgressionExists` | no | `new/data/data-exist.b4m` |
| `Fintype.exists_ne_map_eq_of_card_lt` | a map from a larger finite set to a smaller one identifies two elements | `std/set/finite.b4m:pigeonhole` | yes, `pigeonhole` | `new/data/data-exist.b4m` |
| `Finset.card_le_card_of_surjOn`, `card_le_card_of_surjective` | a surjection onto a set bounds its cardinality by the source's | `std/set/finite.b4m:aSurjectionBoundsTheCardinalityOfTheTarget` | no | `new/columns/jet-exponent-bound.b4m`, `lib/general/number-theory.b4m` |
| `Nat.card_pi`, `Fintype.card_eq_nat_card` | the cardinality of a product of finite sets is the product of the cardinalities | `std/set/finite.b4m:theCardinalityOfAProductOfFiniteSetsIsTheProductOfTheCardinalities` | no | `new/seesaw/gradings-of-y.b4m` |
| `Function.Bijective.forall`, `Function.Bijective.exists`, `sum_comp`, `prod_comp` | a sum, product or quantifier over the image of a bijection reindexes | `std/function/invertible.b4m:aSumOverTheImageOfABijectionIsTheSumOverTheSource` | no | `lib/general/groups.b4m` |
| `strictAnti_nat_of_succ_lt`, `StrictAnti.lt_iff_gt` | a sequence decreasing at each step is strictly decreasing and orders indices in reverse | `std/function/sequence.b4m:aSequenceDecreasingAtEveryStepIsStrictlyDecreasing` | no | `new/exchange/algebraic-part-defs.b4m` |
| `exists_wellFoundedLT` | a nonempty set of naturals has a least element | `std/peano/ordering.b4m:aNonemptySetOfNaturalsHasALeastElement` | no (the well-ordering principle is std's) | `new/columns/jet-exponent-bound.b4m` |
| `Even.trans_dvd` | a divisor of an even number is even only through its cofactor | `std/peano/parity.b4m:aMultipleOfAnEvenNumberIsEven` | no | `new/columns/jet-exponent-bound.b4m` |
| `orderOf_dvd_of_pow_eq_one`, `orderOf_pos` | a power equal to the identity has exponent divisible by the order | `std/group/order.b4m:killedIffOrderDivides` | yes, `killedIffOrderDivides` | `new/columns/jet-exponent-bound.b4m`, `lib/general/groups.b4m` |
| `CommMonoid.torsion`, `IsUnit.isOfFinOrder` | a unit of finite order lies in the torsion submonoid | `std/group/order.b4m:aUnitOfFiniteOrderHasFiniteOrder` | no | `new/selmer/fit-twists.b4m` |
| `add_pow_prime_pow_eq`, `dvd_sub_pow_of_dvd_sub`, `pow_dvd_pow` | congruent bases give a power of the prime dividing the difference of powers | `std/integer/power.b4m:aPowerOfAnIntegerOneModuloAPrimePowerIsOneModuloAHigherPrimePower` | no | `new/selmer/line-point-powers.b4m` |
| `two_pow_sub_pow'`, `emultiplicity_mul`, `intCast_eq_intCast_iff_dvd_sub` | lifting the exponent for the prime 2 | `std/integer/power.b4m:theLiftingTheExponentLemmaHoldsForThePrimeTwo` | no | `lib/general/quad-field.b4m` |
| `Nat.coprime_mul_iff_left`, `Nat.Coprime.prod_left`, `Nat.Coprime.coprime_iff_not_dvd` | a number is coprime to a product exactly when coprime to each factor | `std/integer/divides.b4m:aNumberCoprimeToEachFactorIsCoprimeToTheProduct` | no | `new/selmer/value-families.b4m` |
| `Ideal.mem_of_dvd`, `Ideal.IsPrime.mul_mem_iff_mem_or_mem` | a prime ideal contains a factor of a product it contains | `std/ring/commutative.b4m:aPrimeIdealContainingAProductContainsAFactor` | no | `new/selmer/level-places-chosen.b4m`, `new/selmer/value-families.b4m` |
| `Ideal.absNorm_mem`, `absNorm_span_natCast`, `exists_ideal_in_class_of_norm_le` | the norm of an ideal lies in the ideal; every class has an ideal of small norm | `std/field/number-field.b4m:theNormOfAnIdealLiesInTheIdeal` | no | `new/selmer/value-families.b4m`, `lib/general/number-theory.b4m` |
| `nonempty_primesOver` | every rational prime lies under a finite place | `std/field/number-field.b4m:everyRationalPrimeLiesUnderAFinitePlace` | no | `lib/general/quad-field.b4m` |
| `pow_sub_one_dvd_differentIdeal`, `conductor_mul_differentIdeal`, `minpoly.isIntegrallyClosed_dvd` | the different ideal is divisible by the power of a prime and by the conductor | `std/field/number-field.b4m:theDifferentIdealIsDivisibleByThePowerOfARamifiedPrime` | no | `lib/general/analysis.b4m` |
| `fractionalIdealLatticeBasis`, `volume_fundamentalDomain_*`, `exist_unique_vadd_mem_fundamentalDomain`, `mixedEmbedding_injective` | an ideal is a lattice in Minkowski space with a fundamental domain of computed volume | `std/field/number-field/minkowski.b4m:anIdealIsALatticeInMinkowskiSpaceWithAFundamentalDomain` | no | `lib/general/analysis.b4m` |
| `one_le_house_of_isIntegral` | a nonzero algebraic integer has house at least one | `std/field/number-field/minkowski.b4m:aNonzeroAlgebraicIntegerHasHouseAtLeastOne` | no | `lib/adelic/minkowski-second.b4m` |
| `prod_eq_abs_norm` | the product of the place norms is the absolute norm | `std/field/number-field.b4m:theProductOfTheNormsOfAnElementAtItsPlacesIsItsAbsoluteNorm` | no | `lib/adelic/additive-char-basic.b4m` |
| `isTotallyComplex_of_algebra` | a field extending a totally complex field is totally complex | `std/field/number-field.b4m:aFieldOverATotallyComplexFieldIsTotallyComplex` | no | `new/data/different.b4m` |
| `finrank_eq_fixingSubgroup_index`, `Rat.finrank` | the degree of a field extension is the index of the fixing subgroup | `std/field/galois.b4m:theDegreeOfAnExtensionIsTheIndexOfItsFixingSubgroup` | no | `lib/class-field/places.b4m` |
| `CharP`, `eq_zero_iff_mem` | a natural number lies in a place exactly when the characteristic divides it | `std/field/number-field.b4m:aNaturalNumberLiesInAPlaceExactlyWhenTheResidueCharacteristicDividesIt` | no | `lib/general/quad-field.b4m` |
| `Ideal.Quotient.mem_ker`, `RingHom.mem_ker` | an element is in the kernel of a ring map exactly when it maps to zero | `std/ring/homomorphism.b4m:anElementIsInTheKernelExactlyWhenItMapsToZero` | no | `lib/cyclotomic/kolyvagin.b4m` |
| `RingHom.comp`, norm of a ring-hom image | the norm of the image of an element under a composite ring map | `std/ring/homomorphism.b4m:theNormOfTheImageUnderACompositeIsTheNormOfTheIteratedImage` | no | `new/columns/size-estimates.b4m` |
| `sub_smul`, `Finset.induction`-form sums of scalar multiples | scalar multiplication distributes over a difference of scalars | `std/ring/module.b4m:aDifferenceOfScalarsActsAsTheDifferenceOfTheActions` | no | `new/selmer/fit-twists.b4m` |
| `IsIntegral.sum` | a sum of integral elements is integral | `std/field/integral.b4m:aSumOfIntegralElementsIsIntegral` | no | `lib/general/groups.b4m` |
| `IsIdempotentElem.one_sub` | one minus an idempotent is idempotent | `std/ring/commutative.b4m:oneMinusAnIdempotentIsIdempotent` | no | `lib/general/groups.b4m` |
| `normalizedFactors_irreducible`, `Monic.normalize_eq_self` | an irreducible monic polynomial is its own normalized factor | `std/field/polynomial/irreducible.b4m:anIrreducibleMonicPolynomialIsItsOwnNormalizedFactor` | no | `lib/local-gl/green-functions.b4m` |
| `MulSemiringAction.toAlgHom` | a group acting by semiring maps acts by algebra maps | `std/group/action.b4m:aGroupActingBySemiringMapsActsByAlgebraMaps` | no | `new/selmer/apt-tuples.b4m` |
| `Matrix.det_units_conj`, `Matrix.trace_units_conj` | determinant and trace are invariant under conjugation by a unit matrix | `std/matrix.b4m:theDeterminantAndTraceAreInvariantUnderConjugationByAUnit` | no | `new/selmer/apt-tuples.b4m` |
| `Matrix.mulVec_eq_sum` | a matrix-vector product is the sum of the columns scaled by the entries | `std/matrix.b4m:aMatrixVectorProductIsTheSumOfItsColumns` | no | `new/seesaw/admissible-evaluation.b4m` |
| `Matrix.fromBlocks` determinant and norm lemmas, Ostrowski-Taussky matrix lemmas | the determinant of a block matrix and of a positive semidefinite sum | `std/matrix.b4m:theDeterminantOfABlockTriangularMatrixIsTheProductOfTheBlockDeterminants` | no | `lib/general/analysis.b4m`, `new/seesaw/gradings-of-y.b4m` |
| `AddSubgroup.sum_mem` | a subgroup is closed under finite sums | `std/group/subgroup.b4m:aSubgroupIsClosedUnderFiniteSums` | no | `new/seesaw/admissible-evaluation.b4m` |
| `mul_le_one'` | a product of two elements at most one is at most one | `std/monoid/ordering.b4m:aProductOfAnElementOfAtMostOneAndAnElementOfAtMostOneIsAtMostOne` | no | `new/seesaw/admissible-evaluation.b4m` |
| `Padic.norm_natCast_eq_one`, `PadicAlgCl.norm_extends`, `norm_natCast_eq_one` | the p-adic norm of a natural number prime to p is one; the norm of a p-adic number is its norm in the algebraic closure | `std/padic.b4m:theNormOfANaturalNumberInTheCompletionIsOne`, `std/padic.b4m:theNormOfAPadicNumberIsTheNormOfItsImageInTheAlgebraicClosure` | no | `new/seesaw/integral-away.b4m`, `mathlib-lib.b4m` |
| `Valuation.natCast_mem`, valuation integers (`norm_le_one_of_isIntegral`) | a natural number lies in the valuation ring | `std/field/valuation.b4m:aNaturalNumberLiesInTheValuationRing` | no | `new/seesaw/integral-away.b4m`, `lib/class-field/places.b4m` |

New std files named: `std/theories/dirichlet/lfunction.b4m`, `std/theories/dirichlet/gauss-sum.b4m`, `std/complex/zeta.b4m`, `std/complex/mellin.b4m`, `std/real/measure.b4m`, `std/group/haar.b4m`, `std/integer/progression.b4m`, `std/field/number-field.b4m`, `std/field/number-field/minkowski.b4m`, `std/field/galois.b4m`, `std/field/integral.b4m`, `std/field/valuation.b4m`, `std/matrix.b4m`, `std/padic.b4m`. The other targets name existing std files. Mathlib results that are tactic or instance machinery (`simp` lemmas on definitions, `Finset.induction`, `forall_imp_iff_exists_imp`, `congrFun₂`) are not results and have no target.

### Number fields and the data of the proof (`mathlib-dataexist.b4m`)

The parallel descent declared these as undefined symbols in `examples/grh-lean/2b4m/mathlib-dataexist.b4m`;
none has a std target yet. Number fields have no indexed sorts, so a field is a value of one sort
and every operation takes its field.

| Mathlib | placeholder | std target |
|---|---|---|
| `NumberField F`, `FinitePlace F`, `𝓞 F` | opaque sorts `NumberField`, `FinitePlace`, `RingInteger`, with `fieldOfPlace`, `fieldOfInteger` | `std/field/number-field.b4m` |
| `↑n ∈ w.1`, `w.q`, `(span {y}).absNorm` | `placeContainsNat`, `placeNorm`, `spanNorm` | `std/field/number-field.b4m` |
| ring operations on `𝓞 F` | `mulInteger`, `starInteger`, `natCastInteger` | `std/field/number-field.b4m` |
| ideal predicates, class number, families of places | `spanOfNatIsProduct`, `productOfPlacesIsPrincipal`, `classNumber`, `PlaceFamily`, `placeAt` | `std/field/number-field.b4m` |
| `Nat.ModEq`, `Nat.log`, `Int.natAbs`, `q ^ o ≡ 1 [mod m]`, `IsCoprime`, `(ν : ZMod m)` | `congruentMod`, `natLog`, `natAbs`, `intPowerIsOneMod`, `isCoprimeToNat`, `residueOfInt` | `std/integer`, `std/peano` |

The other files' placeholders (`Place`, `UnitClass`, `totient`, `chowlaSelbergConst`, `lambdaClass`,
`logDerivMean`, `weightedLambdaSum`, `bigOmega`, `ComplexFamily`, `Twist`, and the data accessors)
are not Mathlib items: they are the reference's own definitions, declared undefined in the file that
mirrors their Lean module.

### Algebraic number theory and theta functions (`mathlib-lib.b4m`)

Undefined symbols, no std target yet. Std target for all of them is a file under `std/field/` or `std/complex/`.

| Mathlib | placeholders |
|---|---|
| ideals of `𝓞 F`, different ideal | `IntegerIdeal`, `fieldOfIdeal`, `natInIdealSquare`, `idealDividesDifferent`, `spanDividesDifferent`, `differentIsSpanOf`, `adjoinIsAll`, `generatesOverRationals` |
| ℤ[X] and `aeval` | `IntPolynomial`, `aevalInteger`, `aevalDerivative`, `zeroInteger` |
| Gaussian theta series | `gaussianMonomial`, `gaussianTheta`, `gaussianThetaChar`, `gaussianThetaMobius`, `gaussianThetaIsSummable`, `thetaTailIntegral`, `thetaTailIntegralChar` |
| Mellin transforms, `LSeries` | `gaussianMellin`, `mellinOfGaussianTheta`, `mellinOfGaussianThetaChar`, `mellinTransform`, `lSeries`, `gaussianMellinIsDifferentiableOnRightHalfPlane`, `mellinIsDifferentiableOnRightHalfPlane`, `isAEStronglyMeasurable` |
| Gauss sums | `gaussSumNorm`, `partialCharacterSumNorm` |
| compact sets in ℂ | `ComplexSet`, `isCompactSet`, `inComplexSet` |

### p-adic norms (`mathlib-seesaw.b4m`)

| Mathlib | placeholder | std target |
|---|---|---|
| `((q : ℚ) : ℝ)` | `ratToReal` | `std/rational` |
| `‖(q : ℂ_[l])‖` | `padicAbsOfRat` | none |
| `‖l‖ ^ g l`, `∑ g l * log l` | `padicAbsOfPrimePower`, `exponentLogSum` | none |
| finite sets of primes, exponent families | `NatSet`, `ExponentFamily`, `isInNatSet`, `vanishesOutside` | none |

### Matrices and CM fields (`mathlib-lib.b4m`)

| Mathlib | placeholder | std target |
|---|---|---|
| complex square matrices, `PosSemidef` | `ComplexMatrix`, `isPositiveSemidefinite` | `std/matrix` |
| `‖det z‖`, `∏ ‖z i i‖`, block-determinant products, `Θ + Θᴴ − H`, `2ⁿ‖det Θ‖` | `determinantNorm`, `diagonalNormProduct`, `diagonalBlocksNormProduct`, `offDiagonalBlockNormSquared`, `hermitianDefect`, `twoPowerSizeTimesDeterminantNorm` | `std/matrix` |
| CM fields, `IsCMField`, `rootDiscr` | `CMField`, `numberFieldOf`, `isCMField`, `rootDiscriminant` | `std/field/number-field.b4m` |

### Number-field places, further (`mathlib-dataexist.b4m`)

| Mathlib | placeholder | std target |
|---|---|---|
| `x ∈ w.1` for an integer x | `placeContainsInteger(w, y)` | `std/field/number-field.b4m` |
| `star w` | `starPlace(w)` | `std/field/number-field.b4m` |

### Rings and p-adic fields (`mathlib-lib.b4m`)

| Mathlib | placeholders | std target |
|---|---|---|
| commutative rings and ring maps, ℂ as a ring, `PadicAlgCl p` | `RingStructure`, `RingHomomorphism`, `sourceOfHomomorphism`, `targetOfHomomorphism`, `composeHomomorphisms`, `COMPLEX_RING`, `padicAlgebraicClosure` | `std/ring.b4m`, `std/padic.b4m` |
| `Injective`, `≃+*`, `Countable`, `IsAlgClosed`, `#ℂ = #L` | `isInjectiveHomomorphism`, `isIsomorphism`, `isCountableRing`, `isAlgebraicallyClosedField`, `hasTheCardinalityOfTheComplexNumbers` | `std/ring.b4m` |
| `ι : ℂ ≃+* PadicAlgCl p`, its prime, `‖complexToCp ι x‖` | `PadicEmbedding`, `primeOfEmbedding`, `embeddedNorm` | `std/padic.b4m` |
| `IsAlgebraic ℚ x` | `isAlgebraicOverTheRationals` | `std/field.b4m` |
| `ℚ_[p]`, its prime and norms | `PadicNumber`, `primeOfPadicNumber`, `padicNumberNorm`, `normInTheAlgebraicClosure` | `std/padic.b4m` |
| `PadicAlgCl.norm_extends` | hole `theNormOfAPadicNumberIsTheNormOfItsImageInTheAlgebraicClosure` | `std/padic.b4m` |

### Number-field place counts (`mathlib-auditA.b4m`)

| Mathlib | placeholder | std target |
|---|---|---|
| `numInfPlaces E` | `infinitePlaceCountOfField(E: CMField)` | `std/field/number-field.b4m` |
