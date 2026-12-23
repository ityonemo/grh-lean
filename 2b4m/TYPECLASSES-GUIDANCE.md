# Typeclass hypotheses in the breakup

How a Lean statement that depends on instances (`[Field E] [CMType E] [WeilData E]`, `[NeZero N]`, `[Fact p.Prime]`,
`[NormedField F]`, `[MeasurableSpace X]`) is written in this tree. 2b4m has no instance resolution, no implicit
arguments, no parameterized sorts and no dependent types, so every instance is written down as one of four things. This
file is the rule for the descent, audit and repair waves; it adds to `WAVES.md` and does not replace it.

Every code block here is `2b4m check --draft`-clean as written (inside a file with the obvious aliases).

## The rule in one table

Classify the class, then the carrier, and read off the encoding.

| the Lean class | the carrier it sits on | encoding |
|---|---|---|
| a proposition about a ℕ, ℝ or ℂ value (`NeZero N`, `Fact p.Prime`, `Fact (0 < x)`, `Nonempty (Fin n)`) | a bound variable of a std sort | **antecedent** on that variable |
| a proposition about an object that already has a sort (`IsCMField E`, `StablyUnram E`, `IsTotallyComplex E`, `IsAlgClosed k`, `Finite k`, `IsHermUnit J`, `S.IsAdmissible`) | a bound variable | **predicate** on the object; written as an antecedent, or as a **predicated sort** when a Lean `variable` line puts it on a whole file |
| data, or data with laws (`WeilData E`, `SplittingChar E`, `PlaceEmbedding E`, `CMType E`, `CMBase E`, `PadicIso ℓ`, `PadicPlace p`, `Place A`, `TameLocalChar`, `SignFrame J ε`) | a bound variable | **bundled sort** with projection opers; the theorem quantifies over the bundle |
| structure on a carrier (`Field`, `CommRing`, `NumberField`, `Group`, `TopologicalSpace`, `NormedField`, `MeasurableSpace`, `MeasureSpace`, `Module`, `Category`) | **one fixed carrier** (ℂ, ℝ, ℤ, ℚ) | **nothing**: the statement uses that carrier's named opers; the instance is a `model` block in std |
| the same | **a bound variable** (`{F} [NormedField F]`, `(E) [Field E] [NumberField E]`) | **bundled sort** for the structure, plus an **element sort** with an owner projection where the statement mentions elements |
| the same, in a lemma whose every use is at a fixed carrier | the lemma's own abstract carrier | an **abstract theory file** (its sort is the carrier), reached through a `model` |
| `DecidableEq`, `Decidable`, `Inhabited` used only for a default, `Fintype` on a type that is already finite by its sort | any | **dropped**: no content in a classical first-order statement |
| `Fintype n` on an index type (`{n : Type} [Fintype n]`) | a bound variable | the index type is a `Nat` (its cardinality) or a bundled index sort; `Nonempty n` is `n != ZERO` |

A statement never loses a hypothesis because its predicate is opaque: the opaque predicate takes the objects as
parameters and the instance hypotheses are written outside it (see "Opaque predicates").

## 1. Propositional classes on values: antecedents

`[NeZero N]` is `N != ZERO`, `[Fact p.Prime]` is `isPrime(p)`, `[ThePrime p]` (a class extending `Fact p.Prime`, with
`p` an `outParam`) is `isPrime(p)` on the quantified `p`. The `outParam` only tells Lean's elaborator to read `p` off the
context; it has no content.

```2b4m
// `lemma foo (N p : ℕ) [NeZero N] [Fact p.Prime] : …`
hole arithmeticFormInternals: forall N, p: Nat; N != ZERO -> isPrimeNat(p) -> modulusBound(N, p)

theorem arithmeticForm: forall N, p: Nat; N != ZERO -> isPrimeNat(p) -> modulusBound(N, p)
proof
  @conclusion |
    forall N, p: Nat; N != ZERO -> isPrimeNat(p) -> modulusBound(N, p)
    [by cite arithmeticFormInternals]
qed
```

Instance antecedents come first, in the order the Lean binders list them, before the explicit hypotheses. No sort is
declared for "nonzero naturals" or "primes": std's arithmetic is stated over `Nat`, and a refined sort would put its
guard on every application.

## 2. Propositional classes on objects: a predicate, spelled as an antecedent or as a sort

