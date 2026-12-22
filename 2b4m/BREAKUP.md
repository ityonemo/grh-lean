# The GRH breakup: where the descent stands

Each `.b4m` here mirrors a module of `grh-compact/src` (a `New/` file one-for-one, a `Lib/` leaf
directory as one file). A theorem the reference exports across files is stated in its mirror
and proved by citing a hole `<name>Internals`, whose antecedents are the theorems from OTHER
files that the Lean proof uses, and whose conclusion is the theorem. Filling an Internals hole is
phase 3, and needs only the file's own reasoning.

An Internals hole is in one of three states:

- **expanded**: its antecedents list every cross-file theorem the Lean proof uses.
- **leaf**: the Lean proof uses no theorem of the reference's other files, only definitions
  and Mathlib.
- **frontier**: its antecedents are not yet written; the column lists the Lean theorems still to
  state.

The descent works the frontier top-down, one layer at a time. Mathlib placeholders are recorded
in `GAPS.md` Part 2. Typeclass bookkeeping (`New/Data/Magnitudes`'s
`HasLogBound` instances) is not stated as a prerequisite: what it compares is the separation of
the scales, `theScalesOfDataAreSeparated`, which is.

| file | Internals of | Lean | state | still to state |
|---|---|---|---|---|
| `new/main.b4m` | `starInequality` | `star_inequality` | expanded | |
| `new/main.b4m` | `thePrimeErrorIsEventuallySmall` | `eventually_primeError_le_rpow` | expanded | |
| `new/main.b4m` | `generalizedRiemannHypothesis` | `New.grh` | expanded | |
| `new/main.b4m` | `nonvanishingPutsTheZerosOnTheLine` | `New.zeros_on_line` | expanded | |
| `new/main.b4m` | `nonvanishingPutsTheZetaZerosOnTheLine` | `New.zeta_zeros_on_line` | expanded | |
| `lib/general/number-theory.b4m` | `lFunctionZerosAreSymmetric` | `LFunction_one_sub_eq_zero` | leaf | |
| `new/data/different.b4m` | `theParameterPrimeIsSevenModEightAndCoprimeToTheLevel` | `instHeegD`, `coprime_N₁_d` | leaf | |
| `new/data/different.b4m` | `theTopPlacesNumberTheTowerDegree` | `Parameters.card_placeClass_eq` | leaf | |
| `lib/analytic/landau.b4m` | `aPolarFunctionBoundedAboveHasNoResidueBeyondTheBound` | `IsPolar.landau` | leaf | |
| `lib/analytic/landau.b4m` | `entireLHasNoZeroOnOrRightOfOne` | `entireL_ne_zero` | leaf | |
| `lib/analytic/landau.b4m` | `theOrderOfEntireLIsTheResidueOfItsLogDerivative` | `tendsto_sub_mul_logDeriv_entireL` | leaf | |
| `lib/analytic/quadratic-twist.b4m` | `aCoprimeClassHasAPrimeWithZeroFreeTwists` | `exists_entireL_quadTwist_ne_zero` | leaf | |
| `new/endgame/one-sided-criterion.b4m` | `entireLHasNoZeroWhereThePrimeErrorIsSmall` | `entireL_ne_zero_of_primeError_le` | expanded | |
| `new/endgame/one-sided-criterion.b4m` | `twoPolarFunctionsHaveAWindowWhereOneIsNearlyBelowTheOther` | `IsPolar.exists_window_sub_mul_le` | expanded | |
| `new/endgame/prime-error.b4m` | `theLaplaceTransformOfThePrimeErrorIsPolar` | `isPolar_primeError` | expanded | |
| `new/endgame/short-and-enough.b4m` | `theRemainderIsTheWeightedPrimeErrorDifference` | `Data.remainder_eq` | frontier | `primeError_eq_sum`, `re_logDerivMean_one`, `card_infinitePlace_E`, `placeClass_of_thick`, `BlockIndex.card`, `seesaw` |
| `new/endgame/short-and-enough.b4m` | `theMainHeightAndTheRemainderAreCrudelyBounded` | `Data.abs_mainHeight_add_remainder_le` | frontier | `nominalWeight_nonneg`, `lambdaClass_nonneg_and_abs_le` |
| `new/endgame/long-forms.b4m` | `aLargeFamilyOfRowsHasSmallIndexAndCovolume` | `Data.exists_family_covolumeSq_le` | frontier | `covolumeSq_le`, `Data.enough_forms`, `Data.short_forms` |
| `new/endgame/long-forms.b4m` | `theIntegralFormsBoundTheCovolumeBelow` | `Data.integral_forms_long` | frontier | `HeightLe.nonneg`, `Data.volume_iota_eq_prod_liftVolume`, `exists_isFitFamily` |
| `new/data/data-exist.b4m` | `dataExistAtEveryLargeScale` | `exists_data` | frontier | `exists_prime_modEq_one_log_mem`, `absNorm_span_eq_mul_star`, `FinPlace.exists_natCast_mem`, `QuadField.prime_inert_or_eq_mul`, `QuadField.q_eq_iff_legendreSym_ne_neg_one`, `two_pow_le_of_pow_eq_one`, `placeClass_placeOfInt`, `two_pow_dvd_N₁`, `lt_d`, `chiK_eq_one_of_modEq_one` |
| `new/filling/filling-theorem.b4m` | `theSpaceOfRowsIsNonzero` | `Data.finrank_rows_ne_zero` | frontier | (the filling theorem itself: read the file) |
| `lib/analytic/landau.b4m` | `theLogDerivativeOfEntireLIsTheLSeriesOfTheTwistedVonMangoldtFunction` | `LSeriesHasSum_mul_vonMangoldt` | leaf | |
| `lib/analytic/landau.b4m` | `theLaplaceTransformOfAPowerIsAFactorialOverAPower` | `laplace_pow` | leaf | |
| `lib/analytic/landau.b4m` | `aLaplaceIntegrandOfExponentialGrowthIsIntegrable` | `integrableOn_laplace_of_abs_le` | leaf | |
| `lib/analytic/landau.b4m` | `aQuadraticTwistMultipliesByTheLegendreSymbol` | `quadTwist_apply` | leaf | |
| `lib/analytic/landau.b4m` | `aQuadraticTwistIsNotPrincipal` | `quadTwist_ne_one` | leaf | |
| `lib/general/number-theory.b4m` | `chiKIsTheLegendreSymbol` | `chiK_eq_legendreSym` | leaf | |

