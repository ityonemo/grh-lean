# Working cycle for the breakup

One cycle: a relocation pass and a descent wave, then an audit wave, then a repair pass.

1. **Relocation pass (one agent, owns the tree).** Every statement marked `// to relocate to <path>` and every request in the
   agents' request files moves to the mirror it names. Import cycles are broken by moving shared vocabulary into a lower file
   that follows the Lean import order. Near-twin statements and duplicate symbols are unified.
   `GAPS.md` is brought up to date in this pass: each row records what `std` now has against what the Lean statements need,
   with Part 2 (the Mathlib worklist) reconciled against the std files that exist now.
2. **Descent wave (about five agents, disjoint file ownership).** Each agent reads the Lean proof of every unread bare
   `…Internals` hole in its files and either lists its cross-file antecedents (expanded) or records a verified leaf verdict
   in `LEAVES.md`. New mirrors are created with noclobber. Shared files (`mathlib.b4m`, `numerals.b4m`, `statements.b4m`,
   `BREAKUP.md`, `GAPS.md`) belong to the lead.
3. **Audit wave (about five agents, disjoint ownership).** See below.
4. **Repair pass (one agent, owns the tree).** Fixes the statements the audit found weaker than Lean, which touch many
   call sites, and appends each repair to `AUDIT.md`.

Each step ends with `2b4m check --draft` green on every `.b4m` in the directory, then a commit.

## Audit strategy

The goal: every theorem states what the Lean theorem states. A weaker statement is a defect, since phase 3 would prove
the wrong thing or the hole would be trivial.

For each theorem in an agent's files:

1. Read the Lean declaration with every `variable`, `include` and instance hypothesis in scope (`[NeZero N]`,
   `[Fact p.Prime]`, admissibility, positivity, finiteness, coprimality).
2. Compare binders, hypotheses, quantifier order and nesting, strict against non-strict inequalities, the numeric type
   (ℕ, ℝ, ℝ≥0∞), summation ranges, and the exact form of the conclusion (∃ against ∀, `Eventually`).
3. Record a verdict as `file :: theorem :: faithful | restored(what) | abstracted(what is lost) | wrong(what)`.
   - A dropped hypothesis that current vocabulary can express is restored, in the theorem and in its Internals hole.
   - A wrong statement is fixed.
   - An opaque predicate standing for a Lean statement is checked for a comment that quotes the Lean statement completely.
     If vocabulary now exists, the statement is written for real. Otherwise the comment lists exactly what is not expressed;
     these entries are the phase-2 vocabulary worklist.
4. A signature change that breaks a consumer in a file the agent does not own is logged, not edited.
5. Comments state what is: no history or narration.

Each agent reports counts (faithful, restored, abstracted, wrong) and its five most serious defects, and states how deep the
audit went: opaque predicates judged from their comments are not the same as statements compared with the Lean.

## Coordination strategy (swarm passes)

- One append-only coordination file, one line per cross-owner need: the file and theorem, what changes and why, the
  consumers, and a status. Owners add a `done (<agent>)` line under an entry when it is handled; lines are never deleted
  until the pass is finished.
- The file header lists each agent's name and owned files.
- An agent that finds something that must change in a file it does not own appends an entry and messages the owning agent and
  every other running agent with a one-line summary. It never edits the file.
- An agent reads the coordination file before starting any new file or batch of work and acts on the entries for its files.
- When the pass ends every entry is marked done and the entries are cleared, leaving the header.

## File structure

Decisions: definitions are undefined symbols with holes; granularity is one file per `New/` module and one file per `Lib/`
leaf directory; the descent runs from `New/Main` down, by what the Lean proofs use.

- **Mirrors.** `New/X/Y.lean` is `new/x/y.b4m`. A `Lib/` leaf directory is one file, `lib/<dir>/<leaf>.b4m`, except `Lib/Adelic`, `Lib/Weil`, `Lib/SiegelWeil` and `Lib/Shimura`, whose modules are large and are mirrored one file per Lean module. Every `.b4m` starts
  with a comment naming the Lean module it mirrors.
