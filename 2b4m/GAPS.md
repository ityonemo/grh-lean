# What `std` needs for the Lean GRH statements

Measured against `grh/src/Statements.lean`. LIBRARY means buildable in `std` as it stands;
DESIGN means a 2b4m question has to be answered first.

## Established by probing, not guessed

**The statement is EXPRESSIBLE.** `attempt-statement.b4m` writes `DirichletLZerosOnLine` with
`DirichletCharacter` and `lFunction` left opaque, and it checks. So nothing about 2b4m's logic
blocks the proposition — every obstacle is vocabulary. That bounds the problem.

**ℝ already has completeness** (`std/real.b4m:111`), a least-upper-bound axiom taking the set as
a predicate argument. That is the hardest foundation for any limit notion, and it is in place.

**`foldUpTo` is finite** (`std/sequence.b4m:66`): it recurses on the upper bound `k`, so
`foldUpTo(s, k)` is the first k terms. Nothing in `std` takes a limit.

| # | Needed | Lean uses | Kind | Status |
|---|---|---|---|---|
| 0 | `div` on a field | `/` | LIBRARY | **DONE** `79e4160` — every field had `recip`, none had `div` |
| 1 | `s.re` | `Complex.re` | LIBRARY | **present** — `std/complex.b4m:143` |
| 1b | `abs` on ℝ | `abs` | LIBRARY | **DONE** `bb6cf25` — absent; the ε–N condition needs it |
| 2 | Limit of a sequence | `Filter.Tendsto` | **DESIGN** | **DONE** — `std/real/limit.b4m`: ε–N `convergesTo`, `converges`, guarded `lim`, and UNIQUENESS proved |
| 3 | Infinite sum | `tsum`, `Summable` | **DESIGN** | needs 2 |
| 4 | Functions between TWO sorts | Lean's `→` | **DESIGN** | **DONE** — `std/function.b4m` is now genuinely two-sorted: `Left`/`Right` are independent parameters, so (ℤ/N)ˣ → ℂˣ is an ordinary function |
| 5 | Dirichlet character | `DirichletCharacter ℂ N` | LIBRARY | **unblocked** by 4; ℤ/N exists (`std/integer/mod-n.b4m`) |
| 6 | L-series | `LFunction` | LIBRARY | needs 3, 5 |
| 7 | Analytic continuation | `LFunction` IS the continuation | **DESIGN** | the hard one; the statement is about the CONTINUED function |
| 8 | `riemannZeta` | `riemannZeta` | LIBRARY | needs 6, 7 |
| 9 | Character primitivity | `IsPrimitive` | LIBRARY | needs 5 |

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

**UNIQUENESS IS PROVED** (`std/real/limit.b4m`, `aConvergentSequenceHasOneLimit`), so `lim`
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

**4 — a cross-sort function. CLOSED.** `std/function.b4m` is now a two-sorted theory over
`std/relation.b4m`'s `Left`/`Right` parameters, so a map between two different sorts is an
ordinary function and the `injective`/`surjective`/`invertible` corpus applies to it. The
workarounds once considered here (a predicate on pairs, or a per-modulus `oper` into ℂ) are no
longer needed. `std/function/homogeneous.b4m` is the parallel single-sorted construction, with
`Fn` PRIMITIVE — which is what makes `apply` total there.

**7 — analytic continuation.** Mathlib's `LFunction` is not the Dirichlet series; it is its
continuation to ℂ minus a pole. So `DirichletLZerosOnLine` quantifies over a function that
agrees with the series only on `re s > 1`. Stating that needs a notion of "the unique analytic
function agreeing with f on a region", which needs analyticity, which needs limits. **This is
where the exercise most likely stops, and saying so precisely is the valuable outcome.**

## As built

- **#2 limits — COMPLETE.** `std/real/sequence.b4m` is the ℕ-indexed sequence SORT alone
  (separate from any fold, for the reason `std/integer/sequence.b4m` is separate — one sequence
  can carry several folds). `std/real/limit.b4m` is the theory: `convergesTo` as the ε–N
  condition, `converges`, the guarded `lim`, two consumer theorems, and uniqueness. Three
  axioms, two of them definitional in all but syntax (a definition block cannot take a
  quantified body).
- **#0 `div`** — `std/field.b4m` (`79e4160`), a definition block with `divByItselfIsOne` and
  `divByOneIsItself`. Additive for the four models over `field`: a model maps what it uses.
- **#1b `abs`** — `std/real/abs.b4m` (`bb6cf25`), a two-arm definition block, four theorems. It
  owes NOTHING: its conditions are literal complements, so `consistency: _` discharges by the
  propositional route and `totality:` autodetects. Total and correctly so.

## What building those two taught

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

**`polynomial` needs `add`/`mul` AT A ROOT.** `neg(sub(b, a)) = sub(a, b)` is refused with "the
goal has no add/mul structure", even though it is ring algebra the tactic can do: state it with
a `ZERO +` on one side and absorb that in the next step. Also: `polynomial` resolves its ring
lemmas by BARE name in the NAMED THEORY's namespace, and expects `definitionOfSubtraction` —
which ℤ declares but ℝ spelled `subDefinition`, so no `polynomial(real)` goal could expand a
`sub` until ℝ grew a theorem under the conventional name.

**`tautology` cannot substitute an equation into another atom.** `abs(a) = neg(a)` beside
`less_than(abs(a), ZERO)` leaves both independent, and its countermodel says so explicitly. An
arm-by-arm `common_conclusion` with an explicit `rewrite` per arm is the shape that works. This
will recur throughout any ε–N reasoning.