## Naming across files

Every file aliases ℕ's operations with the suffix `Nat` (`addNat`, `mulNat`) and ℝ's with
`Real` (`addReal`, `lessThanReal`), and leaves ℂ's bare (`add`, `mul`, `apply`). ℝ's `exp`,
`log`, `abs`, `pow` and `power` are bare, ℂ's take `Complex` (`expComplex`). A statement copied
into another file's Internals hole then reads the same there.

## Parallel descent: files

Files added by the parallel descent, each mirroring the Lean module of the same path:
`new/data/{magnitudes,weights,weil-data-of-e}.b4m`, `new/seesaw/{index-types,bessel-generic}.b4m`,
`new/heights/heights.b4m`, `new/selmer/{fit-twists,fit-twists-exist}.b4m`,
`new/rows/{row-volume,lift-volume-height}.b4m`, `new/trace/bad-share.b4m`,
`new/columns/{chain-valuation,column-defs}.b4m`,
`new/filling/{setup,moments,poincare-series,lattice-chart,row-dimension,filling-admissible}.b4m`,
`lib/analytic/primes.b4m`, `lib/general/{quad-field,groups}.b4m`, `lib/local-gl/green.b4m`,
`lib/adelic/cusp-forms.b4m`, `lib/weil/unramified.b4m`, and `mathlib-dataexist.b4m`.

## Still frontier after the parallel descent

- `endgame`: the `bigOmega` bound (`seesaw/index-types.b4m`: `hasLogBound_rootDisc`, `prod_varpi_eq_rootDiscr_pow`).
- `longforms`: `heightLe_volume_rows` and nine lemmas under it, `exists_isFitFamily`,
  `volume_iota_eq_prod_liftVolume`, `heightLe_liftVolume_ratio`, `covolumeSq_le`, `le_of_hasLogBound`.
- `dataexist`: `differentIdeal_eq_span_of_dvd`, `dvd_differentIdeal_of_mem_sq`, `exists_norm_LFunction_le`.
- `filling`: the Moments, Petersson, residue-field and rows-versus-mass theorems; the columnCoords
  identity; the Bessel-coordinates theorem. Lean modules not yet reached: New/Filling 24 files
  (about 5,100 lines), New/Seesaw 19 files (about 2,300), New/Patching 2 files (about 420), plus
  every other `New/` and `Lib/` directory not listed above.

