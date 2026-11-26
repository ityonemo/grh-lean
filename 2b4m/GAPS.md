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
| 2 | Limit of a sequence | `Filter.Tendsto` | **DESIGN** | foundation present (completeness); formulation open |
| 3 | Infinite sum | `tsum`, `Summable` | **DESIGN** | needs 2 |
| 4 | Functions between TWO sorts | Lean's `→` | **DESIGN** | `std/function.b4m` is single-sorted (PAINPOINTS #2) |
| 5 | Dirichlet character | `DirichletCharacter ℂ N` | LIBRARY | needs 4; ℤ/N exists (`std/integer/mod-n.b4m`) |
| 6 | L-series | `LFunction` | LIBRARY | needs 3, 5 |
| 7 | Analytic continuation | `LFunction` IS the continuation | **DESIGN** | the hard one; the statement is about the CONTINUED function |
| 8 | `riemannZeta` | `riemannZeta` | LIBRARY | needs 6, 7 |
| 9 | Character primitivity | `IsPrimitive` | LIBRARY | needs 5 |

## The open design questions, stated precisely

**2 — what is a limit, in a language with no totalizing functions?** `lim` is partial: a
sequence has one only when it converges. By the standing rule (memory
`no-totalizing-functions-in-std`) the guard belongs on the DECLARATION, so
`oper lim(s: Seq) => Real requires converges(s)` is the shape, with `converges` a predicate
defined by the ε–N condition. The alternative is relational (`isLimit(s, L)`), which
`std/integer/family-gcd.b4m` chose for gcd when a total fold was impossible — at the cost of an
existential and a threaded witness in every downstream theorem. **Which of those, and why, is
the first real decision.**

**4 — a cross-sort function.** PAINPOINTS #2 records that `std/function.b4m` is single-sorted,
so a map between two different sorts is not an `Fn`. A character is (ℤ/N)ˣ → ℂˣ, which is
exactly that shape. Possibly avoidable: a character could be a predicate on pairs, or ℤ/N could
be mapped into ℂ by a declared `oper` per modulus — both worth costing before building the
general machinery.

**7 — analytic continuation.** Mathlib's `LFunction` is not the Dirichlet series; it is its
continuation to ℂ minus a pole. So `DirichletLZerosOnLine` quantifies over a function that
agrees with the series only on `re s > 1`. Stating that needs a notion of "the unique analytic
function agreeing with f on a region", which needs analyticity, which needs limits. **This is
where the exercise most likely stops, and saying so precisely is the valuable outcome.**

## As built

- **#0 `div`** — `std/field.b4m` (`79e4160`), a definition block with `divByItselfIsOne` and
  `divByOneIsItself`. Additive for the four models over `field`: a model maps what it uses.
- **#1b `abs`** — `std/real/abs.b4m` (`bb6cf25`), a two-arm definition block, four theorems. It
  owes NOTHING: its conditions are literal complements, so `consistency: _` discharges by the
  propositional route and `totality:` autodetects. Total and correctly so.

## What building those two taught

**The `recip`/`gcd` distinction matters for #2.** `std/integer/family-gcd.b4m` went RELATIONAL
because a total `gcd` must invent `gcd(0, 0)` — the problem was TOTALIZATION, not partiality. A
limit is the other shape: `oper lim(s) => Real requires converges(s)` invents nothing, because
where the guard holds the value genuinely exists and is unique. So #2 should be a guarded
`oper`, like `recip` and `sqrt`, and the relational route is not the precedent it first appears
to be.

**ℝ's order has no asymmetry axiom** — irreflexivity, transitivity and trichotomy only. Derive
it at the instance needed.

**`tautology` cannot substitute an equation into another atom.** `abs(a) = neg(a)` beside
`less_than(abs(a), ZERO)` leaves both independent, and its countermodel says so explicitly. An
arm-by-arm `common_conclusion` with an explicit `rewrite` per arm is the shape that works. This
will recur throughout any ε–N reasoning.