`StablyUnram E` has one field, a proposition, so it is `pred isStablyUnramified(E: CMField)`
(`lib/adelic/coprime-valuation.b4m`). There are two spellings of a statement that assumes it, and **they are the same
formula**: a predicated sort is sugar, and `forall E: S; P(E)` with `sort S = CMField where q` is
`forall E: CMField; q(E) -> P(E)` to the kernel.

```2b4m
sort StablyUnramifiedCMField = CMField where isStablyUnramified

hole explicitFormInternals: forall E: CMField; isStablyUnramified(E) -> starNormHolds(E)
theorem explicitForm: forall E: CMField; isStablyUnramified(E) -> starNormHolds(E)
proof
  @conclusion |
    forall E: CMField; isStablyUnramified(E) -> starNormHolds(E)
    [by cite explicitFormInternals]
qed

hole sortFormInternals: forall E: StablyUnramifiedCMField; traceHolds(E)
theorem sortForm: forall E: StablyUnramifiedCMField; traceHolds(E)
proof
  @conclusion |
    forall E: StablyUnramifiedCMField; traceHolds(E)
    [by cite sortFormInternals]
qed
```

A consumer in another file may restate either theorem in the other spelling, and a hole's antecedent written one way
accepts a step written the other way:

```2b4m
hole consumerTheoremInternals:
  (forall E: StablyUnramifiedCMField; starNormHolds(E)) ->
  (forall E: CMField; isStablyUnramified(E) -> traceHolds(E)) ->
  (forall W: WeilData; thetaIsInvariant(W)) ->
  forall W: WeilData; liftHolds(W)

theorem consumerTheorem: forall W: WeilData; liftHolds(W)
proof
  @star-norm |
    forall E: StablyUnramifiedCMField; starNormHolds(E)
    [using theory(lib) explicitForm]
  @trace |
    forall E: CMField; isStablyUnramified(E) -> traceHolds(E)
    [using theory(lib) sortForm]
  @theta |
    forall W: WeilData; thetaIsInvariant(W)
    [using theory(lib) bundledForm]
  @conclusion |
    forall W: WeilData; liftHolds(W)
    [using specialize consumerTheoremInternals star-norm trace theta]
qed
```

So the choice is about text, not logic, and moving between the two never breaks a consumer.

**Which spelling.** A hypothesis that one lemma states in its own binder list is an antecedent. A hypothesis that a Lean
`variable` line puts on a whole file or section is a **context sort**: one `sort` line, declared beside its predicate and
aliased by each mirror, and every statement of that section binds it. The context sort is what makes a repair cheap: a
hypothesis the audit finds missing from a whole section is added to the sort's `where` clause in one place, and no
theorem, hole antecedent or consumer step changes text.

**Rules for a context sort.**

- The parent is the bundled object sort (`CMField`, `NumberField`), never a new sort.
- Opaque predicates and opers take the **parent** sort as their parameter (`pred traceHolds(E: CMField)`), so that
  applying them never owes the guard. Only binders use the context sort.
- A sort with several qualifiers (`where p and q`) desugars to **one conjoined antecedent** `(p(E) and q(E)) -> …`. It is
  not the chain `p(E) -> q(E) -> …`, and a step claiming one from the other fails:
  `step claims 'forall E: CMField; (isStablyUnramified(E) and hasSmallDiscriminant(E)) -> boundHolds(E)' but the axiom
  derives 'forall E: CMField; isStablyUnramified(E) -> hasSmallDiscriminant(E) -> boundHolds(E)'`. Inside one context
  the same sort name is used everywhere, so the mismatch only arises where a file mixes the multi-qualifier sort with
  hand-written chains for the same pair of hypotheses. Do not mix them.
- A second hypothesis that only some lemmas of the section carry stays an antecedent after the sort binder:
  `forall E: StablyUnramifiedCMField; hasSmallDiscriminant(E) -> …`.
- Using a theorem stated over a context sort at a term takes the guard from a step in scope:

```2b4m
@unramified |
  isStablyUnramified(cmFieldOf(W))
  [using specialize base.theFieldOfWeilDataIsStablyUnramified(W)]
@conclusion-at |
  traceHolds(cmFieldOf(W))
  [using specialize lib.sortForm(cmFieldOf(W)) unramified]
```

`std`'s refinement rule (refine only when callers need not mention the test) is about `std` proofs, where the guard
lands on every application. It is respected here by the second rule: no symbol's signature mentions a context sort, so
the guard appears exactly where the Lean `variable` puts the instance, on the binder.