## State after wave 2

82 files, 185 theorems, all green under `check --draft`. Wave 2's frontier and unreached modules are in
the reports of the four agents. Every statement sits in the mirror of its Lean module: the
former `pending.b4m` and relocation-marked statements moved to their mirrors (new mirrors:
`lib/adelic/{adele-topology,mass}`, `lib/siegel-weil/mass-ratio`, `new/data/chosen-place-levels`,
`new/rows/member-kernels`, `new/columns/{size-estimates,local-statement}`,
`new/seesaw/seesaw-theorem`; `lib/adelic/cusp-forms` absorbed `rows/level-forms`), with shared
vocabulary moved down (`column-defs`, `one-determinant`, `admissible-data`). Each Lean lemma has one
theorem; consumers cite it by `[using theory(...)]`.
Mathlib placeholders are in `mathlib.b4m`, `mathlib-dataexist.b4m`, `mathlib-lib.b4m`,
`mathlib-seesaw.b4m`; each is in `GAPS.md` Part 2.

## State after wave 3

134 files, 352 theorems, 347 Internals holes, all green under `check --draft`. `LEAVES.md` holds
each agent's verdict for every hole it examined (leaf, expanded, blocked), with the Lean lines
read. A hole listed there as a leaf has no antecedents because its Lean proof uses no theorem of
another reference file; a bare hole absent from `LEAVES.md` is unread frontier.

Every statement sits in the mirror of its Lean module; none awaits relocation. Shared vocabulary
moved down to break import cycles: `Data.liftWeight`, `halfGap` in `admissible-data`; `RowIndex`,
`rowParameter`, `basisNumber`, `paramW` in `index-types`; `massOfField`, `cmFieldOfData`,
`cmFieldOfFilling`, `rankOfFilling` in `setup` (`massOfRank` and `massOfFilling` are defined from
`massOfField`); `StageMap` and its two predicates in `degree-bounds`; `varrho` in
`good-idempotent`. `lib/local-gl` follows the Lean import order (`label-degree`, `shintani`,
`green`), which lets `isCentralProj_sum_tupleIdem` expand. New mirrors: `new/seesaw/gradings-of-y`,
`lib/adelic/{poincare,coprime-valuation}`, `lib/discrete-series/bessel`,
`lib/local-gl/{label-degree,shintani}`. Same-name symbols with different meanings were renamed
(`rootDiscriminantOfTheTower`, `stabilisersAreTrivialAtTheStandardSpace`).

## State after wave 4

182 files, 546 theorems, 544 Internals holes, all green under `check --draft`; `LEAVES.md`
holds every verdict. Lean modules still without a mirror include, in `New/Seesaw`: EqualLinesOrbit,
LinesStep, StandardLatticeLevel, NamesAtSplitLevel, LiftCharacters, FramesForY, PairTensorData,
LatticeAndTorsionDefs; in `New/Rows`: Carrier, LineCoordinates, RealMatching, StackedDeterminants,
NaturalFormNear, SparseThetaSum; New/Curve ConjugatesOfJets; New/Lift; New/Selmer RibetCramer;
New/Patching, TwistedHecke, Core, Weil, GaloisRep, Forms, SiegelWeil, DiscreteSeries (no hole
reaches them yet). The three endgame files have only verified-leaf holes.

## State after the repair pass

The weaker-than-Lean statements listed after the audit wave are repaired, except `isCMField` against `IsTotallyComplex`,
which is exact for every consumer. `AUDIT.md` ends with the item-by-item record. 183 files, green.

## State after the audit wave

183 files, green. `AUDIT.md` records every audited theorem's verdict. Most statements about adelic,
Weil, Siegel-Weil, Harish-Chandra, Hilbert-space and Haar-measure objects are opaque predicates whose
comments quote the Lean statement; their hypotheses are not expressed until std has the vocabulary.
Known weaker-than-Lean statements, not yet fixed: the six `new/filling/top-floor` theorems (wrapped in a
Filling, where Lean is generic); an extra `isAdmissibleFilling` antecedent on about ten filling theorems
(near-terms, global-to-local, link-pairing); `sizeConstant` typed Nat where Lean's is real;
`isCMField` where Lean assumes `IsTotallyComplex`; `bmuForm` lacks the datum Psi; the bad-share bound
is specialised.

## State after the reconciliation wave

