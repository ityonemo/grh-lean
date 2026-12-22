# Fidelity audit

Per-theorem verdicts: faithful, restored, abstracted (what the opaque predicate leaves out), wrong. 'Abstracted' entries are the work list for phase 2: each names the vocabulary std must gain before the Lean statement can be written.

## auditA

# auditA audit (lib/adelic, weil, siegel-weil, shimura, cm)

Every theorem in these files states its Lean lemma as an opaque predicate (adeles, Haar measures, unitary groups, Schwartz-Bruhat
functions, hermitian spaces have no vocabulary). Verdict `abstracted(...)` below means: the comment quotes the Lean statement, the predicate
carries all of it, and the statement cannot be written in current vocabulary. Binders (E, F, w, D, ...) match Lean where expressible.

## restored / fixed
adelic/unitary :: anIntegerLiesInTheProductOfAnInjectiveFamilyOfPlacesExactlyWhenItLiesInEachPlace :: restored(hypothesis `w.Injective` as `isInjectiveFamily(w) ->`; pred moved here from shimura, shimura aliases it; shimura/integral-model hole and step repaired)
weil/construction :: theStandardLatticeIsOpen :: restored(domain: Lean `[NumberField E]`, was CMField; now `forall F: NumberField`; siegel-weil/torus-majorant consumer repaired)
siegel-weil/mass-ratio :: theLogMassRatiosAreAsymptotic :: restored(opaque pred over Data replaced by the real inequality over (E, j, u) with 8f <= 2^u, 4u+12 <= j, positivity guards for the logs, nonzero guards for the divisions; new vocabulary infinitePlaceCountOfField in mathlib-auditA.b4m; CONSUMER new/filling/filling-admissible BROKEN, see signature-changes)
adelic/mass :: everyVectorOfTheArchimedeanSpaceIsNearAPointOfTheScaledLatticeUpToTheFirstMinimum :: wrong(comment said "definite space V"; Lean's V is any Space E n s) comment fixed
siegel-weil/one-vector :: siegelsFormulaGivesTheClassSumOfTheVectorsOfAGivenNorm :: abstracted(comment lacked the summability conclusion `forall h, Summable (sigma h)`; added; K-invariance, compact support, measures and Schwartz-Bruhat test function inside the predicate)

## faithful at the predicate level (comment quotes the Lean statement; hypotheses live inside the opaque predicate)
adelic/adele-topology :: theResidueFieldOfAFinitePlaceHasThePlaceNormAsItsSize :: faithful
adelic/adele-topology :: aNonzeroIntegerScalesAFiniteFamilyOfFiniteAdelesIntoTheIntegralAdeles :: abstracted(adelic ring Ô, finite index family)
adelic/adele-topology :: theFieldIsDenseInItsFiniteAdeles :: abstracted(adele topology)
adelic/adele-topology :: everyFiniteAdeleIsAFieldElementPlusAnIntegralAdele :: abstracted(adeles)
adelic/adele-topology :: everyIntegralFiniteAdeleIsCongruentToAnIntegerModuloANonzeroInteger :: abstracted(adeles; a != 0 and x in Ô quantified inside the predicate)
adelic/additive-char-basic :: all 3 :: abstracted(additive character on adeles); abs-norm statement abstracted(place embedding Phi, product over places)
adelic/additive-char-defs :: both :: abstracted(adeles, exponential of trace)
adelic/adele-self-dual :: theAdditiveCharacterOfAnAdeleIsThatOfItsHalfTrace :: abstracted(adeles)
adelic/coprime-valuation :: both :: faithful
adelic/first-minimum :: all 4 :: abstracted(Hermitian space V, lattice norm; definite hypothesis `forall i j, s i = s j` of one_le_firstMinimum inside the predicate)
adelic/local-components, minkowski-second, reduction, frame-action, quotient-measure :: all :: abstracted(groups/measures/norms; packing and transference statements quote constants and hypotheses m>0, R>=0, rho>0)
adelic/unitary :: remaining 4 :: abstracted(levels, adelic ideals); bijective_quot_Ô and map_under_Ô nonzero element hypothesis quoted in the comment
adelic/mass :: theMassOfAFillingIsPositive, theMassOfAFieldIsPositive :: faithful
adelic/mass :: class sum / class integral / norm-one statements :: abstracted(classSum, Hecke double cosets)
adelic/mass :: aFiniteAdeleIsNearAFieldElementAtEveryInfinitePlaceModuloIntegers :: abstracted(adeles, Phi, norms)
adelic/poincare :: all 3 :: abstracted(Bessel subgroups of unitary groups)
adelic/cusp-forms :: theCovolumeOfShortFormsIs..., ...AdjoinedFamily..., theGramDeterminantIsBoundedByTheCovolume :: abstracted(Lean fixes one automorphism sigma of C; the b4m predicates quantify "at every place" inside, which is the universally closed form: equivalent, not literal)
adelic/cusp-forms :: theScaledPairingOfIntegralFormsIsIntegral, theLevelSpaceDimension..., Weyl gauge/norm lemmas, theStandardPrincipalLevelHasPositiveVolume, theIntegralOverTheQuotient... :: abstracted(forms, gauges, Haar measure)
adelic/cusp-forms :: thePrincipalRepresentationIsUnitary :: abstracted(Petersson inner product)
weil/construction :: theStandardLatticeIsCompact, ...StableUnder... :: faithful (Lean: CMType E)
weil/dual-pair, mixed-model, unramified :: all :: abstracted(theta kernels, splittings, Schwartz-Bruhat functions, spherical Hecke)
siegel-weil/formula :: both :: abstracted(Siegel-Weil formula; hypothesis 2*card p < card m quoted in comment)
siegel-weil/torus-majorant :: all 4 :: abstracted(codifferent in self-adjoint finite adeles, ENNReal ideal zeta, Haar measure); hypotheses zeta<=2, |n|>=2mu+2, n*[E:Q]<=2^v quoted
shimura/integral-model :: both :: abstracted(frames, neat levels); the numeric hypotheses (two infinite places, injective family, (2n)^[E:Q] < prod q) are separate predicates
cm/genus :: aComplexNumberBoundedUnderAllTwoAdicIdentificationsIsAlgebraic :: faithful (forall c, forall iota over prime 2; hypotheses form the antecedent)

### auditA signature changes

changed: lib/siegel-weil/mass-ratio.b4m::theLogMassRatiosAreAsymptotic, `forall D: Data; logMassRatiosAreAsymptotic(D)` -> `forall E: CMField; forall j, u: Nat; <guards> -> ... -> |...| <= 2/2^u` (pred logMassRatiosAreAsymptotic removed), consumers: new/filling/filling-admissible.b4m::theFillingOfAnyDataIsAdmissible (alias line 39, hole antecedent line 62, step line 98)
  red: examples/grh-lean/2b4m/lib/siegel-weil/mass-ratio.b4m:51:20 via filling-admissible.b4m: error: reference not found: 'logMassRatiosAreAsymptotic'
changed: lib/adelic/unitary.b4m::anIntegerLiesInTheProductOfAnInjectiveFamilyOfPlacesExactlyWhenItLiesInEachPlace, `forall w; P(w)` -> `forall w; isInjectiveFamily(w) -> P(w)`; isInjectiveFamily moved to unitary (shimura/integral-model aliases it, so new/filling/near-terms and new/data/chosen-place-levels aliases still resolve), consumers: shimura/integral-model::aSubgroupBelowTheLevelOfManyPlacesHasTrivialStabilisers (repaired)
changed: lib/weil/construction.b4m::theStandardLatticeIsOpen, `forall E: CMField` -> `forall F: NumberField`, consumers: siegel-weil/torus-majorant::theGaussSumIntegralIsBoundedByTheIdealZeta (repaired)

## auditB

# auditB audit (lib/{general,analytic,cyclotomic,gln,local-gl,galois-rep,discrete-series,class-field,padic-hodge}, mathlib*.b4m, statements, numerals, main)

## restored / fixed
lib/general/number-theory.b4m :: lFunctionZerosAreSymmetric :: restored(`modulus(chi) != 0`, Lean [NeZero N]; also the Internals hole; voronoi.b4m restatement)
lib/general/quad-field.b4m :: aPowerOfAnIntegerOneModAPowerOfTwoMakesThePowerOfTwoDivideOneOfTwoProducts :: restored(removed the extra hypothesis |q|>1, absent in Lean; statement was weaker; Internals hole and the dependent bound theorem repaired)
comments: lib/general/groups.b4m actsSelfAdjointly now quotes Lean (general σ, form B) and says what the predicate does not express; lib/class-field/places.b4m cyclotomic-character comment states N ≠ 0; lib/local-gl/trace-formula.b4m "all still to state" narration removed.

## abstracted (opaque predicate or restriction; what is lost)
lib/general/analysis.b4m :: absoluteDiscriminant... / degreeIsTwiceTheInfinitePlaceCount :: abstracted(hypothesis is isCMField, Lean has IsTotallyComplex; CM implies totally complex so statement is weaker but exact for every consumer; changing it would break lib/shimura/integral-model, lib/siegel-weil/mass-ratio, new/data/different, new/data/chosen-place-levels)
lib/general/groups.b4m :: aCentralProjectionActsSelfAdjointly :: abstracted(only unitary rep; Lean: any σ ∈ Aut ℂ and G-invariant form B)
lib/general/groups.b4m :: other Statement preds (central convolution, tensor, characters, irreducible criteria, virtual characters), algebra/combinatorics Statements :: abstracted(opaque pred; comments quote the Lean docstring; binders of the typeclass context (finite groups, DVR O, equivalence e) are in prose only)
lib/local-gl/green.b4m :: theSumOfTheTupleIdempotentsIsACentralProjection :: abstracted(Lean: sum of tupleIdem over ANY finite set s of tuples; b4m: only the good-tuple family of Data D)
lib/local-gl/{green-functions,label-degree,shintani,trace-formula}.b4m :: all Statement preds :: abstracted(Hall functions, labels, GL_n, kernel forms are not in vocabulary)
lib/cyclotomic/{kolyvagin,odd-sha,voronoi}.b4m :: Statement preds :: abstracted(PadicIntegerRing O, cocycle components, Sha_odd, IsStickelbergerBound not in vocabulary; comments quote Lean)
lib/gln/*, lib/galois-rep/base-change.b4m, lib/discrete-series/bessel.b4m, lib/class-field/{global,local,places}.b4m :: Statement preds :: abstracted(adelic/Galois/measure objects not in vocabulary)
lib/general/linear-algebra.b4m :: aClassTranslateOfARepresentative... :: abstracted(double cosets)
lib/general/number-theory.b4m :: class lattice, graded-box, classNumber_le :: abstracted(adelic lattices, class number)

## faithful (checked against Lean)
number-theory: chiKIsTheLegendreSymbol, everyDirichletCharacterIsInducedByAPrimitiveCharacter..., entireLVanishes (definitional hole)
analysis: dvd_differentIdeal_of_mem_sq, differentIdeal_eq_span_of_dvd, ostrowski_taussky, rootDiscr_pos
linear-algebra: fischer, hadamard, norm_det_sq_le_of_posSemidef, exists_ringEquiv_extend
quad-field: absNorm_span_eq_mul_star, c₀_mul_one_sub, different_eq_span_and_adjoin_c₀, exists_natCast_mem, prime_inert_or_eq_mul, q_eq_iff_legendreSym_ne_neg_one, two_pow_le_of_pow_eq_one, natCast_mem_iff_dvd
analytic/primes: exists_norm_LFunction_le, eventually_mul_norm_deriv_entireL_lt (deriv differentiability guard added; always true), exists_prime_modEq_one_log_mem
analytic/landau: IsPolar.landau, entireL_ne_zero, tendsto_sub_mul_logDeriv_entireL, LSeriesHasSum_mul_vonMangoldt, laplace_pow (multiplied through by s^(k+1), guard-free), integrableOn_laplace_of_abs_le, quadTwist_apply, quadTwist_ne_one
analytic/dirichlet-theta, polya-vinogradov, quadratic-twist: all theorems
padic-hodge: mk_complex_eq_mk_padicAlgCl
mathlib.b4m holes, mathlib-lib.b4m vocabulary, statements.b4m (4 statements vs Statements.lean), numerals.b4m, main.b4m (5 theorems vs Main.lean): faithful

### auditB signature changes

changed: lib/general/number-theory.b4m::lFunctionZerosAreSymmetric (and its Internals hole), old binders `forall chi; forall s; re(s) != ZERO_REAL -> s != ONE -> lFunction(chi,s)=ZERO -> ...` -> same with `modulus(chi) != ZERO_NAT ->` inserted first among the antecedents (Lean `[NeZero N]`).
  consumers: lib/cyclotomic/voronoi.b4m::everyNonzeroExponentHasAStickelbergerBound (repaired, own file; checks green);
             new/main.b4m::nonvanishingPutsTheZerosOnTheLine (hole antecedent ~line 606 and step `the-zeros-are-symmetric` ~line 618-624 restate the old statement: must gain `modulus(chi) != ZERO_NAT ->`; the hole's second antecedent already carries the modulus facts) -- NOT repaired (not my file). Logged in COORDINATION.md.
  Expected error in new/main.b4m: the step `the-zeros-are-symmetric` no longer matches `lFunctionZerosAreSymmetric` (could not confirm line: tree currently red elsewhere, lib/siegel-weil/mass-ratio.b4m:50, :177 are other agents' files).

changed: lib/general/quad-field.b4m::aPowerOfAnIntegerOneModAPowerOfTwoMakesThePowerOfTwoDivideOneOfTwoProducts, old antecedent list had an extra `lessThanNat(ONE_NAT, natAbs(q)) ->` (not in Lean's two_pow_dvd_or_of_pow_eq_one) -> removed. consumers: only aPowerOfAnIntegerOneModAPowerOfTwoBoundsThePowerOfTwo in the same file (repaired).

## auditC

# auditC audit (rows, heights, selmer, columns, trace, exchange, endgame/long-forms)
(curve/ and lift/ directories do not exist under new/.)

## Faithful (compared against Lean signature)
- heights/heights :: theHeightIsMonotone, theHeightOfAProductIsAtMostTheSumOfTheHeights, theHeightOfAPowerIsAtMostThePowerOfTheHeight, theProductFormulaMakesTheHeightOfOneNonnegative :: faithful (HeightLe.mono/mul/pow/nonneg)
- heights/one-determinant :: fewTranslatesOfASpreadFamilyNearlySpanTheTarget :: faithful (eta = 1/b^2 cleared; the rowDim = 0 branch covers phi = 0/0 = 0)
- rows/hecke-value-height :: theInverseRatiosOfHeckeValuesHaveASmallHeight :: faithful
- rows/lift-volume-height :: theLiftVolumesHaveASmallHeight :: faithful
- columns/chain-valuation :: theRamifiedColumnsAreSpannedByTheShortOnes :: faithful (IsShort = integral at all p and conjugate norms <= B)
- columns/size-estimates :: theAllowedLossesAreBoundedByTheBudget :: restored(comment now states U is a finite set; NatSet carries no finiteness in vocabulary)
- columns/local-statement :: theColumnsHaveModulesOfBoundedIndexOnWhichTheChainIsDivisibleAtEveryPrime :: faithful up to hasIntegralColumnSubmoduleOfIndex (opaque, comment quotes Lean)
- exchange/algebraic-part-defs :: everyBlockOfTheChainFitsInTheFinalRank, theRowParameterIsStrictlyDecreasing, theDoubledParameterOrdersTheRowIndicesByTheirNumbersInReverse :: faithful
- exchange/cost-of-squares :: aScalarWithNormSquaredAPowerOfTheResidueRingSizeCostsNoSquares, theCostOfAProductOfScalarsIsAtMostTheSumOfTheirCosts :: faithful
- exchange/crude-rows :: theRowsAreSpannedByCrudeRows :: faithful (2*m*m squares)
- exchange/triangle-level-exponent :: aFamilyDifferingByPowersOfTheLevelNormHasTheSameHeightBound :: faithful
- endgame/long-forms :: theVolumeRatiosOfAFitFamilyHaveAHeightBoundedByTheCovolume, theSquaredVolumeRatiosOfAFitFamilyHaveASmallHeight, aLargeFamilyOfRowsHasSmallIndexAndCovolume, theIntegralFormsBoundTheCovolumeBelow :: faithful (hn written b^2 rowDim <= b^2 n + 4 rowDim; covolume at every sigma folded in covolumeAtMost; extra 0<1+b^2 guard conjunct harmless)
- endgame/long-forms :: theMagnitudesOfDataAreBounded :: abstracted(squaresCostIsWithinBudget opaque; comment quotes the CostsSquares comparison)

## Abstracted (statement is an opaque predicate over D; Lean quantifies over many more binders)
- rows/comparison-forms :: everyLiftHasComparisonForms :: abstracted(hasComparisonForms(D,j) stands for exists gamma, A, gl: gamma theta != 0 and |gamma theta/gamma 1|^2 = ratio of Hecke value products, adjoint(goodLift) o gl theta = gamma theta . A, A surjective, tested, integral at all l prime to levelNorm, bounded at trivial twist by exp(2 r B0); not expressed in vocabulary)
- rows/member-kernels :: all 3 :: abstracted(general lemmas exists_isHCParam_of_hasGap [hyp HasGap lost], norm_jet_le_of_isAdmissibleComb [IsAdmissibleComb, sigma, c, g, h, schur-jet clause lost], boxes_le_of_isHCParam [binders e,l,kappa,beta lost] specialised to the Data D)
- rows/monomial-coefficient-vector :: theGoodPartOfAFormKeepsItsLiftIntegral, theGoodPartOfAFormHasABoundedNorm :: real statements over opaque scaledLiftIsIntegral / conjugate norm predicates (comments quote Lean); not checked line by line
- rows/row-volume, rows/separation :: all :: abstracted(opaque D-predicates)
- heights/one-determinant :: aBoundedGramDeterminantAndIntegralRecombinationBoundTheVolumeRatios :: abstracted(hypotheses hu: (u o) injective, he: forall finite U, sum e <= delta with e a bound variable, Lambda, w pairings integrality, l recombination all folded into recombinesIntegrally(D,y,theta,gamma,k,delta); e and Lambda hidden)
- heights/one-determinant :: aFamilyOfRowsExtendsToABasisByMembersOfASpanningSet :: abstracted(completesToABasis comment gives finrank = n+k, linear independence of y+z, z in S; k not exposed)
- heights/one-determinant :: theDimensionOfASubspaceIsBoundedByTheDyadSum, theInnerProductOfTranslateSumsIsTheCardinalityTimesTheSum :: abstracted(nullary predicates; whole Lean statements lost: Hilbert-space vocabulary absent)
- columns/chain-valuation :: theRamifyingOperatorPullsASubspaceBackToAlmostItsDimension :: abstracted(general finset s of places specialised to all infinite places; second conjunct IsShort B phi -> IsShort (4^#s B) (ramifyingOp s phi) not expressed; guard 1 < N added as conjunct since Lean uses (N-1)^-1)
- columns/chain-valuation :: aChainOfLiftsOfAColumn..., theFormsOfALevelWithTrivialClassStabilisers... :: abstracted(opaque; second is a nullary predicate)
- columns/local-statement :: theChainOfThetaLiftsHasSquaredNormBoundedBy... :: abstracted(Lean fixes a datum Psi with IsGoodDatum 1 Psi; bmuForm(D,phi) has no Psi and the goodness hypothesis is lost; restoring needs a Psi binder on column-defs::bmuForm, owned by this audit but consumed by endgame/short-and-enough)
- columns/column-defs :: thePlacesDividing..., theNumberOfIdempotentPlaces..., rest :: abstracted(opaque D-predicates); piPlaceCount = infinitePlaceCount faithful
- columns/jet-exponent-bound, size-estimates (5 of 6), twisted-hecke-type :: abstracted(opaque D-predicates, comments paraphrase Lean)
- selmer/* (all 56 theorems) :: abstracted(each is `forall D; P(D)` with P opaque; Lean binders such as l, iota, O, c, theta, Psi, r, n, S, T, a, b are folded into P; the comments paraphrase but omit instance hypotheses [ThePrime l], [Fintype r], [Nonempty n], [NeZero N]); except
  - selmer/denominator-bound :: shortSelmerGroupsBoundTheDenominators :: abstracted(binders kappa, tau only; hypotheses hq IsAuxTwist, hw spanning-by-rows, O, E, Z folded into predicates)
  - selmer/twist-for-rows :: someTwistMakesEverySelmerGroupShort :: abstracted(Lean: finite I, representations R_i each IsRow, M; hypothesis folded to everyEigensystemHasARowServingAllTwists; modulus M not a binder)
  - selmer/fit-twists-exist :: aFitFamilyOfTwistsExists :: faithful
  - selmer/fit-twists :: aFitFamilyHasBoundedDenominators :: abstracted(hasBoundedDenominators opaque)
- trace/* :: bad-share theTupleIdempotentsLeaveOutLittle :: abstracted(Lean bad_share_le has general q, M, r, f, eps, L with hypotheses 1<r<q, eps<=1, (1+M+2r)/q <= eps, 2r(2(r log q)+1)L <= f; conclusion coefficient <= f eps + exp(-L). b4m states the specialised b^-8/2 bound)
- trace/good-idempotent :: theLiftCountIsTwiceTheNumberOfPlanesPlusTwo :: faithful
- trace others, exchange others :: abstracted(opaque D-predicates)
- exchange/triangle-level-exponent :: other two :: abstracted(opaque)

### auditC signature changes

# auditC signature changes
No signature changes. size-estimates.b4m: comment only.
Candidate (not done): columns/column-defs::bmuForm would need a datum binder Psi and an isGoodDatum hypothesis on columns/local-statement::theChainOfThetaLifts...; consumers in endgame/short-and-enough.

## auditD

# auditD audit (new/filling, new/realplace)

Overall: 104 theorems. Every theorem except those listed under "faithful" states a Lean statement as an opaque predicate
(`pred p(S: Filling)`); the pred comment paraphrases the Lean statement, the Lean hypotheses (instances, measures, sets T,
levels F, Haar measures, `[StablyUnram E]`, `[WeilData E]`) are not expressed. Verdict for all of them: abstracted(whole statement opaque;
vocabulary for adelic groups, levels, measures, amplitude sums does not exist in std/mathlib*.b4m).

## faithful (real statements)
setup :: theClassesOfAFillingAreNonempty, theBesselCoordinatesOfAFillingAreNonempty (adm antecedent matches Lean), theBesselDegreeOfAFillingIsPositive,
  theUnipotentCovolumeOfAFillingIsPositive; column-coords :: theColumnsAreCoordinatized... (dim = classCount*besselCoordCount);
  moments :: theTranslatesOfAColumnSystem... (hypotheses hρ,hQ,hg,hb,hc,hD,conclusion all expressed; not expressed: Module.Finite V, WeilData);
  degree-bounds :: theLogOfTheBesselDegree... antecedents real; its conclusion pred is opaque.

## restored
amplitude-sums :: theAmplitudeSumVanishesWhereTheCharacterDoesNotAgree, theAmplitudeSumIsTheIntegralOfTheKernelAgainstAChangeOfWeight:
  Lean has `[S.IsAdmissible]` in scope; statement now `forall S; isAdmissibleFilling(S) -> ...` (call sites in block-bound repaired).
box-partition :: theCutoffSumsOverABoxAreBounded: comment said "box volume"; Lean bound is b^(6 n² dim V)·x; comment corrected.

## wrong (NOT fixed, see below)
top-floor :: all six theorems (theIntegralGroupOfAStandardLevel..., theBottomValueOfTheFloorForm..., theCosetsOfAnIntermediateGroup...,
  theMassRatioOf..., theEnergyOfAStandardLevel..., thePacketSumsOfAStandardLevel...): the Lean lemmas are about a generic standard level
  (A, ι, 𝔰, T, F : Level) with NO Filling and NO admissibility; the b4m quantifies `forall S: Filling; isAdmissibleFilling(S) ->`. Correct shape: nullary
  preds like realplace/local-theorem. Left because moments.b4m, schur-style consumers cite them with the adm form (fix = drop `forall S: Filling; isAdmissibleFilling(S) ->`
  in top-floor and the two cites in moments).

## abstracted, with extra hypothesis (weaker than Lean; Lean has no admissibility)
Lean statements hold for every Filling (b>=1000 etc. are structure fields, not IsAdmissible), but b4m has `isAdmissibleFilling(S) ->`:
 near-terms :: theSizeBoundsHoldForAnAdmissibleFilling (Filling.of_size_bounds), theTermsOfNonzeroDiscriminantHaveTheLastLevel (hasLevel_last),
   theElementCongruentToOneAtTheChosenPlacesIsOne (needs StablyUnram only), thePowersOfTheLevelPrimeUpToTheTailBound... (pow_le_tailScale),
   theFourthPowerOfTheTailScaleIsAPowerOfTheBase, aTranslateOfANearTermByTheFrameFixingUnipotentsIsNear;
 global-to-local :: theLevelOfAFillingIsTheCongruenceGroupAtTheChosenPlaces, theReductionOfTwoElements..., theMeasureOfALevelIsTheImageOrder...;
 link-pairing :: theIndicesOfATermOfAGivenLevelAreAtLeastOne (needs StablyUnram only).
Not changed: removing the antecedent would break ~25 call sites (`forall S; isAdmissibleFilling(S) -> ...` restated steps) in files of other owners.
Fix is mechanical (drop the antecedent in statement, hole and every restated step).
Also inexact: near-terms :: termsWithTheSameFrameDifferByAFrameFixingClassUnipotent comment says "same class"; Lean: terms over (c,r,c') and (c,r,d) with equal frame image, conclusion c'=d and γ⁻¹u ∈ classUnip₀.

## abstracted (other), comments checked against Lean
amplitude-sums, block-bound, box-partition, crude-energy, eichler-flag, filling-admissible, filling-data, filling-theorem, finite-system, fixed-lines,
global-to-local (rest), lattice-chart, level-bridge, poincare-series, row-dimension, schur-test, stable-cells, standard-level, thin-classes, unipotent-covolume,
degree-bounds (1,3), bessel-system, all realplace files: comments name the Lean lemma and paraphrase its conclusion; not individually line-by-line verified
for every constant (exponents, quantifier nesting inside the opaque pred are unchecked).
Dropped Lean hypotheses in realplace/local-theorem: `Gauge`, hk, hΘ, hS, hq, hc are all folded into the pred (no vocabulary).

### auditD signature changes

changed: new/filling/amplitude-sums.b4m::theAmplitudeSumVanishesWhereTheCharacterDoesNotAgree, ::theAmplitudeSumIsTheIntegralOfTheKernelAgainstAChangeOfWeight,
 `forall S: Filling; P(S)` -> `forall S: Filling; isAdmissibleFilling(S) -> P(S)`; consumers: new/filling/block-bound.b4m (repaired, same owner). No external consumers found by grep.

## auditE

# auditE audit (seesaw/, data/, endgame/{short-and-enough,prime-error,one-sided-criterion}, main)

## new/main.b4m
main :: starInequality :: faithful (m*remainder <= (log b)^2 * budget, all D)
main :: thePrimeErrorIsEventuallySmall :: faithful (0<eps, 100 eps<1 == 0<eps/6, eps<1/100; exp 8eps-1/2; "Eventually" as exists threshold, forall x>0, x>=threshold; primeError(primeOf P, levelOf P, x) = primeError P.d P.N0 x)
main :: generalizedRiemannHypothesis :: faithful (target predicate lives in statements.b4m, not audited)
main :: nonvanishingPutsTheZerosOnTheLine :: restored(modulus(chi) != 0 guard on the symmetry step and hole antecedent, per auditB's COORDINATION entry)
main :: nonvanishingPutsTheZetaZerosOnTheLine :: faithful

## endgame/one-sided-criterion.b4m
entireLHasNoZeroWhereThePrimeErrorIsSmall :: faithful (NeZero M = level != 0; IsUnit a = gcd(residue,level)=1; d = a in ZMod = mod equality; 1/2<beta = 1<beta+beta; primeError eventually <= x^(beta-1); rho with beta<Re rho; every chi mod level)
twoPolarFunctionsHaveAWindowWhereOneIsNearlyBelowTheOther :: faithful (t in atTop, X in [0,e^t], u in [t,t^2], E u - X E' u <= e^-t)

## endgame/prime-error.b4m
theLaplaceTransformOfThePrimeErrorIsPolar :: abstracted(residue function primeErrorResidue and primeError are opaque opers, defined only by comments that quote the Lean text completely; hypotheses prime d, level != 0, d = 7 mod 8, gcd(level,d)=1 all present)
thePrimeErrorIsTheWeightedSumOfTheTwistedVonMangoldtFunctionLessTheMainTerms :: faithful (extra redundant guard totient(level) != 0 follows from level != 0; weightedLambdaSum opaque, comment quotes it)
theMeanLogDerivativeAtOneIsTheChowlaSelbergConstant :: faithful
theTwistedVonMangoldtWeightIsNonnegativeAndAtMostTwiceItsArgument :: faithful (b4m adds isPrime(d), which Lean has as Fact d.Prime)

## endgame/short-and-enough.b4m
theRemainderIsTheWeightedPrimeErrorDifference :: faithful
theMainHeightAndTheRemainderAreCrudelyBounded :: faithful
theBoundedExponentsOfPrimesAreTheValuationsOfARationalNumber :: abstracted(NatSet is an opaque sort; "T is a finite set" is now in the sort comment but not enforced; exponentLogSum / padicAbsOfPrimePower opaque, comments added)
theHeightPerRowIsAtMostTheMainHeightLessTheRemainderPlusTheBudget :: faithful (heightPerRow, mainHeight opaque; level-window antecedent strengthened, see index-types)
aRationalMultipleOfTheProjectedPoincareSeriesGivesShortFormsOfSmallIndex :: abstracted(IndexLe, scaledPoincare, liesInIntegralTranslates opaque; IndexLe definition now quoted in the comment; shape of conclusion faithful)
fewTranslatesOfTheProjectedPoincareSeriesNearlySpanTheRows :: faithful ((1-4/b^2)D <= dim written b^2 D <= b^2 dim + 4D, equal since b=exp(logB)>0)
(also the remainder_eq/abs_mainHeight statements use bigScale=exp(logB)>0)

## data/admissible-data.b4m
aDataExistsWithAnyFieldsThatSatisfyItsConditions :: abstracted(all Data.mk conditions present: s<=32 logX, scale, m,r windows, m_pow/r_pow with the SAME e, thick_eq_neg_one_mod, three_term (324 s), g primes, g = 1 mod N1 d, Mw^2 | g-1, g0!=g1, g in [b^10,b^11], pi*conj pi = g0 g1, prime window; lost: thick set T is an opaque PlaceSet, not enforced finite; sizeConstant(P) is typed Nat while Lean's P.c is real)
theChowlaSelbergConstantIsBoundedByTheSizeConstant :: faithful modulo sizeConstant being Nat-valued (see above)
theScalesOfDataAreSeparated, aDataWithAnotherSecondScaleExists :: faithful (positivity guards logX1>0, logB>0 added for log; implied in Lean by the scale field)

## data/chosen-place-levels.b4m
everySubgroupOfTheChosenLevelLeavesTrivialStabilisers :: abstracted(stabilisersAreTrivial, isBelowChosenLevel opaque predicates over (D, K, cardinality of n); hypotheses card n <= 2 n_m present)

## data/data-exist.b4m
thereAreTwoPairsOfPrimesWhoseCrossProductIsPrincipal :: faithful
thereIsAThreeTermFreeSetOfPlacesInACosetOfACyclicGroup :: abstracted(Lean is for any commutative groups and hom phi; b4m states only phi = placeClass at 2^(s+1) on the infinite places; adds n != 0, M != 0 (Lean holds trivially otherwise); T not enforced finite)
dataExistAtEveryLargeScale :: faithful (eta = eps/6; log b > 0 added; towerDeg/log b <= #thick cleared of division, equal since log b > 0)

## data/different.b4m (13 theorems)
all faithful except abstractions of sorts: Phi s, places, (Z/m)^x are opaque sorts with P,s,m passed as arguments (DECISION in file). aPrimeDividingTheTowerLevelDividesTheNormOfTheGenerator states 4p | d+1 for (d+1)/4 divisible by p, equivalent as 4 | d+1. theParameterPrimeIsSevenModEightAndCoprimeToTheLevel :: faithful (gcd with N0 = level). theConductorTimesThePrimeLiesInTheDifferent..., differentGenerator... :: abstracted(opaque opers for E, root discriminant, v(varpi); comments quote Lean)

## data/magnitudes.b4m
everyThickPlaceHasClassMinusOne :: faithful (abstract sorts)
theCountsOfDataAreWithinTheirLogBounds :: abstracted(opaque predicate countsAreWithinTheirLogBounds(D); comment lists m, t, f, a bounds; not listed: k, h2, h, b1, b2, g, gProd, n_m bounds, towerDeg bound)
theRankIsOneLessThanTheChainLengthAndTheLiftCount :: faithful
theLiftCountIsEven :: faithful
aRealNumberAtLeastAnExponentialRoundsUpToTheNextMultipleOfTheStep :: faithful

## data/weights.b4m
theNominalWeightIsNonnegative :: faithful
theLogOfALiftWeightIsAtMostTheLogOfTheNominalWeightPlusTheInverseOfTheMainScale :: faithful (log guards added: both weights > 0, x != 0)
theNominalWeightIsAtMostTheLiftWeightLessTheHalfGap :: faithful

## data/weil-data-of-e.b4m
aPrimeOneModTheTowerLevelTimesThePrimeSplitsInTheQuadraticField :: faithful
theInfinitePlacesAreInBijectionWithThePlacesDividingThePi :: abstracted(Lean lemma is for any p = 1 mod N1 d prime and a in O_E with a conj a = p c, gcd(c,p)=1; b4m states only the instance a = pi, p = N for a Data; the instance a = piGBar, p = g_i used by chosenEquiv is not stated)

## seesaw/index-types.b4m
theDifferentGeneratorOfAnInfinitePlace...Scale, theRootDiscriminant...Scale, theBigOmega..., theBigOmegaOfTheData..., theLogarithmOfTheLevelTarget... :: faithful
theLevelIsAPrimeWhoseLogarithmIsInTheWindowAboveTheTarget :: restored(N = 1 mod Mw^2 conjunct added: the level N is chosen from exists_prime_window; without it N_modEq_one's hole was unprovable)
theLevelPrimeIsOneModuloTheCyclotomicConductor :: abstracted(conclusion is an opaque predicate owned/aliased by columns/column-defs; antecedent window now carries the congruence)
theRowIndexHasTheRankParameterManyElements :: faithful
logLevelTarget (oper) :: abstracted(opaque; comment now quotes the Lean formula)

## seesaw/seesaw-theorem.b4m
theSeesawIdentityHoldsForEveryTwist :: faithful (exists nonzero c, forall twist exists good datum psi, forall phi)
theSeesawIdentityHolds :: abstracted(derived instance; the datum psi is hidden in the opaque bmuForm; no Lean lemma of this name)
theUnfoldingOfAStageIsAnAdmissibleCombination :: abstracted(opaque predicate; comment quotes Lean)

## seesaw/admissible-comb.b4m (9)
all faithful (bind, normUnit_smul, single, map, smul, of_sum, of_eq_isOfFinOrder_smul, map_bilinear, pure); IsAdmissibleComb opaque, definition quoted
## seesaw/admissible-evaluation.b4m (5)
translation lemmas (2) :: faithful modulo opaque sorts; the other 3 (graded lattice, exists_isAdmissibleEval_std, isAdmissibleEval_finEval) :: abstracted(opaque setting/evaluation predicates, comments quote Lean hypotheses)
## seesaw/bessel-generic.b4m (6), double-lift-value (2), edge-pair (1), gradings-of-y (5), integral-as-coset-sum (2), moved-vacuum-comb (1), unfolding-stages (2)
:: abstracted (opaque predicates standing for the Lean statements; comments quote the Lean text; hypotheses stated in the comments are present: e.g. j < m for isArrow_datumY, i <= varrho / 2i < 2varrho+1 for the stage lemmas)
## seesaw/good-datum-exists.b4m (3)
exists_isGoodDatum_of_invariant, exists_isAdmissibleComb_reducedVacuum :: faithful (denominators cutBound^(2m), size cutBound^(2m) * cutBound^(2 varrho+2), p = (Q = empty))
theEvaluationOfEachPairOfStepsIsAdmissible :: abstracted (opaque evaluation setting; i <= varrho present)
## seesaw/integral-away.b4m (4)
aQuotientDividingAPowerOfTheLevelIsIntegralAwayFromIt :: abstracted(extra hypothesis c != 0; Lean holds for c=0)
aPointIntegralAwayFromTheLevelIsIntegralAboveEveryPrimeCoprimeToIt :: abstracted(extra hypothesis isPrime(l); Lean needs only gcd(l,q)=1; consumer good-datum-exists.b4m:472 is in my files)
other two :: faithful modulo opaque predicates

### auditE signature changes

changed: new/seesaw/index-types.b4m::theLevelIsAPrimeWhoseLogarithmIsInTheWindowAboveTheTarget, conclusion gains a last conjunct congruentMod(levelPrime(D), ONE_NAT, powerNat(levelOmega(parametersOf(D), towerExponent(D)), TWO_NAT)); consumers: new/endgame/short-and-enough.b4m::theHeightPerRow... (repaired), new/seesaw/index-types.b4m::theLevelPrimeIsOneModuloTheCyclotomicConductor (repaired); no consumer outside my files.
changed: new/main.b4m::nonvanishingPutsTheZerosOnTheLine, hole and step gain `modulus(chi) != ZERO_NAT ->` (auditB's request); no consumers.
red lines at the end: examples/grh-lean/2b4m/lib/siegel-weil/mass-ratio.b4m:51:20: reference not found 'logMassRatiosAreAsymptotic' (auditA's file in flux, reached from index-types/short-and-enough/main imports).


## Repair pass

1. new/filling/top-floor.b4m, all six theorems (theIntegralGroupOfAStandardLevel..., theBottomValueOfTheFloorForm..., theCosetsOfAnIntermediateGroup..., theMassRatioOfAnIntermediateGroup..., theEnergyOfAStandardLevel..., thePacketSumsOfAStandardLevel...): the predicates are now nullary (no Filling, no admissibility), as the Lean lemmas are about a generic standard level; the cites in new/filling/moments.b4m and new/filling/finite-system.b4m are restated without `forall S: Filling; isAdmissibleFilling(S) ->`.
2. Admissibility antecedent removed where Lean has none: new/filling/near-terms.b4m (theSizeBoundsHoldForAnAdmissibleFilling, theTermsOfNonzeroDiscriminantHaveTheLastLevel, theElementCongruentToOneAtTheChosenPlacesIsOne, thePowersOfTheLevelPrimeUpToTheTailBoundAreBoundedByTheTailScale, theFourthPowerOfTheTailScaleIsAPowerOfTheBase, aTranslateOfANearTermByTheFrameFixingUnipotentsIsNear), new/filling/global-to-local.b4m (theLevelOfAFillingIsTheCongruenceGroupAtTheChosenPlaces, theReductionOfTwoElementsAgreesExactlyWhenTheirQuotientIsInTheCongruenceGroup, theMeasureOfALevelIsTheImageOrderTimesTheMeasureOfTheCongruenceGroup), new/filling/link-pairing.b4m (theIndicesOfATermOfAGivenLevelAreAtLeastOne). Holes and every restated step in box-partition, block-bound, thin-classes, schur-test, crude-energy, finite-system, amplitude-sums, moments are repaired; the consumers' own antecedents keep admissibility.
3. new/data/admissible-data.b4m::sizeConstant: `Nat` -> `Real`; `toReal(sizeConstant(..))` is now `sizeConstant(..)` in all scale conditions (about 20 files).
4. new/columns/column-defs.b4m::bmuForm gains the datum: `bmuForm(D, psi, phi)`, with `trivialTwist(D)` for the twist 1. new/columns/local-statement.b4m::theChainOfThetaLiftsHasSquaredNormBoundedByTheColumnPlusTheHeightPerRowAndGains takes `psi: Datum` and `isGoodDatum(D, trivialTwist(D), psi)`. new/seesaw/seesaw-theorem.b4m::theSeesawIdentityHolds now states `exists psi` good for the trivial twist with poincareForm = bmuForm(D, psi, phi); new/endgame/short-and-enough.b4m restates both.
5. new/trace/bad-share.b4m: new theorem theTupleIdempotentsLeaveOutLittleInTheRegularRepresentation states `bad_share_le` in q, M, r, f, eps, L with 1<r<q, M != 0, eps<=1, (1+M+2r) <= eps q, 2r(2(r log q)+1)L <= f (plus the positivity guard 0<q for log); the conclusion is the opaque predicate theTupleIdempotentsLeaveOutAtMostTheBadShare (group algebra, tupleIdem and goodTuples are not available). theTupleIdempotentsLeaveOutLittle is the specialisation, with the general theorem as its hole antecedent.
6. new/columns/chain-valuation.b4m::theRamifyingOperatorPullsASubspaceBackToAlmostItsDimension: general in a set s of places (sort PiPlaceSet, #s), with the second conjunct IsShort B phi -> IsShort(4^#s B)(ramifyingOp s phi) (new sorts Column, PiPlaceSet, pred isShort, oper ramifyingOp). Consumer new/filling/filling-theorem.b4m restated.
7. new/seesaw/integral-away.b4m: aPointIntegralAwayFromTheLevelIsIntegralAboveEveryPrimeCoprimeToIt loses `isPrime(l)` (Lean omits `Fact l.Prime` there); aQuotientDividingAPowerOfTheLevelIsIntegralAwayFromIt loses `c != 0`. Consumers in good-datum-exists, admissible-evaluation, seesaw-theorem restated.
8. new/filling/near-terms.b4m::theTermsWithTheSameFrameDifferByAFrameFixingClassUnipotent: comments now state the Lean statement (terms over (c,r,c') and (c,r,d), equal frame image, c' = d and gamma^-1 u in classUnip0). The statement stays an opaque predicate.
9. isCMField vs IsTotallyComplex: not changed.

## Repair pass 6

- new/filling/filling-admissible.b4m :: theFillingOfAnyDataIsAdmissible :: restored(the mass-asymptotics antecedent and step carry `isStablyUnramified(E) ->`, as theLogMassRatiosAreAsymptotic now states it)
- new/heights/heights.b4m :: theProductFormulaMakesTheHeightOfOneNonnegative :: restored(hole antecedent and step use the general `forall ell: Nat; isPrime(ell) -> ...` form of aComplexNumberBoundedUnderAllTwoAdicIdentificationsIsAlgebraic)
- new/main.b4m :: a-data-with-another-second-scale-exists step and hole antecedent :: restored(the full conclusion with rankOf, thickPlaces, primeAt 0/1, conjugateGeneratorOf)
- new/main.b4m :: entireLVanishesWhereTheLFunctionDoes step and hole antecedent :: restored(`modulus(chi) != ZERO_NAT ->`)
- lib/adelic/space-operations.b4m :: aUnimodularMatrixOverTheIntegralAdelesHasAnOrthonormalFrame, theStarOfTheNormMinusOneAdeleTimesItselfIsMinusOne :: restored(E: CMField parameter, `isStablyUnramified(E) ->`; consumers new/exchange/standard-coefficients.b4m and lib/weil/dual-pair.b4m restated)
- lib/adelic/cusp-forms.b4m :: theSignedSpaceOfAllOnesIsStandard :: restored(E: CMField parameter, `isStablyUnramified(E) ->`)
- lib/adelic/landherr.b4m :: landherrsTheoremForSpacesWithAPoint :: restored(E: CMField parameter, `isStablyUnramified(E) ->`; consumers lib/weil/dual-pair.b4m, lib/local-gl/trace-formula.b4m restated); the same-signs hypothesis and the existential over a, g stay in the quoting comment
- lib/weil/mixed-model.b4m :: theOmegaNameFact; lib/weil/fock.b4m :: theHasDerivAtDetFact; lib/siegel-weil/formula.b4m :: theExistsFiniteGramFact, theDetKroneckerFact; lib/weil/dual-pair.b4m :: theDetKroneckerFact, theSumMemFact; lib/cm/local-height.b4m :: theSmulMemFact; lib/weil/construction.b4m :: theFiniteHeisenbergActionComposes, theInvFromBlocksZeroOfIsUnitIffFact; lib/weil/lift.b4m :: theIntegrableNormPowSmulDsKernelFact; lib/weil/periods.b4m :: theExistsIsCompactOfDefiniteFact :: restored(quoting comment completed from the Lean declaration)
- lib/weil/dual-pair.b4m :: theRangeOfTheArrowTensorIsTheKernelOfTheZeroTermMap :: unified(twin of theRangeOfTheArrowTensorIsTheFinitePartOfTheHomSpaceOfTheFlippedSum, same Lean `range_arrowTensor`; the misnamed copy is deleted, new/seesaw/edge-pair.b4m cites the other with `forall E: CMField`)
- lib/class-field/hecke-l.b4m :: theStandardLevelIndexOfTheLevelOfASubgroupIsTheCardinalityOfTheGeneralLinearGroupOfTheResidueRing :: unified(twin of ...IsTheIndexOfTheSubgroup; one theorem keeps the cardinality antecedent; new/exchange/grid-first-columns.b4m and new/seesaw/gradings-of-y.b4m cite it)
- renamed to describe their statement: aCharacterOfAProfiniteGroupExtendsFromAClosedSubgroupToTheWholeGroup -> aCharacterOfAGroupFactoringThroughAHomomorphismExtendsToACharacterTrivialOnTheSubgroup; theDegreeOfTheFixedFieldOfAnOpenSubgroupIsTheIndexOfTheSubgroup -> ...OfAClosedSubgroup...; aSphericalHeckeEigenformHasTheHeckePolynomialAtEachSplitPlaceOffTheSet -> aFormHasTheHeckePolynomialAtASplitPlaceExactlyWhenItsLocalFormRepresentationDoes; theCharacterOfTheTwistedWeilDataHasNormOneOnTheSplittingUnits -> theNormOfTheTwistedWeilDataCharacterIsTheProductOfItsWeightEmbeddingsOfTheIdele (all consumers and LEAVES.md lines updated)
- duplicate Mathlib holes: one kept, consumers repointed, GAPS.md Part 2 rows merged: aComplexNumberTimesItsConjugateIsTheSquareOfItsNorm (l4 -> l2), anOpenSubgroupOfATopologicalGroupIsClosed (d3 -> d2), aSumOverAProductOfFiniteTypesIsTheIteratedSum and aSumOverTheImageOfABijectionIsTheSumOverTheSource and aRingHomomorphismCommutesWithTheDeterminant (d1 -> l5/l2), theIntegralOfAFiniteSumIsTheSumOfTheIntegrals (d2 -> l4), theIntegralOverAGroupIsInvariantUnderLeftTranslation (d5 -> d2)
- same Lean lemma under two names, one kept: Continuous.of_isOpen_ker (d7 -> d3), IsPlaceOver.conjPlace_star, QZ.bijective_ofZMod_comp, cycCharMod_prime_pow_eq, cycChar_eq_one_of_mem_inertiaAbove, mem_selmerModule_iff (d7 pairs), Matrix.det_one_add_mul_comm (d7 -> d1; GAPS row deleted), mem_sphericalAt_iff and norm_p_lt_one (d7 -> d3), finite_natCast_mem (d3 and d7 -> lib/adelic/coprime-valuation.b4m::onlyFinitelyManyPlacesContainANonzeroNaturalNumber)
- mathlib-d7.b4m :: theConjugateOfAFrobeniusElementIsAFrobeniusElementAtTheTranslatedPlace :: unified(places.b4m states IsFrob.conj; new/selmer/tate-twist-steps.b4m cites it and the d7 hole is deleted)

Not repaired: the places -> hecke-l -> hecke-character cycle stays encoded as need-holes in mathlib-d3.b4m (PAINPOINTS 76); `isCMField` against `IsTotallyComplex` in lib/general/analysis.b4m (no vocabulary for total complexity); the roughly 20 holes in mathlib-d3/d7 that cite a `grh-2b4m still needs` file which now states the lemma (for example norm_adeleExtension_eq_iff, heckeFun_comp, card_ResField, det_mem) are not repointed; opaque nullary predicates keep their comment-only verdicts.