A predicated sort carries propositions only. `[WeilData E]` is not `CMField where hasWeilData`: that would say "some
Weil data exists on E", and the statement could not mention `j`, `α` or `υ`.

## 3. Data classes: a bundled sort

A class with data fields is a sort whose members are the structures, with one projection oper per field the statements
mention and one to the object it sits on. A theorem under `[WeilData E]` holds for every Weil datum on every `E`, so it
quantifies over the datum, and `E` is recovered as `cmFieldOf(W)`.

```2b4m
// `class WeilData extends StablyUnram E, SplittingChar E where j : E; star_j : star j = -j; im_pos …; α; self_dual …`
// opaque: α (finite ideles), self_dual (valuations, different), isIntegral_traceOne, υ, υ_inert, im_pos (Φ)
sort WeilData
sort FieldElement
oper cmFieldOf(W: WeilData) => CMField
oper ownerOf(x: FieldElement) => CMField
oper weilJ(W: WeilData) => FieldElement
oper star(x: FieldElement) => FieldElement
oper negate(x: FieldElement) => FieldElement

axiom theFieldOfWeilDataIsStablyUnramified: forall W: WeilData; isStablyUnramified(cmFieldOf(W))
axiom theWeilElementLiesInItsField: forall W: WeilData; ownerOf(weilJ(W)) = cmFieldOf(W)
axiom theWeilElementIsAntiInvariant: forall W: WeilData; star(weilJ(W)) = negate(weilJ(W))
```

```2b4m
// `lemma Space.theta_omega_ratEmbed [WeilData E] (γ : U V.J) f : V.θ (V.ω (V.ratEmbed γ) f) = V.θ f`
// opaque: Space, U V.J, ratEmbed, the Weil representation ω, θ
pred thetaIsInvariant(W: WeilData)

theorem bundledForm: forall W: WeilData; thetaIsInvariant(W)
```

- **`extends` is a projection or an axiom.** A propositional parent (`StablyUnram E`) is an axiom of the bundle. A data
  parent (`SplittingChar E`) is its own bundled sort with a projection oper (`splittingCharOf(W: WeilData) =>
  SplittingChar`), or its fields are projections of the child when nothing quantifies over the parent alone. A theorem
  stated for the parent class is then used at the child by a step, never by restating it.
- **`[Field E] [CMType E] [WeilData E]` is one binder**, `forall W: WeilData`. `Field E` and `CMType E` are what the
  sort `CMField` already is (`mathlib-lib.b4m`), and `cmFieldOf` reaches it.
- **Several data instances on one object** are several binders tied by an antecedent:
  `forall W: WeilData; forall B: CMBase; cmFieldOf(W) = cmFieldOfBase(B) -> …`.
- **A class over a value** (`PadicIso ℓ`, `PadicPlace p`) is a bundle with the value as a projection, and its instance
  prerequisites as axioms. `mathlib-lib.b4m`'s `PadicEmbedding` with `primeOfEmbedding` is this shape.

```2b4m
// `class PadicIso (ℓ : outParam ℕ) [Fact ℓ.Prime] where ιℓ : ℂ ≃+* PadicAlgCl ℓ`
sort PadicIso
oper primeOfIso(iota: PadicIso) => Nat
axiom thePrimeOfAPadicIsoIsPrime: forall iota: PadicIso; isPrimeNat(primeOfIso(iota))
```

  A statement `[Fact ℓ.Prime] [PadicIso ℓ]` binds `iota: PadicIso` alone and writes `primeOfIso(iota)` for ℓ.

### Propositional fields: axioms of the bundle, or guards

A propositional field (`star_j`, `im_pos`, primitivity of a root of unity) is an **axiom of the bundled sort** when the
sort was declared for the class: its members are exactly the structures, every one satisfies the field, and Lean proofs
use the field without mention. The axiom is named for the field and its comment quotes it.

It is a **separate guard** (a predicate, section 2) when the object's sort is wider than the class: `isCMField(F:
NumberField)` because `NumberField` holds fields that are not CM, `isPrime(p)` on `Nat`, primitivity of a root `zeta:
FieldElement` that a lemma binds on its own. The test: could a statement bind a member of the sort for which the field
fails? If yes it is a guard; if no it is an axiom.

Write only the field axioms the statements use, in vocabulary that exists. A field that needs missing vocabulary is
named in the sort's `// opaque:` line and gets no axiom and no predicate. Never write `axiom` for anything but a field of
a bundled sort: an instance that Lean constructs is a theorem (below), and a consequence of the fields is a theorem.