191 files, green. Every prerequisite is a `[using theory(...)]` reference to a stated theorem, or a hole citing a std need
(`cites "std/<path>.b4m:<name>"`, 7) or a GRH need (`cites "grh-2b4m still needs <path>"`, 208; 207 name the file that holds the hole, and one, in
`new/filling/degree-bounds.b4m`, names `new/seesaw/seesaw-theorem.b4m`, where its antecedents belong). `WAVES.md` states the standard. Verified leaves (`LEAVES.md`) stay bare. Holes that list some antecedents but whose Lean
proofs also use unstated items are marked expanded-partial in `LEAVES.md`; they are not yet annotated.

## State after the relocation pass

Every GRH-need hole that stood in for a statement a mirror owns now lives in that mirror as a theorem with its own
`…Internals` hole (cited `proof of <Lean name> unread` until the proof is read); the former holders alias the
nullary predicate from the mirror and cite the theorem with `[using theory(<mirror>) …]`. About 140 stand-in holes moved,
none cites a mirror that does not exist, and `holes.pl` reports no violation.

New mirrors, each at the module its Lean statement lives in (several citing paths named the wrong module and were
repointed: `finite_quotient_image_of_isCompact` is `Lib/General/LinearAlgebra/PartialDerivComm`, so it sits in
`lib/general/linear-algebra.b4m`, and `omega_vacElem_sum`, `finHeisOp_finHeisOp` are `Lib/Weil/Construction/Projections`,
so they sit in `lib/weil/construction.b4m`):
`lib/adelic/{adele-idempotent,finite-place-density,landherr}`, `lib/discrete-series/cusp-kernel`,
`lib/galois-rep/main`, `lib/siegel-weil/sharp-data`, `lib/weil/{gauss-sum,lift,periods}`, `new/forms/auxiliary-pair`,
`new/realplace/level-gauge`, `new/seesaw/{names-at-split-level,pair-tensor-data}`. The statements that were in
`mathlib-l4.b4m`, `mathlib-l5.b4m` and in `new/{filling,seesaw}` and `lib/{adelic,local-gl}` files moved into these and
into the existing mirrors they named; the seven holes that cited their own file became a theorem and an Internals
hole in place.

Unified (one statement kept, consumers repointed): `theIdelesThatAreUnitsOffASetAreMonotoneInTheSet` into
`theIdelesThatAreUnitsOffASetIncreaseWithTheSet` (`idelesUnitOff_mono`); in the mirrors, `reindex_equiv`,
`isOpen_idelesUnitOff`, `hasCutoff_of_proper`, `integral_quotMeasure_stages`, `relIndex_principalLevel_le`,
`pairWeil_integrated_all`, `zeroTermFin_spec`, `zeroTermFin_finHeisOp_vacElem`; in the Mathlib files,
`IsUltrametricDist.norm_sum_le_of_forall_le_of_nonneg`, `Finset.sum_eq_single` and `Subring.mul_mem` (kept as the
stronger `mul_mem`/`natCast_mem` statement). The merged rows left `GAPS.md` Part 2.
Pairs left apart on purpose, since the statements differ: `leftInverse_arrowTensor` with and without the box
indicator, `Modulus.stdLevelIndex_levelOfSubgroup` as cardinality against index, `exists_eq_map_mul_rep_mul`,
`theta_arrowProduct`, `isGeneric_unfoldStep` for a series against a function, `Data.exists_besselSystem` against the
Bessel system of an infinite place, and the pairs whose survivor takes arguments.

