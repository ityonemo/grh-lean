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
| 9b | Analytic order, log-derivative, residue | `analyticOrderNatAt`, `logDeriv`, tendsto at a punctured neighbourhood | LIBRARY | PARTLY — std has the complex derivative (`std/complex/continuity/difference-quotient.b4m`: `isDerivativeAt`, `isDifferentiableAt`), `isHolomorphicOn` over a metric field (`std/real/metric/holomorphic.b4m`), contour integrals and Goursat's theorem with its primitive, Cauchy integral formula, punctured disc and power series (`std/complex/contour.b4m`, `std/complex/goursat/*`). Still absent: analytic order at a point, the logarithmic derivative as a function, and `hasResidue` (Part 2 `analyticOrderAt`, `logDerivative`, `hasResidue`) |
| 9c | Number fields, places, ideals | `NumberField`, `FinitePlace`, `𝓞 F` | LIBRARY | open — no `std/field/number-field.b4m` (Part 2 `mathlib-dataexist.b4m` and `mathlib-lib.b4m` tables) |
| 9d | Legendre symbol, von Mangoldt | `legendreSym`, `vonMangoldt` | LIBRARY | open — `std/primes.b4m` has primes and classes only (Part 2) |
| 9e | Complex matrices, ordered by `PosSemidef` | `Matrix`, `det`, `‖·‖` | LIBRARY | open — still no `std/matrix`: matrices over a field are not a sort anywhere in `std/`, though `std/field/vector.b4m` has the vector layer they sit on (Part 2) |
| 9f | p-adic numbers, `PadicAlgCl` | `ℚ_[p]`, `ℂ_[p]` | LIBRARY | open — no `std/padic.b4m` (Part 2) |
| 9g | Linear independence of a family | `LinearIndependent` | LIBRARY | PARTLY — `std/field/vector.b4m` has `linearlyIndependent`, `spans`, `inSpan` and `combination` over a field, and `std/field/vector/dimension.b4m` the dimension theory; `std/ring/module.b4m` has modules and `std/ring/module/linear.b4m` linear maps, kernel and image, but no `isLinearlyIndependent` over a ring (Part 2) |
| 9h | Modules, submodules, quotients, linear maps over a ring | `Module`, `Submodule`, `LinearMap` | LIBRARY | **present** — `std/ring/module.b4m`, `module/submodule.b4m`, `module/linear.b4m` |
| 9i | Vector spaces over a field, dimension, extensions | `finrank`, `FiniteDimensional`, `Module.rank` | LIBRARY | **present** — `std/field/vector.b4m`, `vector/dimension.b4m`, `vector/linear.b4m`, `vector/extension.b4m` |
| 9j | Metric, normed and valued layers; real-parameter integral | `Metric`, `‖·‖`, `∫` over a real parameter | LIBRARY | **present** — `std/real/metric.b4m` and its subtheories, `std/real/vector.b4m` (Riemann–Darboux), `std/real/abs.b4m`; the measure-theoretic integral (#11) is absent: no `std/measure*` |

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

The std cites in the tree name 299 results in 115 std files; 48 of those files exist now and 67 are files std has yet to create. In the 48 existing files only `killedIffOrderDivides` (`std/group/order.b4m`) is stated; it is in std vocabulary while the hole states the opaque Mathlib form, so it stays a cite until the placeholder is re-expressed over std's statement. Every other cite is still a std need; an entry leaves the table when its result is proved in std and its hole becomes an alias.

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
| `Fintype.exists_ne_map_eq_of_card_lt` | a map from a finite set to a strictly smaller finite set identifies two elements (the pigeonhole form used by the data-existence proof) | `std/set/finite.b4m:aMapFromAFiniteSetToAStrictlySmallerFiniteSetIdentifiesTwoElements` | no (`pigeonhole` is the same content; unify at phase 2) | `mathlib-l5.b4m` |
| `pi_norm_le_iff_of_nonneg`, `norm_le_pi_norm` | the sup norm of a vector is at most r ≥ 0 exactly when every entry has norm at most r | `std/real/vector/norm.b4m:theSupNormOfAVectorIsAtMostABoundExactlyWhenEveryEntryIs` | no | `mathlib-l2.b4m` |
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
| `Nat.card_congr` | if α and β are in bijection then Nat.card α = Nat.card β | `std/set/cardinality.b4m:aBijectionBetweenTwoTypesPreservesTheirCardinality` | no | `lib/*/adele-topology.b4m` |
| `RingHom.quotientKerEquivOfSurjective` | a surjective ring homomorphism f : R →+* S induces a ring isomorphism R ⧸ ker f ≃+* S | `std/ring/first-isomorphism.b4m:aSurjectiveRingHomomorphismInducesAnIsomorphismFromTheQuotientByItsKernel` | no | `lib/*/adele-topology.b4m` |
| `Set.finite_range`, `Set.Finite.isCompact` | the range of a function on a finite index type is a finite, hence compact, subset of a topological space | `std/topology/compact.b4m:aFiniteFamilyOfElementsHasACompactRange` | no | `lib/*/adele-topology.b4m` |
| `IsOpen.mem_nhds` | if U is open and x ∈ U then U ∈ nhds x | `std/topology/neighbourhood.b4m:anOpenSetContainingAPointIsANeighbourhoodOfThePoint` | no | `lib/*/adele-topology.b4m` |
| `Submodule.smul_mem_iff` | over a field, for c ≠ 0, c • x ∈ S ↔ x ∈ S for a subspace S | `std/field/vector/subspace.b4m:aNonzeroScalarMultipleLiesInASubspaceExactlyWhenTheVectorDoes` | no | `lib/*/adele-topology.b4m` |
| `closure_mono` | s ⊆ t implies closure s ⊆ closure t | `std/topology/closure.b4m:aSetIsContainedInTheClosureOfAnyLargerSet` | no | `lib/*/adele-topology.b4m` |
| `Subtype.dense_iff` | for s : Set α and t : Set s, Dense t ↔ s ⊆ closure ((↑) '' t) | `std/topology/dense.b4m:aSubsetOfASubtypeIsDenseExactlyWhenItsImageDensifiesTheAmbientSubset` | no | `lib/*/adele-topology.b4m` |
| `Nat.cast_ne_zero` | in a ring of characteristic zero, (n : R) ≠ 0 ↔ n ≠ 0 | `std/ring/characteristic.b4m:aNonzeroNaturalNumberIsNonzeroInARingOfCharacteristicZero` | no | `lib/*/adele-topology.b4m` |
| `DenseRange.exists_mem_open` | for a dense range of f and a nonempty open set U there is a point of the domain whose image lies in U | `std/topology/dense.b4m:aDenseRangeMeetsEveryNonemptyOpenSet` | no | `lib/*/adele-topology.b4m` |
| `IsOpen.preimage` | for a continuous f and open U, the set f⁻¹ U is open | `std/topology/continuity.b4m:thePreimageOfAnOpenSetUnderAContinuousMapIsOpen` | no | `lib/*/adele-topology.b4m` |
| `pi_norm_lt_iff` | for r > 0, ‖f‖ < r on a finite product iff ‖f i‖ < r for all i | `std/real/normed/product.b4m:aProductNormIsBelowABoundExactlyWhenEachCoordinateIs` | no | `lib/*/minkowski-second.b4m` |
| `star_natCast` | in a star ring, star (n : R) = n for a natural number n | `std/ring/star.b4m:conjugationFixesNaturalNumbers` | no | `lib/*/coprime-valuation.b4m` |
| `IsOpen.measure_ne_zero` | a nonempty open set has nonzero measure for a measure positive on open sets | `std/group/haar.b4m:aNonemptyOpenSetHasNonzeroHaarMeasure` | no | `lib/*/cusp-forms.b4m` |
| `IsCompact.measure_ne_top` | a compact set has finite measure for a measure finite on compact sets | `std/group/haar.b4m:aCompactSetHasFiniteMeasure` | no | `lib/*/cusp-forms.b4m` |
| `ENNReal.toReal_pos` | a ≠ 0 and a ≠ ⊤ imply 0 < a.toReal | `std/real/extended.b4m:aNonzeroFiniteExtendedNonnegativeRealHasPositiveRealValue` | no | `lib/*/cusp-forms.b4m` |
| `LinearEquiv.finrank_eq` | a linear equivalence preserves Module.finrank | `std/field/vector/dimension.b4m:equivalentVectorSpacesHaveEqualDimension` | no | `lib/*/cusp-forms.b4m` |
| `norm_smul` | ‖c • x‖ = ‖c‖ * ‖x‖ over a normed field | `std/real/normed.b4m:theNormOfAScalarMultipleIsTheNormOfTheScalarTimesTheNorm` | no | `lib/*/cusp-forms.b4m` |
| `Matrix.mulVec_smul` | M *ᵥ (c • x) = c • (M *ᵥ x) | `std/matrix.b4m:theProductOfAMatrixWithAScalarMultipleOfAVectorIsTheScalarMultipleOfTheProduct` | no | `lib/*/cusp-forms.b4m` |
| `Matrix.mulVec_sum` | M *ᵥ ∑ a ∈ s, f a = ∑ a ∈ s, M *ᵥ f a | `std/matrix.b4m:theProductOfAMatrixWithASumOfVectorsIsTheSumOfTheProducts` | no | `lib/*/cusp-forms.b4m` |
| `Finset.sum_fn` | (∑ a ∈ s, f a) i = ∑ a ∈ s, f a i for functions into a product | `std/real/sequence/finite-sum.b4m:aFiniteSumOfFunctionsEvaluatesPointwise` | no | `lib/*/cusp-forms.b4m` |
| `IsUltrametricDist.norm_sum_le_of_forall_le_of_nonneg` | in an ultrametric normed group a finite sum of terms of norm at most C ≥ 0 has norm at most C | `std/field/valuation.b4m:anUltrametricSumIsBoundedByTheCommonBoundOfItsTerms` | no | `lib/*/cusp-forms.b4m` |
| `Subgroup.inv_mem` | a ∈ H implies a⁻¹ ∈ H | `std/group/subgroup.b4m:aSubgroupIsClosedUnderInverses` | no | `lib/*/cusp-forms.b4m` |
| `mul_inv_cancel_right` | a * b * b⁻¹ = a | `std/group.b4m:aGroupElementTimesItsInverseOnTheRightCancels` | no | `lib/*/cusp-forms.b4m` |
| `MeasureTheory.measurePreserving_mul_right` | for a right invariant measure μ, x ↦ x * g is measure preserving | `std/group/haar.b4m:aMeasureThatIsRightInvariantIsPreservedByRightTranslation` | no | `lib/*/quotient-measure.b4m` |
| `MeasureTheory.Measure.addHaar_ball_mul_of_pos` | for an additive Haar measure on a finite dimensional normed space, μ (ball x (r * s)) = r ^ dim * μ (ball x s) for r > 0 | `std/real/measure.b4m:aDilatedBallHasTheVolumeScaledByThePowerOfTheDimension` | no | `lib/*/quotient-measure.b4m` |
| `MeasureTheory.tsum_meas_le_meas_iUnion_of_disjoint` | for pairwise disjoint measurable sets, ∑' μ (A i) ≤ μ (⋃ A i) | `std/real/measure.b4m:aCountableDisjointFamilyOfMeasurableSetsHasTotalMeasureAtMostTheMeasureOfItsUnion` | no | `lib/*/quotient-measure.b4m` |
| `measure_ball_pos`, `measure_ball_ne_top` | balls of positive radius have positive finite Haar measure | `std/real/measure.b4m:anOpenBallHasPositiveFiniteMeasureForAHaarMeasure` | no | `lib/*/quotient-measure.b4m` |
| `Metric.ball_disjoint_ball` | if δ + ε ≤ dist x y then ball x δ and ball y ε are disjoint | `std/real/metric.b4m:twoBallsAtDistanceAtLeastTheSumOfTheirRadiiAreDisjoint` | no | `lib/*/quotient-measure.b4m` |
| `ENNReal.mul_le_mul_iff_left` | for c ≠ 0, c ≠ ⊤: c * a ≤ c * b ↔ a ≤ b | `std/real/extended.b4m:aNonzeroFiniteFactorCancelsInAnInequalityOfExtendedNonnegativeReals` | no | `lib/*/quotient-measure.b4m` |
| `finrank_zero_iff_forall_zero` | finrank 𝕜 V = 0 iff every vector is zero | `std/field/vector/dimension.b4m:aSpaceOfDimensionZeroHasOnlyTheZeroVector` | no | `lib/*/quotient-measure.b4m` |
| `Submodule.starProjection_singleton` | the orthogonal projection onto 𝕜 ∙ v sends x to ⟪v, x⟫ / ‖v‖² • v | `std/real/vector/inner-product.b4m:theOrthogonalProjectionOntoALineIsTheInnerProductQuotientTimesTheVector` | no | `lib/*/quotient-measure.b4m` |
| `finrank_orthogonal_span_singleton` | for a unit-length-or-nonzero vector v in a space of dimension n + 1, finrank (𝕜 ∙ v)ᗮ = n | `std/real/vector/inner-product.b4m:theOrthogonalComplementOfALineHasDimensionOneLess` | no | `lib/*/quotient-measure.b4m` |
| `norm_sub_le_norm_sub_add_norm_sub` | ‖a - c‖ ≤ ‖a - b‖ + ‖b - c‖ | `std/real/normed.b4m:theTriangleInequalityThroughAMiddlePointForNorms` | no | `lib/*/quotient-measure.b4m` |
| `abs_sub_round` | |x - round x| ≤ 1/2 | `std/real/integer-cut.b4m:aRealIsWithinOneHalfOfItsRound` | no | `lib/*/quotient-measure.b4m` |
| `Subgroup.map_subtype_le` | for a subgroup H of K, H.map K.subtype ≤ K | `std/group/subgroup.b4m:theImageOfASubgroupUnderTheInclusionOfASubgroupIsBelowIt` | no | `lib/*/unitary.b4m` |
| `Subgroup.comap_map_eq_self` | if f.ker ≤ H then (H.map f).comap f = H | `std/group/homomorphism/image.b4m:theInverseImageOfTheImageOfASubgroupIsItselfWhenTheKernelIsBelowIt` | no | `lib/*/unitary.b4m` |
| `Subgroup.index_comap_of_surjective` | for a surjective homomorphism f, (H.comap f).index = H.index | `std/group/homomorphism/image.b4m:theIndexOfTheInverseImageUnderASurjectionIsTheIndex` | no | `lib/*/unitary.b4m` |
| `Ideal.prod_eq_iInf_of_pairwise_isCoprime` | for pairwise coprime ideals, ∏ i, I i = ⨅ i, I i | `std/ring/ideal/coprime.b4m:aProductOfPairwiseCoprimeIdealsIsTheirIntersection` | no | `lib/*/unitary.b4m` |
| `IsDedekindDomain.HeightOneSpectrum.isCoprime_of_ne` | distinct height one primes v ≠ w satisfy IsCoprime v.asIdeal w.asIdeal | `std/ring/dedekind.b4m:twoDistinctNonzeroPrimeIdealsOfADedekindDomainAreCoprime` | no | `lib/*/unitary.b4m` |
| `Subgroup.pi_mem_of_mulSingle_mem` | a subgroup of a finite product of groups that contains Pi.mulSingle i (x i) for every i contains x | `std/group/product/family.b4m:aSubgroupOfAProductContainingEachCoordinateInjectionsContainsTheProduct` | no | `lib/*/unitary.b4m` |
| `Function.surjInv_eq` | for a surjective f, f (surjInv h b) = b | `std/function/surjective.b4m:aSurjectiveFunctionHasASectionThatIsARightInverse` | no | `lib/*/unitary.b4m` |
| `Set.exists_upper_bound_image` | for a finite set s and f : α → β into a linear order there is m with f a ≤ f m for every a ∈ s, when s is nonempty | `std/set/finite.b4m:aFiniteSetOnWhichAFunctionIsBoundedAboveHasAMaximisingPoint` | no | `lib/*/local-height.b4m` |
| `IsAlgClosed.of_surjective`, `IsIntegrallyClosedIn.isAlgClosed` | the quotient of the valuation subring of an algebraically closed field by its maximal ideal is algebraically closed | `std/field/valuation.b4m:theResidueFieldOfAValuationRingOfAnAlgebraicallyClosedFieldIsAlgebraicallyClosed` | no | `lib/*/local-height.b4m` |
| `MvPolynomial.funext` | over an infinite domain a multivariate polynomial that evaluates to zero at every point is zero | `std/field/polynomial/multivariate.b4m:aNonzeroPolynomialOverAnInfiniteDomainDoesNotVanishAtEveryPoint` | no | `lib/*/local-height.b4m` |
| `finprod_ne_zero`, `Finset.prod_eq_zero_iff` | in a domain a finite product is nonzero iff every factor is nonzero | `std/ring/integral-domain.b4m:aFiniteProductIsNonzeroExactlyWhenEachFactorIsNonzero` | no | `lib/*/local-height.b4m` |
| `Valuation.Integers.le_of_dvd` | if a ∣ b in the integers of a valuation then v b ≤ v a | `std/field/valuation.b4m:anElementDividingAnotherInTheValuationRingHasAtLeastTheValuation` | no | `lib/*/local-height.b4m` |
| `IsLocalRing.residue_surjective` | the map from a local ring to its residue field is surjective | `std/ring/local.b4m:theResidueMapOfALocalRingIsSurjective` | no | `lib/*/local-height.b4m` |
| `Ideal.Quotient.eq` | mk a = mk b in R ⧸ I iff a - b ∈ I | `std/ring/factor.b4m:twoElementsOfAQuotientRingAreEqualExactlyWhenTheirDifferenceLiesInTheIdeal` | no | `lib/*/adele-topology.b4m` |
| `Valuation.mem_maximalIdeal_iff` | for a in the valuation subring, a ∈ maximal ideal iff v a < 1 | `std/field/valuation.b4m:anElementOfTheValuationRingLiesInTheMaximalIdealExactlyWhenItsValuationIsBelowOne` | no | `lib/*/adele-topology.b4m` |
| `Subgroup.ker_le_comap` | for f : G →* N and a subgroup H of N, f.ker ≤ H.comap f | `std/group/homomorphism/image.b4m:theKernelOfAHomomorphismLiesInTheInverseImageOfEverySubgroup` | no | `lib/*/unitary.b4m` |
| `Subring.mem_iInf` | x ∈ ⨅ i, S i iff x ∈ S i for every i | `std/ring/subring.b4m:anElementLiesInAnIntersectionOfSubringsExactlyWhenItLiesInEach` | no | `lib/*/coprime-valuation.b4m` |
| `le_csInf_iff` | for a nonempty set bounded below, a ≤ sInf s iff a ≤ b for every b in s | `std/ordering.b4m:anElementIsAtLeastASetOfLowerBoundsInfimumExactlyWhenItIsAtLeastEveryMember` | no | `lib/*/first-minimum.b4m` |
| `Module.eval_apply_injective` | over a field, the evaluation map from a vector space to its double dual is injective | `std/field/vector/dual.b4m:aVectorIsDeterminedByTheValuesOfTheLinearFunctionalsOnIt` | no | `lib/*/unramified.b4m` |
| `PowerSeries.coeff_map` | the coefficient of the image of a power series under a ring homomorphism is the image of the coefficient | `std/ring/polynomial.b4m:theCoefficientOfAMappedPolynomialIsTheImageOfTheCoefficient` | no | `lib/*/unramified.b4m` |
| `Submodule.ker_mkQ` | the kernel of M → M ⧸ N is N | `std/ring/module/quotient.b4m:theKernelOfTheQuotientMapOfASubmoduleIsTheSubmodule` | no | `lib/*/unramified.b4m` |
| `Fin.snoc_last` | Fin.snoc p x (Fin.last n) = x | `std/function/sequence.b4m:theLastEntryOfAnExtensionByOneEntryIsTheAppendedEntry` | no | `lib/*/frame-action.b4m` |
| `Fin.forall_fin_succ'` | (∀ i : Fin (n+1), P i) ↔ (∀ i : Fin n, P i.castSucc) ∧ P (Fin.last n) | `std/function/sequence.b4m:aPropertyOfAllEntriesOfAFinitelyIndexedFamilyIsAPropertyOfTheInitialEntriesAndTheLastEntry` | no | `lib/*/frame-action.b4m` |
| `Matrix.mul_apply` | (A * B) i k = ∑ j, A i j * B j k | `std/matrix.b4m:theEntryOfAProductOfMatricesIsTheSumOfTheProductsOfTheEntries` | no | `lib/*/frame-action.b4m` |
| `Finset.sum_comm'` | for finsets s, t and s', t' with x ∈ s' ∧ y ∈ t' ↔ x ∈ s ∧ y ∈ t x ↔ ..., ∑ x ∈ s, ∑ y ∈ t x, f x y = ∑ y ∈ t', ∑ x ∈ s' y, f x y | `std/ring/sum.b4m:aSumOverARangeThatDependsOnTheIndexMayBeReindexedByTheDependency` | no | `lib/*/class-mean.b4m` |
| `QuotientGroup.eq` | (a : G ⧸ N) = b ↔ a⁻¹ * b ∈ N | `std/group/coset.b4m:twoElementsOfAQuotientGroupAreEqualExactlyWhenTheirQuotientLiesInTheSubgroup` | no | `lib/*/class-mean.b4m` |
| `Finset.sum_smul` | (∑ i ∈ s, f i) • x = ∑ i ∈ s, f i • x | `std/ring/module/combination.b4m:aSumOfScalarMultiplesIsTheSumOfTheScalarsActingOnTheVector` | no | `lib/*/class-mean.b4m` |
| `Rat.smul_def` | for a rational q and an element a of a division ring, q • a = (q : K) * a | `std/rational/module.b4m:aRationalScalarActsByMultiplicationByItsImage` | no | `lib/*/class-mean.b4m` |
| `Ideal.absNorm_span_singleton, coe_norm_int` | absNorm (span {y}) = |Norm y| for y in the ring of integers. | `std/field/number-field.b4m:theAbsoluteNormOfAPrincipalIdealIsTheAbsoluteValueOfTheNormOfItsGenerator` | no | lib/general/quad-field.b4m; |
| `equivOfTranscendenceBasis, IsAlgClosure.equivOfEquiv_algebraMap` | Algebraically closed fields over one base with transcendence bases in bijection are isomorphic by an isomorphism compatible with the base map. | `std/field/algebraic-closure.b4m:algebraicallyClosedFieldsWithTranscendenceBasesOfTheSameCardinalityAreIsomorphicOverTheBase` | no | lib/general/linear-algebra.b4m; |
| `Algebra.IsAlgebraic.cardinalMk_le_max` | #L ≤ max (#K, ℵ₀) for an algebraic extension L of K. | `std/field/algebraic.b4m:anAlgebraicExtensionHasAtMostAsManyElementsAsTheLargerOfTheBaseAndTheCountable` | no | lib/padic-hodge/period-rings.b4m; |
| `IsAlgClosed.exists_aeval_eq_zero` | Over an algebraically closed field, every polynomial of positive degree has a root. | `std/field/algebraic-closure.b4m:anAlgebraicallyClosedFieldContainsARootOfEveryNonconstantPolynomial` | no | lib/local-gl/label-degree.b4m; |
| `analyticOrderAt_ne_top, analyticOrderAt_eq_top_iff_eq_zero` | If f is analytic at s and not eventually zero, then f(z) = (z − s)^n g(z) near s with g analytic at s and g(s) ≠ 0, n the analytic order. | `std/complex/analytic.b4m:anAnalyticFunctionNotIdenticallyZeroFactorsAsAPowerTimesANonvanishingAnalyticFunction` | no | lib/analytic/landau.b4m; |
| `Finset.card_congr` | A bijection between finite types gives equal cardinalities. | `std/set/finite.b4m:equivalentFiniteTypesHaveTheSameCardinality` | no | lib/general/combinatorics.b4m; |
| `mk_quotient_le, mk_set_le` | #(α/~) ≤ #α, and #s ≤ #α for a subset s; |ℕ → ℚ| = 𝔠. | `std/set/cardinality.b4m:aQuotientAndASubsetHaveAtMostTheCardinalityOfTheAmbientSet` | no | lib/padic-hodge/period-rings.b4m; |
| `Nat.cast_div_charZero` | If m divides n, the cast of n / m equals the cast of n over the cast of m in a field of characteristic zero. | `std/rational.b4m:theCastOfAnExactNaturalQuotientIsTheQuotientOfTheCastsInCharacteristicZero` | no | lib/gln/dual.b4m; |
| `Nat.cast_prod` | The image in a commutative semiring of a finite product of naturals is the product of the images. | `std/ring.b4m:theCastOfAProductIsTheProductOfTheCasts` | no | lib/general/algebra.b4m; |
| `apply_eq_zero_iff, IsCoprime.mul_right` | χ(n) = 0 exactly when n is not coprime to the modulus; n coprime to M and to N is coprime to M·N. | `std/theories/dirichlet/character.b4m:aCharacterVanishesExactlyOnTheIntegersNotCoprimeToTheModulus` | no | lib/analytic/landau.b4m; |
| `chineseRemainder` | For coprime m and n and residues a mod m, b mod n, some natural number is a mod m and b mod n. | `std/integer/chinese-remainder.b4m:theChineseRemainderTheoremForCoprimeModuli` | no | lib/analytic/landau.b4m; |
| `IsPrimitive.completedLFunction_one_sub, conductor_inv` | For a primitive character χ, completedL(1 − s, χ⁻¹) is the root number times completedL(s, χ), and χ⁻¹ has the same conductor. | `std/theories/dirichlet/lfunction.b4m:theCompletedLFunctionOfAPrimitiveCharacterSatisfiesTheFunctionalEquation` | no | lib/general/number-theory.b4m; |
| `Cardinal.mk_complex` | #ℂ = 𝔠. | `std/set/cardinality.b4m:theComplexNumbersHaveTheCardinalityOfTheContinuum` | no | lib/padic-hodge/period-rings.b4m; |
| `Complex.mul_conj'` | z · conj z = ‖z‖^2. | `std/complex/modulus.b4m:aComplexNumberTimesItsConjugateIsTheSquareOfItsNorm` | no | lib/general/quad-field.b4m; |
| `star_mulVec_dotProduct, star_dotProduct` | star v ⬝ (A v) is the star of (A^H v) ⬝ v, and star (u ⬝ v) = star v ⬝ star u. | `std/matrix.b4m:theConjugateTransposeMovesAcrossTheDotProduct` | no | lib/general/analysis.b4m; |
| `IntegrableOn.const_mul` | If f is integrable on S, so is C · f. | `std/real/integral.b4m:aConstantMultipleOfAnIntegrableFunctionIsIntegrable` | no | lib/analytic/landau.b4m; |
| `Rat.finrank` | The degree of ℚ(ζ_N) over ℚ is φ(N). | `std/field/cyclotomic.b4m:theCyclotomicFieldOfTheRationalsHasDegreeTheTotient` | no | lib/class-field/places.b4m; |
| `Matrix.det_diagonal` | det (diagonal d) = ∏ d i. | `std/matrix.b4m:theDeterminantOfADiagonalMatrixIsTheProductOfItsEntries` | no | lib/general/algebra.b4m; |
| `det_eq_prod_roots_charpoly, eval_charpoly` | det A is the product of the roots, with multiplicity, of the characteristic polynomial of A; the characteristic polynomial evaluates at l to det (l I − A). | `std/matrix.b4m:theDeterminantOfAComplexMatrixIsTheProductOfTheRootsOfItsCharacteristicPolynomial` | no | lib/general/analysis.b4m; |
| `Differentiable.analyticAt` | A function differentiable on ℂ is analytic at every point. | `std/complex/analytic.b4m:aFunctionDifferentiableOnTheComplexNumbersIsAnalyticAtEveryPoint` | no | lib/analytic/landau.b4m; |
| `IntegrableOn.mono', ae_restrict_of_forall_mem` | A measurable f with ‖f‖ ≤ g almost everywhere on S and g integrable on S is integrable on S. | `std/real/integral.b4m:aMeasurableFunctionDominatedByAnIntegrableFunctionIsIntegrable` | no | lib/analytic/landau.b4m; lib/analytic/landau.b4m; |
| `integrableOn_exp_mul_Ioi, integrableOn_exp_mul_complex_Ioi` | For a rate a with Re a < 0 and a base point c, the function x ↦ e^(a x) is integrable on (c, ∞). | `std/real/integral.b4m:anExponentialWithANegativeRateIsIntegrableOnAHalfLine` | no | lib/analytic/landau.b4m; lib/analytic/landau.b4m; lib/analytic/landau.b4m; |
| `integral_exp_mul_complex_Ioi` | For Re a < 0, ∫ over (c, ∞) of e^(a t) dt = −e^(a c) / a. | `std/real/integral.b4m:theIntegralOfAnExponentialWithANegativeRateOnAHalfLineIsMinusTheReciprocalOfTheRate` | no | lib/analytic/landau.b4m; lib/analytic/landau.b4m; |
| `Finset.induction_on_max_value` | If p holds of ∅ and passes from s to s ∪ {a} whenever f x ≤ f a for x ∈ s, then p holds of every finite set. | `std/set/finite.b4m:anInductionOnAFiniteSetAddingElementsOfIncreasingValueProvesAStatementForTheSet` | no | lib/general/number-theory.b4m; |
| `Finsupp.sum_fintype` | For a finitely supported function on a finite type, Finsupp.sum is the sum over all indices. | `std/set/finite.b4m:aFinitelySupportedSumOverAFiniteTypeIsTheFullSum` | no | lib/general/groups.b4m; lib/general/groups.b4m; |
| `finrank_fixedFieldOf` | For a subgroup H of a finite Galois group, the degree of the fixed field over the base is the index of H. | `std/field/galois.b4m:theDegreeOfTheFixedFieldIsTheIndexOfTheFixingSubgroup` | no | lib/class-field/places.b4m; |
| `eq_top_of_card_eq` | A subgroup of a finite group with as many elements as the group is the whole group. | `std/group/subgroup.b4m:aSubgroupWhoseCardinalityIsThatOfAFiniteGroupIsTheWholeGroup` | no | lib/class-field/places.b4m; |
| `IsIdempotentElem.map` | A monoid homomorphism maps an idempotent to an idempotent. | `std/ring/homomorphism.b4m:aRingHomomorphismMapsAnIdempotentToAnIdempotent` | no | lib/general/groups.b4m; |
| `changeLevel_eq_cast_of_dvd', MulChar.mul_apply` | The character mod M·N induced by a character mod N takes at an n coprime to M·N the value of the original at n; a product of characters takes the product of the values. | `std/theories/dirichlet/character.b4m:aCharacterInducedToAMultipleModulusAgreesWithTheOriginalOnArgumentsCoprimeToTheMultiple` | no | lib/analytic/landau.b4m; |
| `LFunction_changeLevel` | For a character induced from a primitive ψ, L(s, χ) = L(s, ψ) times the Euler factors at the primes dividing the modulus but not the conductor. | `std/theories/dirichlet/lfunction.b4m:theLFunctionOfAnInducedCharacterIsTheLFunctionOfTheOriginal` | no | lib/general/number-theory.b4m; |
| `Valuation.Integers.mem_of_integral, IsIntegral.tower_top` | In an ultrametric normed field the valuation ring is integrally closed, so an element integral over the integers lies in it; integrality over ℤ passes to integrality over any subring. | `std/field/valuation.b4m:anElementIntegralOverTheIntegersHasNormAtMostOneInAnUltrametricField` | no | lib/class-field/places.b4m; |
| `EqOn.iteratedDeriv_of_isOpen` | If f = g on an open set U and z ∈ U, the k-th iterated derivatives of f and g at z agree. | `std/complex/derivative.b4m:aFunctionEqualToAnotherOnAnOpenSetHasTheSameIteratedDerivativeThere` | no | lib/analytic/landau.b4m; |
| `index_ker, range_eq_top` | The index of the kernel is the cardinality of the range; the range is the whole group exactly when the map is surjective. | `std/group/first-isomorphism.b4m:theIndexOfTheKernelOfAHomomorphismIsTheCardinalityOfItsRange` | no | lib/class-field/places.b4m; |
| `LFunction_ne_zero_of_one_le_re` | For a nonprincipal character χ and Re s ≥ 1, L(s, χ) ≠ 0. | `std/theories/dirichlet/lfunction.b4m:theLFunctionOfANonprincipalCharacterHasNoZeroOnOrRightOfOne` | no | lib/analytic/landau.b4m; lib/analytic/landau.b4m; |
| `LFunction_eq_completed_div_gammaFactor` | L(s, χ) = completedL(s, χ) / gammaFactor(χ, s) where the gamma factor is nonzero. | `std/theories/dirichlet/lfunction.b4m:theLFunctionIsTheCompletedLFunctionOverTheGammaFactor` | no | lib/general/number-theory.b4m; |
| `differentiable_LFunction, differentiable_LFunctionTrivChar₁` | L(s, χ) is differentiable on ℂ for χ nonprincipal, and the continuation of (s − 1) L(s, 1) is differentiable on ℂ. | `std/theories/dirichlet/lfunction.b4m:theLFunctionOfANonprincipalCharacterAndTheTrivialCharacterWithItsPoleRemovedAreDifferentiable` | no | lib/analytic/landau.b4m; |
| `LSeriesHasSum_iff` | LSeriesHasSum f s a holds exactly when the series is summable at s and its sum is a. | `std/theories/dirichlet/lseries.b4m:aDirichletSeriesHasASumExactlyWhenItIsSummableAndTheValueIsTheSum` | no | lib/analytic/landau.b4m; |
| `mul_left_surjective` | For every g, h ↦ h g takes every value. | `std/group.b4m:leftMultiplicationByAGroupElementIsSurjective` | no | lib/general/number-theory.b4m; |
| `lintegral_tsum` | For measurable nonnegative functions f_k, ∫ ∑ f_k = ∑ ∫ f_k. | `std/real/integral.b4m:theIntegralOfASeriesOfNonnegativeFunctionsIsTheSeriesOfTheIntegrals` | no | lib/analytic/landau.b4m; |
| `meromorphicOrderAt_ne_top_of_isPreconnected` | A meromorphic function on a preconnected open set whose order at one point is not ⊤ has order not ⊤ at every point (identity theorem). | `std/complex/meromorphic.b4m:aMeromorphicFunctionVanishingOnAFrequentlyApproachedSetOfAConnectedOpenSetVanishesThroughout` | no | lib/analytic/landau.b4m; |
| `analyticOnNhd_complexMGF, integrable_pow_mul_exp_of_mem_interior_integrableExpSet` | The complex moment generating function of a measure is analytic on the interior of the set of real exponents where e^(x X) is integrable, and a power times the exponential is integrable there. | `std/probability/moment-generating.b4m:theMomentGeneratingFunctionIsAnalyticOnTheInteriorOfItsIntegrabilitySet` | no | lib/analytic/landau.b4m; |
| `iteratedDeriv_complexMGF` | On the interior of the integrability set, the k-th iterated derivative of the complex moment generating function is the integral of X^k e^(z X). | `std/probability/moment-generating.b4m:theIteratedDerivativeOfTheMomentGeneratingFunctionIsTheMomentIntegral` | no | lib/analytic/landau.b4m; lib/analytic/landau.b4m; |
| `length_le_of_injective, length_le_of_le_map` | If a linear map is injective, the length of the source is at most the length of the target. | `std/ring/module/length.b4m:aModuleThatInjectsIntoAnotherHasAtMostItsLength` | no | lib/general/algebra.b4m; |
| `exists_monic_irreducible_factor, Irreducible.natDegree_pos` | A nonconstant polynomial over a field has a monic irreducible factor, and an irreducible polynomial has positive degree. | `std/field/polynomial/irreducible.b4m:everyNonconstantPolynomialHasAMonicIrreducibleFactor` | no | lib/local-gl/label-degree.b4m; |
| `quadraticChar_exists_neg_one` | For an odd prime d the quadratic character of ZMod d takes the value −1 at some a. | `std/integer/legendre.b4m:anOddPrimeHasAQuadraticNonresidue` | no | lib/analytic/landau.b4m; |
| `PosSemidef.posDef_iff_det_ne_zero, re_dotProduct_pos, dotProduct_mulVec_nonneg` | A positive semidefinite matrix is positive definite exactly when its determinant is nonzero; a positive definite matrix has positive real part of the form at a nonzero vector; a positive semidefinite one is nonnegative. | `std/matrix/positive.b4m:aPositiveSemidefiniteMatrixOfNonzeroDeterminantIsPositiveDefinite` | no | lib/general/analysis.b4m; |
| `PiLp.norm_eq_of_L2, LinearIsometryEquiv.piLpCongrLeft` | In the L2 product, ‖v‖ = sqrt (∑ ‖v i‖^2); precomposition with a bijection of the index is an isometry. | `std/real/vector/inner-product.b4m:theNormOfAVectorOfAFiniteProductIsTheSquareRootOfTheSumOfSquaredNorms` | no | lib/general/groups.b4m; |
| `Finset.prod_boole, Finset.prod_univ_sum` | ∏ (if p i then 1 else 0) = if ∀ i, p i then 1 else 0; ∏ over i of ∑ over j of f i j = ∑ over choice functions of ∏ f i (c i). | `std/set/finite.b4m:aProductOfIndicatorsIsTheIndicatorOfTheConjunctionAndAProductOfSumsIsTheSumOverChoices` | no | lib/general/groups.b4m; |
| `Finset.prod_eq_zero` | If some factor of a finite product is zero, so is the product. | `std/ring.b4m:aFiniteProductWithAZeroFactorIsZero` | no | lib/general/groups.b4m; |
| `Submodule.norm_starProjection_apply_le` | ‖P v‖ ≤ ‖v‖ for an orthogonal projection P. | `std/real/vector/inner-product.b4m:anOrthogonalProjectionDoesNotIncreaseTheNorm` | no | lib/general/groups.b4m; |
| `Nat.cast_inv_le_one` | (n : ℝ)⁻¹ ≤ 1. | `std/real/exp.b4m:theReciprocalOfANonzeroNaturalNumberIsAtMostOne` | no | lib/gln/dual.b4m; |
| `RingHom.map_mulVec, map_star_complex` | σ (A v) = σ A · σ v componentwise; a ring homomorphism between complex fields commutes with star. | `std/matrix.b4m:aRingHomomorphismCommutesWithTheMatrixVectorProductAndWithConjugation` | no | lib/gln/schur-module.b4m; |
| `exists_mulVec_eq_zero_iff` | A matrix with determinant zero kills some nonzero vector. | `std/matrix.b4m:aRootOfTheCharacteristicPolynomialHasANonzeroEigenvector` | no | lib/general/analysis.b4m; |
| `Real.sqrt_le_iff` | sqrt x ≤ M exactly when 0 ≤ M and x ≤ M^2. | `std/real/exp.b4m:aNonnegativeNumberWhoseSquareRootIsAtMostABoundIsAtMostTheSquareOfTheBound` | no | lib/gln/dual.b4m; |
| `squarefree_mul_iff, natDegree_mul` | squarefree (p q) iff p and q are coprime and each squarefree; the degree of a product of nonzero polynomials is the sum of the degrees. | `std/field/polynomial/irreducible.b4m:aProductOfPolynomialsIsSquarefreeExactlyWhenTheFactorsAreSquarefreeAndCoprime` | no | lib/local-gl/label-degree.b4m; |
| `sum_mem, nsmul_mem` | A sum of elements of an additive submonoid lies in it, and so does a natural multiple. | `std/monoid/submonoid.b4m:aSubmonoidIsClosedUnderFiniteSumsAndNaturalMultiples` | no | lib/gln/dual.b4m; |
| `LinearMap.isSymmetricProjection_iff_eq_coe_starProjection` | A linear operator that is idempotent and symmetric is the orthogonal projection onto a subspace. | `std/real/vector/inner-product.b4m:aSymmetricIdempotentOperatorIsTheOrthogonalProjectionOntoASubspace` | no | lib/general/groups.b4m; |
| `hasSum_taylorSeries_on_ball, differentiableOn_dslope` | A function differentiable on a ball equals its Taylor series about the center at every point of the ball; the slope function of a differentiable function is differentiable. | `std/complex/taylor.b4m:aFunctionAnalyticOnABallHasAConvergentTaylorSeriesOnTheBall` | no | lib/analytic/landau.b4m; |
| `cardinal_eq_cardinal_transcendence_basis_of_aleph0_lt, aleph0_lt_continuum` | For an uncountable field over a countable ring, the transcendence basis has the cardinality of the field; the continuum exceeds ℵ₀. | `std/field/transcendence.b4m:anUncountableAlgebraicallyClosedFieldHasATranscendenceBasisOfItsCardinality` | no | lib/general/linear-algebra.b4m; |
| `exists_isTranscendenceBasis` | Every algebra over a commutative ring that is a domain has a transcendence basis. | `std/field/transcendence.b4m:everyFieldExtensionHasATranscendenceBasis` | no | lib/general/linear-algebra.b4m; |
| `LFunctionTrivChar₁_apply_one_ne_zero` | The continuation of (s − 1) L(s, 1) is nonzero at s = 1. | `std/theories/dirichlet/lfunction.b4m:theLFunctionOfTheTrivialCharacterWithItsPoleRemovedIsNonzeroAtOne` | no | lib/analytic/landau.b4m; |
| `continuum_le_cardinal_of_module` | A nontrivial module over ℚ_[p] has cardinality at least 𝔠. | `std/padic.b4m:aVectorSpaceOverThePadicNumbersHasAtLeastTheContinuumManyElements` | no | lib/padic-hodge/period-rings.b4m; |
| `LSeries_twist_vonMangoldt_eq, deriv_LFunctionTrivChar₁_apply_of_ne_one, deriv_LFunction_eq_deriv_LSeries, LFunction_eq_LSeries` | For Re s > 1, ∑ χ(n) Λ(n) n^(−s) = −L'(s, χ)/L(s, χ), with the trivial character's pole removed; L equals its series and L' the derivative of its series there. | `std/theories/dirichlet/lfunction.b4m:theTwistedVonMangoldtSeriesSumsToMinusTheLogarithmicDerivativeOfTheLFunction` | no | lib/analytic/landau.b4m; |
| `LSeriesSummable_twist_vonMangoldt` | For Re s > 1 the Dirichlet series of χ(n) Λ(n) is summable. | `std/theories/dirichlet/lfunction.b4m:theTwistedVonMangoldtSeriesIsSummableAboveTheCriticalLine` | no | lib/analytic/landau.b4m; |
| `integral_withDensity_eq_integral_smul, integrable_withDensity_iff_integrable_coe_smul` | For a measurable density w, f is integrable against μ.withDensity w exactly when w · f is integrable against μ, and the integrals agree. | `std/real/measure.b4m:theIntegralAgainstAMeasureWithADensityIsTheIntegralOfTheProduct` | no | lib/analytic/landau.b4m; |
| `continuous_finsetProd, Continuous.zpow, Continuous.units_map` | A finite product of continuous functions into a topological monoid is continuous; so are integer powers of continuous functions and the unit-map of a continuous monoid map. | `std/topology/continuity.b4m:aFiniteProductOfContinuousFunctionsIsContinuous` | no | lib/class-field, lib/general, lib/galois-rep, lib/local-gl |
| `Subgroup.isOpen_mono` | A subgroup of a topological group that contains an open subgroup is open. | `std/topology/group.b4m:aSubgroupContainingAnOpenSubgroupIsOpen` | no | lib/class-field, lib/general, lib/galois-rep, lib/local-gl |
| `Pi.monoidHomMulEquiv` | Homomorphisms out of a finite product of commutative monoids correspond to families of homomorphisms on the factors. | `std/group/product.b4m:aHomomorphismOutOfAFiniteProductOfGroupsIsAProductOfHomomorphismsOnTheFactors` | no | lib/class-field, lib/general, lib/galois-rep, lib/local-gl |
| `Finset.prod_attach` | ∏ over s.attach of f ↑x equals ∏ over s of f. | `std/set/finite.b4m:aFiniteProductOverTheAttachedSubtypeOfASetIsTheProductOverTheSet` | no | lib/class-field, lib/general, lib/galois-rep, lib/local-gl |
| `unitary.mem_iff_star_mul_self` | x lies in the unitary submonoid exactly when star x · x = 1. | `std/ring/star.b4m:anElementOfAStarMonoidIsUnitaryExactlyWhenStarTimesItIsOne` | no | lib/class-field, lib/general, lib/galois-rep, lib/local-gl |
| `biInf_mono` | If S ⊆ T then the infimum over i ∈ T of f i is at most the infimum over i ∈ S. | `std/set/lattice.b4m:aMeetOverASmallerIndexSetIsLarger` | no | lib/class-field, lib/general, lib/galois-rep, lib/local-gl |
| `Subring.mem_units_iff` | A unit of the ambient ring lies in the unit group of a subring exactly when it and its inverse lie in the subring. | `std/ring/subring.b4m:anElementOfASubringIsAUnitOfTheSubringExactlyWhenItAndItsInverseLieInTheSubring` | no | lib/class-field, lib/general, lib/galois-rep, lib/local-gl |
| `mabs_le_one, mabs_le'` | ‖x‖ ≤ 1 exactly when the valuation of x is at most one; ‖x‖ ≤ r exactly when the valuation of x is at most the corresponding value. | `std/field/valuation.b4m:anElementOfAValuedFieldHasNormAtMostOneExactlyWhenItsValuationIsAtMostOne` | no | lib/class-field, lib/general, lib/galois-rep, lib/local-gl |
| `Valuation.Integers.dvd_iff_le` | In a valuation ring x divides y exactly when the valuation of y is at most that of x. | `std/field/valuation.b4m:divisibilityInAValuationRingIsComparisonOfValuations` | no | lib/class-field, lib/general, lib/galois-rep, lib/local-gl |
| `RingHom.map_det` | f (det M) = det (f M) entrywise. | `std/matrix.b4m:aRingHomomorphismCommutesWithTheDeterminant` | no | lib/class-field, lib/general, lib/galois-rep, lib/local-gl |
| `Submodule.span_le, Submodule.subset_span` | span s ≤ N exactly when s ⊆ N, and s ⊆ span s. | `std/ring/module.b4m:aSubmoduleSpannedByASetIsBelowAnySubmoduleContainingTheSet` | no | lib/class-field, lib/general, lib/galois-rep, lib/local-gl |
| `Equivalence.quot_mk_eq_iff` | For an equivalence relation r, ⟦a⟧ = ⟦b⟧ exactly when r a b. | `std/equivalence.b4m:aQuotientByAnEquivalenceRelationIdentifiesTwoClassesExactlyWhenTheyAreRelated` | no | lib/class-field, lib/general, lib/galois-rep, lib/local-gl |
| `Real.exp_add`, `Real.exp_nonneg` | exp(x + y) = exp x · exp y, and exp x ≥ 0 | `std/real/exp.b4m:theExponentialOfASumIsTheProductOfTheExponentialsAndIsNonnegative` | no | `mathlib-l3.b4m` |
| `mul_le_mul` | if a ≤ b, c ≤ d, 0 ≤ c and 0 ≤ b then a·c ≤ b·d | `std/field/ordering.b4m:aProductOfNonnegativeBoundedFactorsIsBoundedByTheProductOfTheBounds` | no | `mathlib-l3.b4m` |
| `mul_mul_mul_comm` | in a commutative ring (a·b)·(c·d) = (a·c)·(b·d) | `std/ring/commutative.b4m:aProductOfTwoProductsRegroupsAsTheProductOfTheCrossProducts` | no | `mathlib-l3.b4m` |
| `sum_inner`, `inner_sum` | the inner product of two finite sums of vectors is the double sum of the inner products of the terms | `std/field/vector.b4m:theInnerProductOfFiniteSumsIsTheDoubleSumOfTheInnerProducts` | no | `mathlib-l3.b4m` |
| `Group.mulLeft_bijective` | for a group element a, the map x ↦ a·x is a bijection of the group | `std/group/action.b4m:leftMultiplicationByAGroupElementIsABijection` | no | `mathlib-l3.b4m` |
| `exists_maximalFor_of_wellFoundedGT` | for a function from a nonempty type whose order is well-founded upward, with values bounded above, some argument maximises a property that holds somewhere | `std/ordering.b4m:aBoundedFamilyOnAWellFoundedOrderHasAMaximalMember` | no | `mathlib-l3.b4m` |
| `Submodule.finrank_quotient_add_finrank`, `Submodule.finrank_quotient_le`, `Submodule.quotientQuotientEquivQuotientSup`, `LinearEquiv.finrank_eq` | dim(V/F) + dim F = dim V, dim(V/F) ≤ dim V, and (V/F)/(G/F) ≅ V/(F ⊔ G) for F ≤ G, so the dimensions agree | `std/field/vector/dimension.b4m:theDimensionOfAQuotientOfAFiniteDimensionalSpaceIsTheDifferenceOfTheDimensions` | no | `mathlib-l3.b4m` |
| `LinearMap.range_comp`, `LinearMap.ker_comp`, `Submodule.ker_mkQ`, `LinearMap.index_eq_of_finiteDimensional` | range(g∘f) is the image of range f under g, ker(g∘f) is the preimage of ker g, the kernel of the quotient map is the subspace, and the index of a linear map of finite-dimensional spaces is dim(domain) − dim(range) | `std/field/vector/dimension.b4m:theRangeAndKernelOfACompositeWithAQuotientMapAreTheExpectedSubspaces` | no | `mathlib-l3.b4m` |
| `Finset.card_insert_le` | #(insert a s) ≤ #s + 1 | `std/set/finite.b4m:aSetWithOneElementInsertedHasAtMostOneMoreElement` | no | `mathlib-l3.b4m` |
| `Real.log_div`, `Real.log_le_sub_one_of_pos` | log(x / y) = log x − log y for x, y ≠ 0, and log x ≤ x − 1 for x > 0 | `std/real/exp.b4m:theLogarithmOfAQuotientIsTheDifferenceOfTheLogarithmsAndIsAtMostTheArgumentMinusOne` | no | `mathlib-l3.b4m` |
| `exists_fun_fin_finrank_span_eq` | if S spans a finite-dimensional space of dimension d, some family of members of S indexed by Fin d is linearly independent and spans the same space | `std/field/vector/basis.b4m:aSpanningSetOfAFiniteDimensionalSpaceContainsALinearlyIndependentFamilyIndexedByTheDimensionThatSpansIt` | no | `mathlib-l3.b4m` |
| `linearIndependent_span`, `LinearIndependent.sumElim_of_quotient` | a linearly independent family y is linearly independent as a family in its own span, and y together with lifts to the ambient space of a linearly independent family in the quotient by the span of y is linearly independent | `std/field/vector/independence.b4m:aLinearlyIndependentFamilyAndALiftOfALinearlyIndependentFamilyOfAQuotientAreLinearlyIndependentTogether` | no | `mathlib-l3.b4m` |
| `Submodule.span_image`, `Submodule.range_mkQ`, `finrank_span_eq_card` | the span of the image of a set under a linear map is the image of its span, the quotient map is onto, and a linearly independent family of n vectors spans a space of dimension n | `std/field/vector/dimension.b4m:theImageOfASpanUnderTheQuotientMapIsTheSpanOfTheImageAndAFamilySpansItsOwnDimension` | no | `mathlib-l3.b4m` |
| `stdOrthonormalBasis` | a finite-dimensional subspace of an inner product space has an orthonormal basis indexed by Fin of its dimension | `std/field/vector/inner-product.b4m:aFiniteDimensionalSubspaceOfAnInnerProductSpaceHasAnOrthonormalBasisIndexedByItsDimension` | no | `mathlib-l3.b4m` |
| `OrthonormalBasis.sum_sq_norm_inner_right`, `OrthonormalBasis.sum_sq_norm_inner_left` | for an orthonormal basis b, the sum over i of the squared absolute value of ⟨b i, x⟩ is ‖x‖² | `std/field/vector/inner-product.b4m:theSumOfTheSquaredInnerProductsWithAnOrthonormalBasisIsTheSquaredNorm` | no | `mathlib-l3.b4m` |
| `Orthonormal.sum_inner_products_le` | Bessel inequality: for an orthonormal family e, the sum of the squared absolute value of ⟨e i, x⟩ is at most ‖x‖² | `std/field/vector/inner-product.b4m:theSumOfTheSquaredInnerProductsWithAnOrthonormalFamilyIsAtMostTheSquaredNorm` | no | `mathlib-l3.b4m` |
| `Submodule.norm_sq_eq_add_norm_sq_projection`, `Submodule.norm_starProjection_apply_le`, `Submodule.starProjection`, `LinearMap.sub_mem_ker_iff` | ‖x‖² = ‖p x‖² + ‖x − p x‖² for the orthogonal projection p onto a subspace, and ‖p x‖ ≤ ‖x‖ | `std/field/vector/inner-product.b4m:theSquaredNormOfAVectorIsTheSumOfTheSquaredNormsOfItsOrthogonalProjectionAndTheDifference` | no | `mathlib-l3.b4m` |
| `LinearMap.trace_eq_sum_inner`, `LinearMap.trace_comp_comm'` | trace of an endomorphism on an inner product space is the sum of ⟨b i, T (b i)⟩ over an orthonormal basis, and trace(f∘g) = trace(g∘f) | `std/matrix.b4m:theTraceOfAnOperatorIsTheSumOfTheDiagonalInnerProductsAndTheTraceOfACompositeCommutes` | no | `mathlib-l3.b4m` |
| `Finite.ciInf_le` | for a finite family of reals indexed by a finite type, the infimum is at most every member | `std/ordering.b4m:theInfimumOfAFiniteFamilyIsAtMostEachMember` | no | `mathlib-l3.b4m` |
| `Matrix.det_mul`, `Matrix.det_mul_right_comm`, `Matrix.det_diagonal` | det(A·B) = det A · det B, det(A·B·C) = det(A·C·B), and the determinant of a diagonal matrix is the product of its diagonal entries | `std/matrix.b4m:theDeterminantOfAProductOfMatricesIsTheProductOfTheDeterminants` | no | `mathlib-l3.b4m` |
| `norm_mul`, `norm_prod` | in a normed field the norm of a finite product is the product of the norms | `std/field/valuation.b4m:theNormOfAFiniteProductIsTheProductOfTheNorms` | no | `mathlib-l3.b4m` |
| `Submodule.mem_span_range_iff_exists_fun` | v lies in the span of the range of a family e over a finite index set exactly when v = ∑ c i • e i for some coefficients c | `std/ring/module.b4m:aMemberOfTheSpanOfAFamilyIsALinearCombinationOfTheFamilyWithCoefficientsIndexedByTheIndexSet` | no | `mathlib-l3.b4m` |
| `Real.exp_neg`, `Real.exp_nat_mul` | exp(−x) = (exp x)⁻¹ and exp(n·x) = (exp x)^n | `std/real/exp.b4m:theExponentialOfANegativeIsTheReciprocalAndTheExponentialOfANaturalMultipleIsThePower` | no | `mathlib-l3.b4m` |
| `Polynomial.coeff_sum` | the k-th coefficient of a finite sum of polynomials is the sum of the k-th coefficients | `std/ring/polynomial.b4m:theCoefficientOfAFiniteSumOfPolynomialsIsTheSumOfTheCoefficients` | no | `mathlib-l3.b4m` |
| `gciMapComap`, `GaloisCoinsertion.l_le_l_iff` | for an injective linear map f, M ≤ N holds exactly when the preimage of the span of the image of M is below the preimage of the span of the image of N | `std/ring/module.b4m:aSubmoduleIsBelowAnotherExactlyWhenTheirPreimagesUnderAnInjectiveMapAre` | no | `mathlib-l3.b4m` |
| `Submodule.span_le` | span S ≤ N exactly when S ⊆ N | `std/ring/module.b4m:aSpanIsBelowASubmoduleContainingTheGenerators` | no | `mathlib-l3.b4m` |
| `Finset.sum_Ioc_succ_top`, `Finset.Ioc_self`, `Finset.Ioo_insert_right` | the sum over (p, n+1] is the sum over (p, n] plus the term at n+1, (a, a] is empty, and inserting b into (a, b) gives (a, b] | `std/peano/sum.b4m:theSumOfAFunctionOverAnIntervalOpenOnTheLeftExtendsByTheTopTermAndTheEmptyIntervalIsEmpty` | no | `mathlib-l3.b4m` |
| Mathlib `Nat.choose_le_pow` | choose n r ≤ n ^ r. | `std/peano/binomial.b4m:aBinomialCoefficientIsAtMostThePowerOfItsTop` | no | `new/filling/degree-bounds.b4m` |
| Mathlib `Nat.choose_symm_add` | choose (m + n) m = choose (m + n) n. | `std/peano/binomial.b4m:aBinomialCoefficientOfASumIsSymmetric` | no | `new/filling/degree-bounds.b4m` |
| Mathlib `zero_lt_iff` | In a canonically ordered additive monoid, 0 < a if and only if a ≠ 0. | `std/monoid/ordering.b4m:aCanonicallyOrderedElementIsPositiveExactlyWhenItIsNonzero` | no | `new/filling/box-partition.b4m` |
| Mathlib `MulChar.ne_one_iff` | A multiplicative character χ of a commutative ring R is not the trivial character exactly when χ a ≠ 1 for some unit a of R. | `std/group/character.b4m:aCharacterIsNontrivialExactlyWhenSomeUnitHasAValueOtherThanOne` | no | `new/exchange/cost-of-squares.b4m` |
| Mathlib `ContinuousLinearMap.map_tsum` | For a continuous linear map L and a summable f, L (∑' i, f i) = ∑' i, L (f i). | `std/real/sequence/series.b4m:aContinuousLinearMapCommutesWithASummableSeries` | no | `new/filling/amplitude-sums.b4m` |
| Mathlib `MeasureTheory.eval_integral_piLp` | For an integrable f into a finite-dimensional Euclidean space, (∫ x, f x ∂μ) i = ∫ x, f x i ∂μ. | `std/real/integral.b4m:aCoordinateOfAnIntegralOfAVectorFunctionIsTheIntegralOfTheCoordinate` | no | `new/filling/amplitude-sums.b4m` |
| Mathlib `Nat.factorial_le_pow` | n ! ≤ n ^ n. | `std/peano/factorial.b4m:aFactorialIsAtMostThePowerOfItsArgument` | no | `new/filling/degree-bounds.b4m`, `new/filling/schur-test.b4m` |
| Mathlib `MeasureTheory.measurePreserving_mul_left` | For a left-invariant measure μ on a group, x ↦ g * x preserves μ. | `std/group/haar.b4m:aHaarMeasureIsPreservedByLeftTranslation` | no | `new/realplace/bessel-orthonormal.b4m` |
| Mathlib `LinearIsometry.inner_map_map` | A linear isometry j between inner product spaces satisfies ⟪j x, j y⟫ = ⟪x, y⟫. | `std/field/vector/inner-product.b4m:aLinearIsometryPreservesInnerProducts` | no | `new/exchange/triangle-norms.b4m` |
| Mathlib `neg_eq_self` | In a ring of characteristic zero, -a = a if and only if a = 0. | `std/ring/characteristic.b4m:aNumberIsItsOwnNegativeExactlyWhenItIsZero` | no | `new/filling/near-terms.b4m` |
| Mathlib `IsCompact.prod` | A product of compact sets is compact. | `std/topology/compact.b4m:aProductOfCompactSetsIsCompact` | no | `new/filling/setup.b4m` |
| Mathlib `Finset.prod_le_pow_card` | If f x ≤ n for every x ∈ s then s.prod f ≤ n ^ s.card. | `std/monoid/product.b4m:aProductOfFactorsAtMostTheBoundIsAtMostThePowerOfTheCount` | no | `new/filling/degree-bounds.b4m` |
| Mathlib `Set.Finite.pi'` | A product of finitely many finite sets is finite. | `std/set/finite.b4m:aProductOfFiniteSetsIsFinite` | no | `new/filling/setup.b4m` |
| Mathlib `Finset.prod_pos` | If f i > 0 for every i ∈ s then 0 < ∏ i ∈ s, f i. | `std/monoid/product.b4m:aProductOfPositivesIsPositive` | no | `new/filling/setup.b4m` |
| Mathlib `Finset.prod_div_distrib` | In a commutative division monoid, ∏ i ∈ s, f i / g i = (∏ i ∈ s, f i) / ∏ i ∈ s, g i. | `std/monoid/product.b4m:aProductOfQuotientsIsTheQuotientOfTheProducts` | no | `new/filling/degree-bounds.b4m`, `new/filling/schur-test.b4m` |
| Mathlib `Fintype.prod_sum, Fintype.sum_mul_sum` | ∏ i, ∑ j, f i j = ∑ over functions p of ∏ i, f i (p i), and (∑ i, f i) * (∑ j, g j) = ∑ i, ∑ j, f i * g j. | `std/ring/sum.b4m:aProductOfSumsIsTheSumOverChoiceFunctions` | no | `new/filling/lattice-chart.b4m` |
| Mathlib `Finset.prod_comm` | ∏ x ∈ s, ∏ y ∈ t, f x y = ∏ y ∈ t, ∏ x ∈ s, f x y. | `std/monoid/product.b4m:aProductOverAProductIndexCanBeTakenInEitherOrder` | no | `new/filling/degree-bounds.b4m` |
| Mathlib `Finset.prod_range_reflect` | ∏ j ∈ range n, f (n - 1 - j) = ∏ j ∈ range n, f j. | `std/monoid/product.b4m:aProductOverAReflectedRangeIsTheProductOverTheRange` | no | `new/filling/degree-bounds.b4m` |
| Mathlib `Finset.prod_eq_prod_Ico_succ_bot` | For a < b, ∏ k ∈ Ico a b, f k = f a * ∏ k ∈ Ico (a + 1) b, f k. | `std/monoid/product.b4m:aProductOverAnIntervalSplitsOffItsFirstFactor` | no | `new/exchange/triangle-norms.b4m` |
| Mathlib `Finset.prod_fin_eq_prod_range` | A product over Fin n of f ↑i equals the product over range n of f. | `std/monoid/product.b4m:aProductOverFinAgreesWithTheProductOverTheRange` | no | `new/filling/degree-bounds.b4m` |
| Mathlib `Finset.prod_congr_of_eq_on_inter` | If f = g on s₁ ∩ s₂, f x = 1 for x ∈ s₁ \ s₂ and g x = 1 for x ∈ s₂ \ s₁, then ∏ s₁ f = ∏ s₂ g. | `std/monoid/product.b4m:aProductOverTwoSetsWhoseFactorsAgreeOnTheIntersectionAgrees` | no | `new/filling/degree-bounds.b4m` |
| Mathlib `mul_mem_cancel_left, mul_mem_cancel_right` | For a subgroup H, if y ∈ H then x * y ∈ H exactly when x ∈ H, and if x ∈ H then x * y ∈ H exactly when y ∈ H. | `std/group/subgroup.b4m:aProductWithAMemberIsAMemberExactlyWhenTheOtherFactorIs` | no | `new/filling/amplitude-sums.b4m` |
| Mathlib `finprod_eq_single` | If f x = 1 for every x ≠ a, the finite product ∏ᶠ x, f x is f a. | `std/monoid/product.b4m:aProductWithAllButOneFactorTrivialIsThatFactor` | no | `new/exchange/cost-of-squares.b4m` |
| Mathlib `Fintype.prod_eq_single` | If f x = 1 for every x ≠ a then ∏ x, f x = f a. | `std/monoid/product.b4m:aProductWithAllButOneFactorTrivialOverAFiniteTypeIsThatFactor` | no | `new/filling/fixed-lines.b4m` |
| Mathlib `div_pos` | 0 < a and 0 < b give 0 < a / b. | `std/field/ordering.b4m:aQuotientOfPositivesIsPositive` | no | `new/filling/setup.b4m` |
| Mathlib `one_lt_inv_iff₀` | 1 < a⁻¹ if and only if 0 < a and a < 1. | `std/field/ordering.b4m:aReciprocalIsAboveOneExactlyWhenTheNumberIsInTheOpenUnitInterval` | no | `new/filling/fixed-lines.b4m` |
| Mathlib `StrictAnti.lt_iff_gt` | For a strictly decreasing f on a linear order, f a < f b if and only if b < a. | `std/function/sequence.b4m:aStrictlyDecreasingSequenceOrdersItsIndicesInReverse` | no | `new/exchange/algebraic-part-defs.b4m` |
| Mathlib `Set.Finite.subset` | A subset of a finite set is finite. | `std/set/finite.b4m:aSubsetOfAFiniteSetIsFinite` | no | `new/filling/setup.b4m` |
| Mathlib `Nat.sub_le` | n - m ≤ n for natural numbers. | `std/peano/ordering.b4m:aSubtractionOfNaturalsIsAtMostTheMinuend` | no | `new/filling/degree-bounds.b4m` |
| Mathlib `Finset.sum_add_distrib` | ∑ i ∈ s, (f i + g i) = ∑ i ∈ s, f i + ∑ i ∈ s, g i. | `std/ring/sum.b4m:aSumOfSumsIsTheSumOfTheSums` | no | `new/filling/schur-test.b4m` |
| Mathlib `Finset.sum_le_card_nsmul, Finset.card_biUnion_le_card_mul` | If each f x ≤ n on s then the sum is at most card s • n, and a union over s of sets of size at most m has size at most card s * m. | `std/ring/sum.b4m:aSumOfTermsAtMostABoundIsAtMostTheCountTimesTheBound` | no | `new/filling/fixed-lines.b4m` |
| Mathlib `Finset.sum_fiberwise_of_maps_to` | If g maps s into t then ∑ y ∈ t, ∑ x ∈ s with g x = y, f x = ∑ x ∈ s, f x. | `std/ring/sum.b4m:aSumOverTheFibresOfAMapIsTheSumOverTheTarget` | no | `new/filling/finite-system.b4m` |
| Mathlib `ENNReal.ofReal_inv_of_pos, ENNReal.ofReal_nsmul, ENNReal.ofReal_toReal, ENNReal.toReal_sum, ENNReal.toReal_mul, ENNReal.toReal_div` | The cast of a positive real's reciprocal is the reciprocal of the cast, the cast of a natural multiple is the multiple, and toReal respects finite sums, products and quotients of finite values. | `std/real/extended.b4m:anExtendedRealCastOfAReciprocalAndANaturalMultipleAreTheCast` | no | `new/filling/finite-system.b4m`, `new/filling/fixed-lines.b4m` |
| Mathlib `Equiv.iInf_congr, exists_lt_of_ciInf_lt` | For an equivalence e, ⨅ i, f (e i) = ⨅ j, f j; and if ⨅ i, f i < a for a nonempty bounded family then some f i < a. | `std/ordering.b4m:anInfimumOverAnEquivalentIndexSetIsTheSame` | no | `new/realplace/frame-norm.b4m` |
| Mathlib `ProbabilityTheory.IdentDistrib.integral_eq` | If f and g are identically distributed then ∫ f = ∫ g. | `std/real/integral.b4m:identicallyDistributedFunctionsHaveEqualIntegrals` | no | `new/realplace/bessel-orthonormal.b4m` |
| Mathlib `Matrix.posSemidef_gram` | The Gram matrix (⟪v i, v j⟫) of a finite family of vectors is positive semidefinite. | `std/matrix.b4m:theGramMatrixOfAFamilyOfVectorsIsPositiveSemidefinite` | no | `new/filling/finite-system.b4m` |
| Mathlib `MeasureTheory.integral_finsetSum, integral_const_mul, integral_complex_ofReal` | The integral of a finite sum of integrable functions is the sum of the integrals, constants pass through the integral, and the integral of a real function cast to ℂ is the cast of the integral. | `std/real/integral.b4m:theIntegralOfAFiniteSumIsTheSumOfTheIntegrals` | no | `new/realplace/bessel-orthonormal.b4m` |
| Mathlib `MeasureTheory.integral_tsum` | For countably many a.e.-strongly measurable f i with ∑' i, ∫⁻ a, ‖f i a‖ₑ ∂μ ≠ ∞, ∫ a, ∑' i, f i a ∂μ = ∑' i, ∫ a, f i a ∂μ. | `std/real/integral.b4m:theIntegralOfASeriesOfFunctionsIsTheSeriesOfTheIntegrals` | no | `new/filling/amplitude-sums.b4m` |
| Mathlib `NormedRing.inverse_continuousAt` | In a complete normed ring, ring inversion on units is continuous at 1. | `std/real/normed.b4m:theInverseOfAUnitIsContinuousAtOne` | no | `new/filling/finite-system.b4m` |
| Mathlib `Real.log_le_log_iff, Real.log_mul, Real.log_div` | For positive x, y: log x ≤ log y if and only if x ≤ y, log (x y) = log x + log y, log (x / y) = log x - log y. | `std/real/exp/analytic.b4m:theLogarithmIsMonotoneAndRespectsProductsAndQuotients` | no | `new/filling/schur-test.b4m` |
| Mathlib `Real.log_pow, Real.log_rpow, Real.log_sqrt, Real.log_inv, Real.log_one` | log (x ^ n) = n log x, log (x ^ y) = y log x for x > 0, log √x = log x / 2, log x⁻¹ = -log x, log 1 = 0. | `std/real/exp/analytic.b4m:theLogarithmOfAPowerIsTheExponentTimesTheLogarithm` | no | `new/filling/schur-test.b4m` |
| Mathlib `Real.log_nonneg` | 1 ≤ x gives 0 ≤ log x. | `std/real/exp/analytic.b4m:theLogarithmOfARealAtLeastOneIsNonnegative` | no | `new/filling/degree-bounds.b4m` |
| Mathlib `MeasureTheory.lintegral_add_compl, lintegral_indicator, lintegral_mul_const'` | For measurable s, ∫⁻ f = ∫⁻ over s of f + ∫⁻ over sᶜ of f, the integral of an indicator is the integral over the set, and a constant (not ∞) factor passes through the lower integral. | `std/real/measure.b4m:theLowerIntegralOverASetAndItsComplementIsTheTotal` | no | `new/filling/finite-system.b4m`, `new/filling/top-floor.b4m` |
| Mathlib `MeasureTheory.measure_iUnion_fintype_le, measure_mono, measure_mono_ae` | The measure of a finite union is at most the sum of the measures, and measure is monotone, also up to a null set. | `std/real/measure.b4m:theMeasureOfAFiniteUnionIsAtMostTheSumOfTheMeasures` | no | `new/filling/finite-system.b4m`, `new/filling/fixed-lines.b4m` |
| Mathlib `PiLp.norm_sq_eq_of_L2, PiLp.nnnorm_eq_of_L2` | In a Euclidean space ‖x‖² = ∑ i, ‖x i‖² and ‖x‖₊ = √(∑ i, ‖x i‖₊²). | `std/real/normed.b4m:theNormOfAnEuclideanVectorIsTheSquareRootOfTheSumOfTheSquaresOfTheCoordinates` | no | `new/filling/lattice-chart.b4m`, `new/realplace/bessel-orthonormal.b4m` |
| Mathlib `MeasureTheory.enorm_integral_le_lintegral_enorm` | ‖∫ a, f a ∂μ‖ₑ ≤ ∫⁻ a, ‖f a‖ₑ ∂μ. | `std/real/integral.b4m:theNormOfAnIntegralIsAtMostTheIntegralOfTheNorm` | no | `new/filling/amplitude-sums.b4m`, `new/filling/lattice-chart.b4m` |
| Mathlib `Finset.card_finsuppAntidiag_nat_eq_choose` | The number of finitely supported functions from a finite type of size d to ℕ with sum a is a binomial coefficient in a and d. | `std/peano/binomial.b4m:theNumberOfFunctionsWithAGivenSumIsABinomialCoefficient` | no | `new/filling/degree-bounds.b4m` |
| Mathlib `Matrix.l2_opNorm_mulVec, PiLp.norm_apply_le, Matrix.mulVec_sum` | ‖M *ᵥ v‖ ≤ ‖M‖ * ‖v‖ for the L² operator norm, a coordinate of a vector has norm at most the vector's norm, and M *ᵥ ∑ i, v i = ∑ i, M *ᵥ v i. | `std/matrix.b4m:theOperatorNormBoundsTheNormOfAMatrixVectorProduct` | no | `new/realplace/frame-norm.b4m` |
| Mathlib `Matrix.mulVec_mulVec` | M *ᵥ (N *ᵥ v) = (M * N) *ᵥ v. | `std/matrix.b4m:theProductOfAMatrixWithAProductMatrixAndAVectorIsTheIteratedProduct` | no | `new/filling/global-to-local.b4m` |
| Mathlib `Finset.prod_range_add_one_eq_factorial` | ∏ x ∈ range n, (x + 1) = n !. | `std/monoid/product.b4m:theProductOfTheSuccessorsBelowANumberIsItsFactorial` | no | `new/filling/degree-bounds.b4m` |
| Mathlib `Real.two_le_pi` | 2 ≤ π. | `std/real/trig.b4m:theRealNumberTwoIsAtMostPi` | no | `new/filling/schur-test.b4m` |
| Mathlib `star_mul, star_star` | star (x * y) = star y * star x and star (star x) = x in a star monoid. | `std/ring/star.b4m:theStarOfAProductIsTheReversedProductOfTheStars` | no | `new/filling/eichler-flag.b4m`, `new/filling/global-to-local.b4m` |
| Mathlib `norm_add_le` | ‖x + y‖ ≤ ‖x‖ + ‖y‖. | `std/real/normed.b4m:theTriangleInequalityForNorms` | no | `new/filling/schur-test.b4m` |
| Mathlib `two_mul_le_add_mul_sq, add_sq` | For ε > 0, 2 a b ≤ ε a² + ε⁻¹ b², and (a + b)² = a² + 2 a b + b². | `std/field/ordering.b4m:twiceAProductIsAtMostTheSumOfTheSquaresWeighted` | no | `new/filling/schur-test.b4m` |
| Mathlib `sq_eq_sq₀` | For 0 ≤ a and 0 ≤ b, a² = b² if and only if a = b. | `std/field/ordering.b4m:twoNonnegativesHaveEqualSquaresExactlyWhenTheyAreEqual` | no | `new/filling/lattice-chart.b4m` |
| `Finsupp.linearCombination_apply`, `Finsupp.sum_smul_index'`, `Finsupp.smul_sum` | the combination of a family with finitely supported coefficients r is the finite sum, over the support of r, of r x times the member at x, and a scalar passes inside | `std/ring/module/combination.b4m:aSumOverAFinitelySupportedFamilyIsTheCombinationOfItsTerms` | no | `mathlib-l5.b4m` |
| `Finsupp.single_apply`, `Finsupp.sum_single_index` | a coefficient family supported at one index x with value c has combination c times the member at x | `std/ring/module/combination.b4m:aSingleTermFamilyHasThatTermAsItsSum` | no | `mathlib-l5.b4m` |
| `Finsupp.sum_indicator_index` | the combination of the indicator of a finite set of a coefficient function is the sum over the set | `std/ring/module/combination.b4m:theSumOfAnIndicatorFamilyIsTheSumOverTheSet` | no | `mathlib-l5.b4m` |
| `map_sum`, `LinearMap.map_smul` | a linear map of a finite sum is the sum of the images, and of a scalar multiple is the scalar multiple of the image | `std/ring/module.b4m:aLinearMapCommutesWithFiniteSums` | no | `mathlib-l5.b4m` |
| `IsOfFinOrder.norm_eq_one` | a complex number of finite multiplicative order has absolute value one in every normed field it maps to | `std/complex/modulus.b4m:aComplexNumberOfFiniteOrderHasAbsoluteValueOne` | no | `mathlib-l5.b4m` |
| `MonoidHom.isOfFinOrder` | a monoid homomorphism sends an element of finite order to an element of finite order | `std/group/order.b4m:aMonoidMapCarriesAnElementOfFiniteOrderToOneOfFiniteOrder` | no | `mathlib-l5.b4m` |
| `norm_sum_le` | the absolute value of a finite sum of complex numbers is at most the sum of the absolute values | `std/complex/modulus.b4m:theNormOfAFiniteSumIsAtMostTheSumOfTheNorms` | no | `mathlib-l5.b4m` |
| `norm_mul_le` | the absolute value of a product of two complex numbers is at most the product of the absolute values | `std/complex/modulus.b4m:theNormOfAProductIsAtMostTheProductOfTheNorms` | no | `mathlib-l5.b4m` |
| `Finset.sum_comm` | a sum over a product of two finite sets may be taken in either order | `std/ring/sum.b4m:aDoubleSumOverFiniteSetsExchanges` | no | `mathlib-l5.b4m` |
| `Finset.mul_sum`, `Finset.sum_mul` | a finite sum multiplied on either side is the sum of the products | `std/ring/sum.b4m:aProductWithAFiniteSumIsTheSumOfTheProducts` | no | `mathlib-l5.b4m` |
| `Finset.sum_eq_zero`, `Finset.sum_filter_ne_zero` | a sum of terms that all vanish is zero, and a sum over a set equals the sum over its nonzero terms | `std/ring/sum.b4m:aSumOverASetIsTheSumOverItsNonzeroTerms` | no | `mathlib-l5.b4m` |
| `Subring.mul_mem`, `Subring.natCast_mem` | a subring contains the products of its members and the natural numbers | `std/ring/subring.b4m:aSubringIsClosedUnderProductsAndNaturalNumbers` | no | `mathlib-l5.b4m` |
| `Finset.sum_nonneg` | a finite sum of nonnegative reals is nonnegative | `std/real/sequence/finite-sum.b4m:aFiniteSumOfNonnegativeRealsIsNonnegative` | no | `mathlib-l5.b4m` |
| `ClassGroup.mk0_eq_one_iff` | a nonzero ideal is principal exactly when its class in the class group is one | `std/field/number-field/class-group.b4m:anIdealIsPrincipalExactlyWhenItsClassIsOne` | no | `mathlib-l5.b4m` |
| `map_mul` for `ClassGroup.mk0` | the class of a product of nonzero ideals is the product of their classes | `std/field/number-field/class-group.b4m:theClassOfAProductOfIdealsIsTheProductOfTheClasses` | no | `mathlib-l5.b4m` |
| `pow_injOn_Iio_orderOf` | the powers g^e with e below the order of g are pairwise distinct | `std/group/order.b4m:theFirstPowersBelowTheOrderAreDistinct` | no | `mathlib-l5.b4m` |
| `finFunctionFinEquiv` | strings of n digits below M correspond bijectively to the naturals below M^n | `std/peano/digits.b4m:thePositionalExpansionIsABijectionFromDigitStringsToTheIntegersBelowAPower` | no | `mathlib-l5.b4m` |
| `Finset.card_image_iff` | the image of a finite set under a map has as many elements as the set exactly when the map is injective on it | `std/set/finite.b4m:anImageHasTheCardinalityOfItsSourceExactlyWhenTheMapIsInjectiveOnIt` | no | `mathlib-l5.b4m` |
| `Nat.Prime.dvd_mul`, `Nat.Prime.dvd_of_dvd_pow` | a prime dividing a product divides a factor, and a prime dividing a power divides the base | `std/primes.b4m:aPrimeDividingAProductDividesAFactor` | no | `mathlib-l5.b4m` |
| `Nat.log_le_self` | the integer logarithm of a natural number is at most the number | `std/peano/log.b4m:theLogarithmOfANaturalNumberIsAtMostIt` | no | `mathlib-l5.b4m` |
| `Polynomial.natDegree_cyclotomic`, `Polynomial.natDegree_expand` | the cyclotomic polynomial of order n has degree the totient of n, and the expansion by a factor multiplies the degree by that factor | `std/field/polynomial/cyclotomic.b4m:theCyclotomicPolynomialAndItsExpansionHaveTheExpectedDegrees` | no | `mathlib-l5.b4m` |
| `NumberField.norm_embedding_eq` | the value of an infinite place at a field element is the absolute value of the complex embedding of the element | `std/field/number-field.b4m:theAbsoluteValueAtAnInfinitePlaceIsTheAbsoluteValueOfTheEmbedding` | no | `mathlib-l5.b4m` |
| `Nat.ModEq.of_mul_left` | a congruence modulo a product of two naturals holds modulo each factor | `std/integer/mod-n.b4m:aCongruenceModuloAProductHoldsModuloEachFactor` | no | `mathlib-l5.b4m` |
| `ZMod.natCast_eq_natCast_iff'` | two natural numbers have equal residues modulo n exactly when they are congruent modulo n | `std/integer/mod-n.b4m:twoNaturalNumbersHaveTheSameResidueExactlyWhenTheyAreCongruent` | no | `mathlib-l5.b4m` |
| `Finset.sum_div` | a finite sum divided by a nonzero constant is the sum of the quotients | `std/field/sum.b4m:aSumOverAFiniteSetDividedByAConstantIsTheSumOfTheQuotients` | no | `mathlib-l5.b4m` |
| `Finset.sum_congr_of_eq_on_inter` | two sums over finite sets are equal when the terms agree on the intersection and vanish off it | `std/ring/sum.b4m:sumsOverTwoSetsAgreeWhenTheirTermsAgreeOnTheIntersectionAndVanishOutsideIt` | no | `mathlib-l5.b4m` |
| `Real.log_prod` | the logarithm of a finite product of positive reals is the sum of the logarithms | `std/real/exp.b4m:theLogarithmOfAFiniteProductIsTheSumOfTheLogarithms` | no | `mathlib-l5.b4m` |
| `Nat.coprime_primes` | two primes are coprime exactly when they are distinct | `std/primes.b4m:distinctPrimesAreCoprime` | no | `mathlib-l5.b4m` |
| `Finset.prod_eq_single`, `Fintype.sum_eq_single` | a finite sum or product all of whose terms but one are neutral is that term | `std/ring/sum.b4m:aSumWithASingleNonzeroTermIsThatTerm` | no | `mathlib-l5.b4m` |
| `Fintype.sum_prod_type` | a sum over a product of two finite types is the iterated sum | `std/ring/sum.b4m:aSumOverAProductOfFiniteTypesIsTheIteratedSum` | no | `mathlib-l5.b4m` |
| `Equiv.tsum_eq`, `Function.Injective.tsum_eq` | a series is unchanged by reindexing along a bijection, and along an injection whose image contains the support | `std/complex/sequence/series.b4m:aSeriesIsUnchangedByReindexingByABijection` | no | `mathlib-l5.b4m` |
| `AddChar.map_add_eq_mul` | an additive character takes a sum to the product of the values | `std/group/character.b4m:anAdditiveCharacterSendsSumsToProducts` | no | `mathlib-l5.b4m` |
| `Matrix.isUnit_fromBlocks_zero₂₁'`, `Matrix.fromBlocks_toBlocks` | a matrix equal to the block matrix of its blocks with a zero lower left block is a unit exactly when both diagonal blocks are | `std/matrix.b4m:aBlockUpperTriangularMatrixIsInvertibleExactlyWhenItsDiagonalBlocksAre` | no | `mathlib-l5.b4m` |
| `Ideal.absNorm_mul`, `Ideal.absNorm_pow`, `Ideal.absNorm_eq_card` | the absolute norm is multiplicative on ideals and equals the cardinality of the residue ring | `std/field/number-field.b4m:theAbsoluteNormOfAProductOfIdealsIsTheProductOfTheNorms` | no | `mathlib-l5.b4m` |
| `ZMod.unitsMap_surjective`, `ZMod.unitsMap_val` | the reduction of the units modulo n onto the units modulo a divisor m is surjective and agrees with the reduction of the representatives | `std/integer/mod-n-units.b4m:theReductionOfUnitsModuloADivisorIsSurjective` | no | `mathlib-l5.b4m` |
| `ZMod.coe_int_isUnit_iff_isCoprime` | the residue of an integer is a unit modulo n exactly when the integer is coprime to n | `std/integer/mod-n-units.b4m:anIntegerIsAUnitModuloNExactlyWhenItIsCoprimeToN` | no | `mathlib-l5.b4m` |
| `Subgroup.card_mul_index` | the cardinality of a finite group is the cardinality of a subgroup times its index | `std/group/lagrange.b4m:theCardinalityOfAGroupIsTheCardinalityOfASubgroupTimesItsIndex` | no | `mathlib-l5.b4m` |
| `autEquivPow` | the Galois group of a cyclotomic extension by a primitive root of order n with irreducible cyclotomic polynomial is isomorphic to the units modulo n through the cyclotomic character | `std/field/galois/cyclotomic.b4m:theGaloisGroupOfACyclotomicExtensionIsTheGroupOfUnitsModuloTheOrder` | no | `mathlib-l5.b4m` |
| `riemannZeta_eq_inv_sub_mul` | the Riemann zeta function equals (s - 1)^-1 times (1 + (s - 1) times the zeta function with its pole removed) away from s = 1 | `std/complex/zeta.b4m:theRiemannZetaFunctionIsTheReciprocalOfSMinusOneTimesItsPoleRemovedVersion` | no | `mathlib-l5.b4m` |

New std files named: `std/theories/dirichlet/lfunction.b4m`, `std/theories/dirichlet/gauss-sum.b4m`, `std/complex/zeta.b4m`, `std/complex/mellin.b4m`, `std/real/measure.b4m`, `std/group/haar.b4m`, `std/integer/progression.b4m`, `std/field/number-field.b4m`, `std/field/number-field/minkowski.b4m`, `std/field/galois.b4m`, `std/field/integral.b4m`, `std/field/valuation.b4m`, `std/matrix.b4m`, `std/padic.b4m`. The other targets name existing std files. Mathlib results that are tactic or instance machinery (`simp` lemmas on definitions, `Finset.induction`, `forall_imp_iff_exists_imp`, `congrFun₂`) are not results and have no target.

### Path audit: open placement questions

The std targets above are reviewed against the std tree. Single-row files sit in the existing file that owns the topic; one topic has one file (`std/set/cardinality.b4m`, `std/real/vector/{norm,inner-product}.b4m`, `std/real/sequence/finite-sum.b4m`, `std/peano/binomial.b4m`, `std/integer/mod-n{,-units}.b4m`, `std/field/ordering.b4m`, `std/ordering.b4m`, `std/group/character.b4m`, `std/ring/{factor,polynomial,integral-domain}.b4m`, `std/real/{integer-cut,trig}.b4m`, `std/field/vector/dimension.b4m`). Still open for the owner of std:

- A target name already declared elsewhere in std, to be checked for generality before building: `aProductOfPositivesIsPositive` (`std/integer/ordering.b4m`), `aQuotientOfPositivesIsPositive` (`std/real/approximation.b4m`), `aPrimeDividingAProductDividesAFactor` (`std/rational/integer-product.b4m`).
- Three cyclotomic homes (`std/field/cyclotomic.b4m`, `std/field/galois/cyclotomic.b4m`, `std/field/polynomial/cyclotomic.b4m`): one per category, polynomial, field, Galois group.
- `std/complex/zeta.b4m` against `std/theories/dirichlet/lfunction.b4m`: the zeta function is the trivial-character L-function.
- `std/probability/moment-generating.b4m` is the only target under a new top-level `probability`; it may belong under `std/real/measure`.
- `std/matrix.b4m` carries 18 results; it is the one new top-level file with more than ten rows besides `std/field/valuation.b4m`, `std/ring/sum.b4m`, `std/monoid/product.b4m`, `std/real/integral.b4m`, `std/theories/dirichlet/lfunction.b4m`.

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