Field axioms make no existence claim. The consistency of a bundle rests on the theorem that exhibits a member, which is
a hole like any other Lean proof.

### Lean `instance` declarations

An `instance` that only projects a parent out of a child is the bundle's axiom or projection and is free. An `instance`
with a construction or a proof is a **stated theorem with an Internals hole**, and a statement that uses the class at
that object names the constructed member:

```2b4m
// `noncomputable instance Parameters.instWeilDataE : WeilData (P.E s)`
oper weilDataOfParameters(P: Parameters, s: Nat) => WeilData

theorem theWeilDataOfTheParametersLivesOnTheirField:
  forall P: Parameters; forall s: Nat;
    cmFieldOf(weilDataOfParameters(P, s)) = fieldOfParameters(P, s)
```

```2b4m
@invariant |
  thetaIsInvariant(weilDataOfParameters(P, s))
  [using specialize lib.bundledForm(weilDataOfParameters(P, s))]
```

A propositional instance (`instance : NeZero D.m`, `instance : Fact (D.g j).Prime`) is the theorem
`forall D: Data; m(D) != ZERO`, and a proof that relies on resolution finding it lists that theorem as an antecedent of
its hole.

## 4. Structure on a fixed carrier: nothing in the statement, a model in std

`[NormedField ℂ]`, `[MeasurableSpace ℝ]`, `[Field ℚ]` are not hypotheses. Lean finds them; the statement is about ℂ, ℝ
or ℚ and uses that carrier's opers by name (`complex.mul`, the norm of ℂ, Lebesgue measure on ℝ). The instance is a
`model` block in std, and a Mathlib lemma about every normed field that the proof uses at ℂ is a **std need stated at
ℂ**:

```2b4m
hole theComplexNormIsMultiplicative cites "std/complex/abs.b4m:theAbsoluteValueIsMultiplicative":
  forall x, y: Complex; complexNorm(mul(x, y)) = mulReal(complexNorm(x), complexNorm(y))
```

std decides in phase 2 whether that fact is transferred from an abstract layer. Phase 1 writes no model block for it.

A lemma **of the reference** stated for an abstract carrier (`lemma foo {F} [NormedField F] …` in `Lib/General`) whose
every use is at a fixed carrier is mirrored as an abstract theory file: the file's own sort is the carrier, the class
laws the statement needs are axioms, and the consumer transfers through a model.

```2b4m
// normed.b4m — `{F} [NormedField F]`
sort Field
oper mul(x: Field, y: Field) => Field
oper norm(x: Field) => Real
axiom theNormIsMultiplicative: forall x, y: Field; norm(mul(x, y)) = mulReal(norm(x), norm(y))

hole theNormOfASquareIsTheSquareOfTheNormInternals:
  forall x: Field; norm(mul(x, x)) = mulReal(norm(x), norm(x))
theorem theNormOfASquareIsTheSquareOfTheNorm:
  forall x: Field; norm(mul(x, x)) = mulReal(norm(x), norm(x))
proof
  @conclusion |
    forall x: Field; norm(mul(x, x)) = mulReal(norm(x), norm(x))
    [by cite theNormOfASquareIsTheSquareOfTheNormInternals]
qed
```

```2b4m
// the consumer, at ℂ
hole theComplexNormOfASquareIsTheSquareOfTheNormInternals:
  forall x: Complex; complexNorm(mul(x, x)) = mulReal(complexNorm(x), complexNorm(x))

model ComplexIsANormedField {
  normed.Field: Complex
  normed.mul: mul
  normed.norm: complexNorm
  normed.theNormIsMultiplicative <- theComplexNormIsMultiplicative
  normed.theNormOfASquareIsTheSquareOfTheNormInternals <- theComplexNormOfASquareIsTheSquareOfTheNormInternals
}

theorem theComplexNormOfASquareIsTheSquareOfTheNorm:
  forall z: Complex; complexNorm(mul(z, z)) = mulReal(complexNorm(z), complexNorm(z))
proof
  @conclusion |
    forall z: Complex; complexNorm(mul(z, z)) = mulReal(complexNorm(z), complexNorm(z))
    [using model(ComplexIsANormedField) normed.theNormOfASquareIsTheSquareOfTheNorm]
qed
```