Request files (`out/*.requests.md`): every statement that was held under a `to relocate` marker or as a local
placeholder has moved or been replaced by a theory step; no marker or `once requested` comment remains. What the
requests still list is statements whose Lean proof is unread, held under the `…Internals` hole that uses them
(`HeightLe.nonneg`'s four prerequisites, `rallis_inner_product_euler`, the Curve and Lift modules, and similar).

Lean modules of `New/` still without a mirror (no hole cites them): in `Columns` MarkedPrimeType; `Core` ClassCountBound,
ModuleIndex; `Curve` (twelve modules); `DiscreteSeries` (five); `Exchange` (twelve, from AlgebraicPartConjugates to
SteepParameters); `Filling` CrudeBoundDefs, GlobalSieve, GramLiouville; `GaloisRep` LabelUniqueness; `Lift` (eight);
`Patching` (two); `RealPlace` BandLimits, BesselCut, CellNeighbourhood, ComplexGauge, ComplexShells, FloorKernels,
GramSection, GramSectionBounds, Size, SobolevCell; `Rows` (eleven, from Carrier to StackedDeterminants); `Seesaw`
EqualLinesOrbit, FramesForY, LatticeAndTorsionDefs, LiftCharacters, LinesStep, StandardLatticeLevel; `Selmer` AptTupleDefs,
BlocksAndCocycles, CrystallineBound, OnePlaceDefect, RankOneDenominator, RibetCramer, ThickSpacing; `SiegelWeil` (two);
`TwistedHecke` (eight); `Weil` FockCoeffDecay. The `Lib/` leaf directories with no mirror are those under `Shimura`
(except IntegralModel, PeriodLattice), `Cohomology`, `PadicHodge`, `PadicComparison`, `CM` (except genus, local-height),
and the other directories no hole reaches.

## State after relocation pass 6

- Every opaque `…Holds`/`…Statement` predicate (2670) and every bundled sort with unexpressed fields (`CMField`, `NumberField`, `PadicEmbedding`, `PadicPlace`, `Parameters`, `Data`, `WeilData`, `CMBase`) carries a `// opaque:` line. The lines are generated from the quoting comment (Lean names, instance binders of the nullary predicates, a fixed vocabulary table), so each is a starting list for phase 2, not an audit verdict.
- Context sorts `StablyUnramifiedCMField` and `CMNumberField` are declared. The statements spelled `forall E: CMField; isStablyUnramified(E) -> …` in `lib/adelic/{cusp-forms,landherr,mass,rational-points,coprime-valuation}.b4m` (the `CMNumberField` form in the last) are rewritten to the sort binder; every consumer in the tree keeps checking, which shows that the two spellings are one formula. Still in the antecedent spelling: `lib/local-gl/trace-formula.b4m`, `lib/siegel-weil/{mass-ratio,one-vector}.b4m`, `lib/weil/dual-pair.b4m` (`isStablyUnramified(E) ->`) and `isCMField(F) ->` in `lib/siegel-weil/mass-ratio.b4m`, `lib/shimura/integral-model.b4m`, `lib/general/analysis.b4m`, `new/columns/{size-estimates,twisted-hecke-type}.b4m`, `new/data/{weil-data-of-e,different,chosen-place-levels}.b4m`.
- Bundled sorts declared (declarations and axioms only; no predicate changed its parameters, so steps 4 and 5 of `TYPECLASSES-GUIDANCE.md` section 8 remain): `WeilData`, `CMBase`, `PadicPlace`; `PadicEmbedding` is `PadicIso`.
- Need-holes repointed to the file that now states the lemma (`mathlib-d3.b4m`: `v_algebraMap_eq_valuation`, `Nat.Coprime.valuation_eq_one`, `algebraMap_ResField_eq_zero`, `heckeFun_comp`; `mathlib-d7.b4m`: `card_ResField`): the pred aliases the mirror's predicate (or is defined by its statement) and the theorem cites it with `[using theory(…)]`. Repointing to the mirror was undone where the mirror's own Internals hole lists the same need (PAINPOINTS 79).
- `lib/class-field/hecke-l.b4m` holds the statements of `HeckeL/EulerProduct` alone. The `HeckeCharacter` statements it held (`norm_map_chiFin`, `apply_det_eq_prod`/`matrix_ext_modulusResidue`, `stdLevelIndex_levelOfSubgroup`, `WeilData.norm_map_chiFin`, `norm_padic_eq_prod`) moved to `lib/class-field/hecke-character.b4m` (the duplicate `norm_padic_eq_prod` statement is unified), `stdLevelIndex` moved to `lib/adelic/unitary.b4m`, and their consumers in `new/seesaw` and `new/exchange` import the new owner. The d3 need-holes for `finprod_tame_eq_prod_reduceU1`, `matrix_ext_modulusResidue` and `norm_adeleExtension_eq_iff` are gone (cited from `hecke-character` and `places`); `exists_chiFin_pow_eq_prod` and `exists_pow_eq_prod` are stated theorems of `hecke-character.b4m`; `finite_idele_val_ne_one` and `eventually_unramified` are stated theorems of `hecke-l.b4m`, cited by `places` and `global`.

## State after relocation pass 7

`grep -rh 'cites "grh-2b4m still needs' --include=*.b4m . | wc -l`: 1282 before, 788 after. Before, 1259 of the cites sat on consumer need-holes
(`…Need`, `…Result`, `theLemma…`) and 23 on `…Internals` holes. After, 45 sit on consumer need-holes and 743 on `…Internals` holes: the
lemmas now live in the mirror that owns them, each with a theorem and an `Internals` hole cited `proof of <Lean name> unread`.
`holes.pl` reports 0 violations, no proof-graph cycle exists (checked by walking every theorem's cited facts through imports, aliases and
`fact` re-exports), and every `.b4m` passes `check --draft`.

- **Repointed to a stated mirror theorem: 218 need-holes** (95 cited "stated as <theorem>", 123 matched by Lean name). The hole and its
  alias became `pred <need>Holds = <mirror>.<pred>` plus a theorem `[using theory(<mirror>) <theorem>]`; only mirror theorems with a nullary
  statement were taken. Before each repointing the pass walked the mirror theorem's cited facts: none reached the need (PAINPOINTS 79), so none was
  left as a need for that reason. Where the mirror's own predicate was an alias of the consumer's, the declaration moved into the mirror
  (PAINPOINTS 80).
- **Relocated to a mirror that did not state the lemma: 995 consumer need-holes into 734 mirror theorems.** The quoting comment, the nullary
  predicate and an `Internals` hole cited `proof of <Lean name> unread` moved to the file the cite named; consumers needing the same lemma share
  one theorem (995 against 734).
- **Wrong paths corrected:** `lib/weil/{hyperbolic-space,zero-term}` to `mixed-model`, `{pair-splitting,theta-integral-laws}` to `dual-pair`,
  `shear-invariance` to `gauss-sum`, `lib/weil/model` to `construction`, `lib/adelic/space-defs` to `unitary`, `IsCompact.preimage_val` to
  `lib/general/groups.b4m`, `new/real-place`, `new/discrete-series`, `new/siegel-weil` to `new/realplace`, `new/discreteseries`, `new/siegelweil`
  (the spelling of the existing `new/` directories), and three `auto` cites in `lib/weil/construction.b4m` to the module that owns the lemma
  (`lib/adelic/adele-topology`, `lib/general/analysis`, `lib/general/number-theory`; their `@auto` comments now say the statement is not quoted).
- **Unified:** twelve twin theorems forward to the surviving statement (`theory(<survivor file>)`, pred aliased, twin Internals hole dropped);
  `exists_rat_norm_le_height` and `strongIntegral_apply` (each stated twice in its home), and the `theLemma…Fact` bridges of
  `dataInner_omega_left`, `rho_integrated_realCoord`, `denseRange_polyVector`, are gone; `LEAVES.md` lost the three removed entries. No std cite moved,
  so `GAPS.md` Part 2 is unchanged (1049 std cites before and after).

Remaining consumer need-holes (45):

- 36 cite a mirror that does not exist yet: `lib/discrete-series/theta` (9), `lib/general/topology` (3), `lib/adelic/maximal-compact`,
  `lib/cohomology/point-class`, `lib/discrete-series/joint-harmonic-unique`, `new/core/class-count-bound`, `new/curve/{conjugates-of-jets (4),
  depth-pairs, integral-vacuum (2)}`, `new/discreteseries/{bessel-existence (5), restriction-lemma}`, `new/realplace/{complex-gauge, complex-shells (4)}`,
  `new/siegelweil/aux-pair-vanishing`, `new/weil/fock-coeff-decay`. They wait for the mirror.
- 9 cite an existing mirror whose statement has parameters or whose need is not a nullary `…Holds()`: the six `mathlib-d7.b4m` holes marked
  "stated as <theorem>" (`span_piGBar`, `card_neg_signsW`, `auxLift_injective`, `fitsParams_auxPair`, `conjHolWeight_eq_add_kernelWeight`,
  `two_mul_card_detIndex_add_le`; the mirror theorems quantify over `D: Data`), `new/exchange/crude-modular-data.b4m` (`isConjApart_chosen`,
  `isChosen_iff`, same shape) and `mathlib-f6.b4m` `IsComplexConj.mul_self` (`local-duality` imports `places`).
  Repointing these restates the consumer's antecedent in the mirror's parameterised form.
- Statements with parameters in a mirror (29 candidates, for example `theIntegralAdelesAreOpenInTheFiniteAdeles` with `F: NumberField`) were not
  matched to nullary needs by the pass; their consumers were relocated by Lean name only where the mirror lacked the lemma, so a few lemmas are
  stated once nullary (consumer shape) and once with parameters (mirror shape), listed by `grep` on the shared Lean name.