- **A cross-file theorem T** is stated in its mirror and proved by citing a bare hole `TInternals`. The hole's antecedents are
  the theorems from other files that the Lean proof of T uses (read the proof), and its conclusion is T. Each prerequisite is a
  step `[using theory(<import>) <fact>]`, and the concluding step is `[using specialize TInternals <steps…>]`. A zero-antecedent
  hole takes no parentheses.
- **Hole states.** Expanded (antecedents written), frontier (not yet read). A leaf is an `Internals` hole whose Lean proof uses no theorem of the
  reference's other files and no Mathlib result or Lib lemma: only definitions and same-file lemmas. A proof that uses a Mathlib result or a Lib
  lemma lists each as an antecedent (see "Where a branch of the breakup ends"), so that no hole is bare by omission. `LEAVES.md` holds the verified leaves; `BREAKUP.md` the ledger.
- **Mathlib items** std lacks are undefined symbols, or `hole X cites "std/<file>:<name>"`, in `mathlib.b4m` or a per-agent
  `mathlib-<name>.b4m`, and each is recorded in `GAPS.md` Part 2.
- **Statements keep Lean's hypotheses.** `[NeZero N]` is `N != ZERO`, `Fact p.Prime` is `isPrime`, "eventually in x" is
  `exists threshold; forall x; 0 < x -> threshold <= x -> …`. A hard object std cannot state is an opaque predicate whose comment
  quotes the Lean statement; the audit lists what it leaves out.
- **Names.** ℕ and ℝ operations take suffixes (`addNat`, `mulNat`, `addReal`, `lessThanReal`); ℂ stays bare (`add`, `mul`,
  `apply`, `expComplex`); constants are screaming case, numerals in `numerals.b4m`. Theorem names are full sentences.
- **Lean names with non-ASCII letters or primes** (`ϱ_swap`, `mem_Γ_iff_range`, `det_kronecker'`) have no stable `.b4m`
  identifier. Transliterate every letter (`varrhoSwap`, `memGammaIffRange`, `detKroneckerPrime`), never drop one: a
  name that loses its non-ASCII letters (`isOpen_Ô` as `isOpen_`) collides with a different lemma. Quote the Lean name
  verbatim in the comment above the statement, and grep the tree for the transliteration before using it.
- **One `.b4m` file per Lean directory puts the directory's modules in one file**, where a theorem precedes its uses
  and two theorems whose Internals holes cite each other are a citation cycle. Follow the Lean module order inside the
  file; when two lemmas reach each other only through a mutual import, drop the back edge (the antecedent that the Lean
  proof does not use directly) rather than expanding it. The same basename in two Lean namespaces
  (`norm_finMultiplier_sq`) collides once the namespace is stripped: keep the namespace in the transliterated name.
- **Guards.** Every `div`, `recip`, `log`, `pow` and factorial application owes its guard, as an antecedent or a guard step.
- **Text.** File text states what IS: no history, dates or narration. Each theorem has an `intheory` line; imports are named
  after the file basename with `-` as `_`; an alias or import nothing uses is an error.
- **Editing.** Never edit a `.b4m` with Python. Use `2b4m edit`, sed, perl or heredocs. Check with `2b4m check --draft`, format
  with `2b4m fmt`.
- **Shared files** belong to the lead: `mathlib.b4m`, `numerals.b4m`, `statements.b4m`, `BREAKUP.md`, `GAPS.md`.

## Pain points

`PAINPOINTS.md` (repo root) lists the language and library boundaries that cost a round each until known. They matter most in
phase 3, when the `Internals` holes are filled. Whenever a pain point is hit in any pass, it is logged there: a new entry takes
the next free number (the header line says which, and is bumped), follows the file's rules, and names where it matters in the
GRH corpus (the file and theorem). Agents put such findings in their final report, and the lead logs them.