**A transfer does not carry an `Internals` hole.** The hole is an assumption of the source file, so the model owes it
like an axiom. Without the last `<-` line the transfer fails with
`step claims 'forall x: Complex; …' but the axiom derives 'forall x: Field; …'`. While the source theorem rests on a
hole, each transferred theorem costs one local hole stating the instance and one `<-` line; both go away when the source
hole is filled. For this reason the abstract-theory form is used in phase 1 only when the reference itself states the
lemma abstractly and uses it at two or more fixed carriers. One fixed carrier: state it at the carrier.

## 5. Structure on a quantified carrier

A `model` is module-level: it maps a theory onto fixed symbols. It cannot be written for `NormedField F` with `F` bound
by a `forall`, for ℂ_p with `p` bound, or for `𝓞 E` with `E` bound. What replaces it is the bundled form of section 3,
applied to the structure itself, with a second sort for elements.

- **Only invariants of the structure are mentioned** (`rootDiscriminant(F)`, `classNumber(F)`, `isCMField(F)`): one
  sort, opers and predicates on it. `sort NumberField`, `sort CMField` and `sort RingStructure` in `mathlib-*.b4m` are
  this.
- **Elements are mentioned**: one sort for the structures, one sort for the elements of all of them together, and an
  owner projection. An operation on elements is total on the element sort; a statement ties its operands to one
  structure with owner equalities as antecedents and states where the result lives. `RingInteger` with `fieldOfInteger`
  and `FinitePlace` with `fieldOfPlace` are this.
- **Maps into the structure** (`σ : ℂ →+* F`) are a bundled sort with the target as a projection.
- **Fixed members of the family** are constants and opers into the structure sort (`COMPLEX_RING`,
  `padicAlgebraicClosure(p)`), so a statement at ℂ_p for every `p` is an instance of the statement over the family.

```2b4m
// `F` with `[NormedField F]`, and an element of some normed field
sort NormedField
sort NormedElement
oper fieldOfElement(x: NormedElement) => NormedField
oper mulElement(x: NormedElement, y: NormedElement) => NormedElement
oper normOfElement(x: NormedElement) => Real

// `σ : ℂ →+* F`
sort ComplexEmbedding
oper targetOfEmbedding(sigma: ComplexEmbedding) => NormedField
oper applyEmbedding(sigma: ComplexEmbedding, z: Complex) => NormedElement

const COMPLEX_FIELD: NormedField
oper padicComplexField(p: Nat) => NormedField
pred isAlgebraicallyClosed(F: NormedField)

theorem theNormOfAProductInANormedFieldIsTheProductOfTheNorms:
  forall F: NormedField; forall x, y: NormedElement;
    fieldOfElement(x) = F -> fieldOfElement(y) = F ->
    (fieldOfElement(mulElement(x, y)) = F and
      normOfElement(mulElement(x, y)) = mulReal(normOfElement(x), normOfElement(y)))
```

A local `have k {F} [NormedField F] [IsAlgClosed F] (σ : ℂ →+* F) …` that a proof applies at ℂ_p for every prime `p`
is an antecedent quantified over the family, and the conclusion picks the member:

```2b4m
hole aBoundAtEveryPadicEmbeddingInternals:
  (forall sigma: ComplexEmbedding; forall z: Complex; forall c: Real;
     isAlgebraicallyClosed(targetOfEmbedding(sigma)) ->
     lessOrEqualReal(normOfElement(applyEmbedding(sigma, z)), c)) ->
  forall p: Nat; forall sigma: ComplexEmbedding; forall z: Complex; forall c: Real;
    isPrimeNat(p) -> targetOfEmbedding(sigma) = padicComplexField(p) ->
    lessOrEqualReal(normOfElement(applyEmbedding(sigma, z)), c)
```

**Owner equalities are antecedents, not `requires` guards.** A guard would be owed at every application in a proof
step, and the tree's statements already write the equalities (`fieldOfInteger(y) = fieldOfPlace(w) ->`).

**A type bound by a quantifier inside a definition** (`∃ (Z : Type) (_ : MeasurableSpace Z) (ζ : Measure Z), …`) is a
quantifier over the bundle:

