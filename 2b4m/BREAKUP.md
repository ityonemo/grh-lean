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
in the main repo's `MATHLIB_NEEDS.md`. Typeclass bookkeeping (`New/Data/Magnitudes`'s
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

## Parallel descent: files and what to relocate

Files added by the parallel descent, each mirroring the Lean module of the same path:
`new/data/{magnitudes,weights,weil-data-of-e}.b4m`, `new/seesaw/{index-types,bessel-generic}.b4m`,
`new/heights/heights.b4m`, `new/selmer/{fit-twists,fit-twists-exist}.b4m`,
`new/rows/{row-volume,lift-volume-height}.b4m`,
`new/filling/{setup,moments,poincare-series,lattice-chart,row-dimension,filling-admissible}.b4m`,
`lib/analytic/primes.b4m`, `lib/general/quad-field.b4m`, and `mathlib-dataexist.b4m`.

Statements stated in a file that does not mirror their Lean module. Each moves to its mirror and
its local copy becomes a `[using theory(...)]` step:

| statement | stated in | belongs in |
|---|---|---|
| `Data.short_forms`, `Data.enough_forms` | `new/endgame/long-forms.b4m` (placeholder holes) | `new/endgame/short-and-enough.b4m` |
| `Data.mk` and its accessors `rankOf`, `thickPlaces`, `primeAt`, `conjugateGeneratorOf` | `new/data/data-exist.b4m` | `new/data/admissible-data.b4m` |
| `Parameters.card_infinitePlace_E` | `new/endgame/short-and-enough.b4m` | `new/data/different.b4m` |
| `|chowlaSelbergConst d| ≤ P.c` | `new/endgame/short-and-enough.b4m` | `new/data/admissible-data.b4m` |
| `Data.thick`, `Data.nominalWeight` (`magnitudes.b4m`, `weights.b4m`) | those files | `new/data/admissible-data.b4m` |
| `Data.card_rowIndex`, with `rowIndexCount`, `rankParameter` | `new/filling/filling-theorem.b4m` | `new/seesaw/index-types.b4m` and `admissible-data.b4m` |
| `principalRepOf` | `new/filling/setup.b4m` | `new/trace/good-idempotent.b4m` |
| `bad_share_le`, `ramifyingOp_finrank_comap_and_short`, `card_piPlaces`, and the five `Lib/` holes `isCentralProj_sum_tupleIdem`, `inner_formRep`, `measureReal_pos_of_isLevel`, `reduceFamily_liftResidue`, `asAlgebraHom_eq_sum` | `new/filling/filling-theorem.b4m` | their own mirror files (`new/trace/bad-share.b4m`, `new/columns/chain-valuation.b4m`, `new/columns/column-defs.b4m`, `lib/...`) |

## Still frontier after the parallel descent

- `endgame`: the `bigOmega` bound (`seesaw/index-types.b4m`: `hasLogBound_rootDisc`, `prod_varpi_eq_rootDiscr_pow`).
- `longforms`: `heightLe_volume_rows` and nine lemmas under it, `exists_isFitFamily`,
  `volume_iota_eq_prod_liftVolume`, `heightLe_liftVolume_ratio`, `covolumeSq_le`, `le_of_hasLogBound`.
- `dataexist`: `differentIdeal_eq_span_of_dvd`, `dvd_differentIdeal_of_mem_sq`, `exists_norm_LFunction_le`.
- `filling`: the Moments, Petersson, residue-field and rows-versus-mass theorems; the columnCoords
  identity; the Bessel-coordinates theorem. Lean modules not yet reached: New/Filling 24 files
  (about 5,100 lines), New/Seesaw 19 files (about 2,300), New/Patching 2 files (about 420), plus
  every other `New/` and `Lib/` directory not listed above.