## Where a branch of the breakup ends

Every prerequisite an `Internals` hole lists, and every branch of the breakup, is exactly one of:

1. **A stated theorem in a theory file**, referenced as `[using theory(<import>) <fact>]`. This is an ordinary cite. A std theorem would
   be the same form, but at this level of the proof nothing is expected to end in std yet.
2. **A std need**: `hole X cites "std/<path>.b4m:<name>"`, for a Mathlib item std lacks (recorded in `GAPS.md` Part 2).
3. **A GRH need**: a hole citing `"grh-2b4m still needs <path>/<file>.b4m"`, where `<path>` is the mirror (under
   `examples/grh-lean/2b4m/`) that does not yet state the theorem, or does not yet exist.

Nothing else is allowed. In particular there are no local stand-in holes for statements owned by another file, no `// stated in
<path> once requested` placeholders, and no bare frontier holes: a frontier `Internals` hole carries a GRH-need citation naming the
file its missing antecedents belong in, and a verified leaf carries none (it is listed in `LEAVES.md`).

### Holes whose Lean proof uses an unstated theorem

An `Internals` hole lists every cross-file theorem its Lean proof uses. When the proof uses one that no mirror states yet, that
prerequisite is still an antecedent: it is written as a hole citing `"grh-2b4m still needs <path of the mirror where it belongs>"`, stated
from its Lean declaration, and the hole's step takes it like any other. A hole is never left expanded with an acknowledged gap, and
`LEAVES.md` never records "expanded, partial".

### The checker

`perl holes.pl` (run in this directory; `-v` lists every hole) classifies each hole by how its proof cites it: expanded (`specialize`),
or bare (`by cite`). A bare hole must be a verified leaf (an entry `file :: hole :: leaf …` in `LEAVES.md`, or a `leaf` row in the
`BREAKUP.md` ledger), or cite a std need or a GRH need. It reports every violation: an unmarked bare hole, a `LEAVES.md` entry whose
hole does not exist, a hole recorded as a leaf that also cites a need, an expanded hole recorded as partial. Every pass ends with zero
violations, and `LEAVES.md` entries are keyed by the b4m path and hole name.

### Leaves cite what they use

A hole stays a hole at the leaves: it is filled in phase 3. What a leaf proof uses is part of the hole. Every Mathlib result its Lean proof uses is
an antecedent, a hole citing `"std/<path>.b4m:<name>"` (a std need, recorded in `GAPS.md` Part 2). Every Lib lemma it uses is an antecedent, a
`theory(...)` reference to the Lib mirror's theorem, or a hole citing `"grh-2b4m still needs lib/<dir>/<leaf>.b4m"`. Only definitions, same-file
lemmas and Lean's own tactic and instance machinery are free. A same-file lemma is free as a name, but the Mathlib results and Lib lemmas its own proof uses are the hole's uses too, since phase 3 proves the lemma as part of the hole. A verified leaf with no such use is the one kind of hole that has no antecedents; its
entry in `LEAVES.md` records the Lean lines read and that it uses no Mathlib result or Lib lemma.

### Provisional std paths

Every std need carries a provisional path: `cites "std/<path>.b4m:<name>"`, chosen by std's layout rules, never "home not yet named". A result
with no row in `GAPS.md` Part 2 gets a row, and its path and name are what the cite uses. The std cites in the tree are therefore the catalog of
what std has to build: `perl holes.pl -c` lists each cite with its use count, and `holes.pl` reports a violation for a std cite that is not in
the `GAPS.md` Part 2 table or a cite that names no path. Auditing the paths is one pass over that list.

## Typeclass hypotheses

How a Lean statement's instance arguments (`[WeilData E]`, `[NeZero N]`, `[Fact p.Prime]`, `[NormedField F]`) are written in a mirror:
`TYPECLASSES-GUIDANCE.md`. Read it before stating or auditing any theorem whose Lean signature has an instance argument.