```2b4m
sort MeasurableSpace
sort Measure
oper spaceOfMeasure(mu: Measure) => MeasurableSpace
oper totalMass(mu: Measure) => Real

// opaque: the fibre family over Z, the fibre integral
pred fibreFamilyIsBounded(G: Gauge, mu: Measure, j: Nat)

pred hasFibreBound(G: Gauge, j: Nat, M: Real) iff
  (exists Z: MeasurableSpace; exists mu: Measure;
     spaceOfMeasure(mu) = Z and lessOrEqualReal(totalMass(mu), M) and fibreFamilyIsBounded(G, mu, j))
```

`[MeasureSpace A] [Place A]` on a bound semilocal ring `A` is the same: `sort Place` is the bundle (the `new/` mirrors
already alias one), its measure and topology are projections or opaque predicates on it, and `MeasurableSpace` on a
fixed carrier (ℝ, ℂ) falls under section 4.

**When the two forms meet.** The total-space form states a lemma once for every member; an abstract theory states it
once and each fixed carrier pays a model. Check the consumers before choosing: if any use is at a carrier that depends
on a bound variable, the abstract theory cannot reach it and the bundled form is the only one that can.

## 6. Opaque predicates

**A nullary opaque predicate is forbidden wherever the statement binds an object that has a sort.** An opaque predicate
for a Lean statement takes as parameters every bound object of the statement that the tree has a sort for: the bundled
instances (`W: WeilData`, `E: CMField`, `iota: PadicIso`), the numeric binders (`n, p: Nat`), the data of the proof
(`D: Data`). Then:

1. every instance hypothesis and every explicit hypothesis that vocabulary can state is written **outside** the
   predicate, as a context-sort binder or an antecedent;
2. every part of the conclusion that vocabulary can state is written outside it too (`A and opaquePart(E, n)`);
3. the predicate stands only for the remainder.

A statement vocabulary can state completely has no predicate at all. A **defined** predicate (`pred X(...) iff
(formula)`, as in `statements.b4m`) is not opaque and is fine at any arity.

A nullary opaque predicate remains legal for exactly one case: a closed Lean statement none of whose binders has a sort
in the tree (a Mathlib fact about arbitrary types, say). Its instance context is then in the quoting comment and in the
`// opaque:` line.

**The marker.** Every opaque predicate, and every bundled sort with fields left out, has directly above it:

```2b4m
// `star_normNegOne_mul_self`: [StablyUnram E] : star Weil.normNegOne.1.1 * Weil.normNegOne.1.1 = (-1 : 𝔸f E)
// opaque: finite adeles 𝔸f E, the norm-minus-one adele
pred theStarOfTheNormMinusOneAdeleTimesItselfIsMinusOneHolds(E: CMField)
```

The first comment quotes the Lean statement with its instance binders, including those a `variable` line supplies. The
`// opaque:` line is a comma-separated list of the vocabulary that is missing, in the words `GAPS.md` Part 2 uses, plus
`instance [C x]` for each instance hypothesis that could not be written outside (the nullary case). Phase 2 finds its
work with `grep -rn '^// opaque:'`, and an entry whose list is empty of missing vocabulary is a predicate to delete.
The suffixes `Holds` and `Statement` (the second names `PAINPOINTS.md` 69 forces) are reserved for opaque predicates, so a predicate with the
suffix and no `// opaque:` line is a defect the audit reports.

**Never a schema hole.** A `hole` with a parameter list (`hole h(measure(Point) => Real): …`) is disclosed like any
hole, but `holes.pl` reads only ground holes, and the tree states its structure as data: structure that varies over a
fixed sort is a bundled sort, not a schema parameter on a hole.

## 7. What a hole's antecedents mean

"The Lean proof of T uses lemmas L1 … Ln" is the hole `TInternals: L1 -> … -> Ln -> T` and the `specialize` step, as
`WAVES.md` says. It is not an implication chain in the theorem.

- The theorem states what the Lean theorem states; that is what the audit compares. Uses in the statement would make
  every theorem conditional, and each consumer would have to discharge its dependencies' dependencies.
- The hole is the unit phase 3 fills: its antecedents are exactly what that proof may cite.

Three rules make this work with instance hypotheses:

1. **T's own instance context is inside the hole's conclusion**, never among the antecedents: the hole ends in the
   theorem's statement verbatim, binders and context sort included.
2. **Each antecedent is the used theorem's whole closed statement**, with its own binders and instance context, in
   parentheses (`PAINPOINTS.md` 72). It is not specialized to T's objects: a Lean proof may use the lemma at other
   objects (`E'`, a sub-datum), and a step `[using theory(x) L]` must restate `L` exactly.
3. **Antecedents bind through context sorts where the cited file does.** Then a hypothesis restored in the cited file by
   editing the sort's `where` clause reaches every antecedent copy without an edit (without this, restoring a hypothesis rewrites every consumer).

Field axioms of a bundle and parent projections are free, like definitions. A constructed instance is a theorem
(section 3) and is listed.

## 8. Changes to existing files, cheapest first

1. **`// opaque:` lines.** Add the marker above each opaque `pred` and each bundled sort with unexpressed fields. Text
   only; no statement changes. The existing `abstracted(...)` verdicts in `AUDIT.md` supply the lists.
2. **Context sorts for the propositional classes that exist as predicates.** Declare
   `sort StablyUnramifiedCMField = CMField where isStablyUnramified` in `lib/adelic/coprime-valuation.b4m` and alias it
   where used. The 50 statements now spelling `isStablyUnramified(E) ->` keep checking unchanged, since the two
   spellings are one formula; they are rewritten to the sort binder file by file, with no ordering constraint between
   a theorem and its consumers. Likewise `isCMField` on `NumberField`.
3. **Bundled sorts for the data classes that have none**: `WeilData` (with `cmFieldOf`, and
   `theFieldOfWeilDataIsStablyUnramified`) in the mirror of `Lib/General/NumberTheory/UpsilonValues`
   (`lib/general/number-theory.b4m`); `PadicIso` and `PadicPlace` beside `PadicEmbedding` in `mathlib-lib.b4m`, or
   `PadicEmbedding` confirmed as one of them and the other added; `CMBase`. Declarations only.
4. **Parameters on predicates that already quote an instance and take an object.** Those of the 46 `pred X(E: CMField)` whose
   Lean statement is under `[WeilData E]` (`lib/weil/dual-pair.b4m`, `mixed-model.b4m`, `construction.b4m`,
   `periods.b4m`, `lib/siegel-weil/*`) change parameter to `W: WeilData`, and their theorems to
   `forall W: WeilData; X(W)`. Each change breaks the consumers' restatements until they are rewritten, so it is done
   one predicate at a time, owner and consumers in one pass.
5. **Nullary predicates whose quoted statement binds a sorted object.** Of the 2640 opaque nullary `…Holds()` /
   `…Statement()` predicates, those whose comment shows an instance on a sorted object come first: about 33 quote
   `[WeilData E]`, 26 `[CMType E]`, 11 `[NeZero _]`, 10 `[Fact _]`, 8 `[StablyUnram E]`, 8 `[IsCMField E]`, 6 each
   `[PadicIso _]` and `[PadicPlace _]`, and more inherit the instance from a `variable` line the comment does not show
   (`lib/weil/dual-pair.b4m:364`, `:1963`). Each gains parameters and outside hypotheses per section 6; theorem,
   Internals hole, and every consumer's antecedent and step change together. This is the cost of restoring a hypothesis on a nullary predicate, and
   is the bulk of the repair; steps 2 and 3 first make each such rewrite final.
6. **Nullary predicates for Mathlib facts** in `mathlib-d*.b4m` and `mathlib-l*.b4m` (the largest group, 374 in
   `mathlib-d7.b4m` alone). They are std needs. Those about a fixed carrier are stated at the carrier (section 4);
   those over arbitrary types keep the nullary form with an `// opaque:` line until std has the abstract layer. This
   is phase-2 work and is ordered by `holes.pl -c` use counts, not done in a repair pass.

## Not settled

- **Which hole uses a constructed instance.** Lean inserts instances by resolution, so reading a proof does not show
  every `instance` it relies on. The rule above lists one when the statement's terms need it; a complete list needs
  the elaborated terms.
- **`Fintype n` index types.** `Nat` for the cardinality is right for `Fin n`-like indices and matrices up to
  reindexing. Statements that use a specific index type with structure (`n ⊕ n'`, `Fin a × Fin b`, a subtype) need a
  bundled index sort with opers for sum and product, and the tree has none yet.
- **Universe-polymorphic and category classes** (`Category C`, `[AddObj A]`, `IsAbelianScheme`): the bundled form
  applies, but no statement over them has been written out, so the element/owner layout for morphisms is untested here.
- **The schema-hole disclosure gap** in section 6 is engine behaviour, not a convention; it belongs in
  `PAINPOINTS.md`.
