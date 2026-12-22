
## Leaf verdicts (Lean proof read; no cross-file theorem used)

### fill3
# fill3 leaf verdicts (file :: hole :: verdict)

new/filling/setup.b4m :: theClassesOfAFillingAreNonemptyInternals :: leaf (Setup.lean:99 `Classes := DoubleCosets ... deriving Nonempty`)
new/filling/setup.b4m :: theBesselCoordinatesOfAFillingAreNonemptyInternals :: leaf (structure data of Setup.lean 24-60 and BesselCoord def; no cross-file theorem)
new/filling/setup.b4m :: theBesselDegreeOfAFillingIsPositiveInternals :: leaf (Setup.lean:273 `prod_pos fun _ _ ↦ (besselSys ..).deg_pos`, a structure field)
new/filling/setup.b4m :: theUnipotentCovolumeOfAFillingIsPositiveInternals :: leaf (Setup.lean:384 `div_pos (by bound) S.frameScaleProd_pos`, same file)
new/filling/setup.b4m :: theChosenPlacesOfAFillingHaveTheLevelPrimeAsNormInternals :: leaf (structure field `chosenPlaces_q`, Setup.lean:34)
new/filling/setup.b4m :: theClassUnipotentsMeetACompactSetInFinitelyManyPointsInternals :: leaf (Setup.lean:332-341, Lib/Mathlib only)
new/filling/setup.b4m :: theSubgroupsOfClassUnipotentsHaveCutoffsInternals :: expanded (Setup.lean:343-350 uses finite_classUnip_inter_compact)
new/filling/lattice-chart.b4m :: theBesselKernelHasTheProductNormInternals :: leaf (LatticeChart.lean:20-24 `enorm_besselKernel`, unfolds besselKernel/besselFn)
new/filling/lattice-chart.b4m :: theAmplitudeIsBoundedByTheAbsoluteAmplitudeInternals :: leaf (LatticeChart.lean:26-27 `enorm_amplitude_le`, unfolds amplitude/amplitudeAbs)
new/filling/lattice-chart.b4m :: theLatticeStabilizerIsTheCongruenceGroupInternals :: expanded (uses `S.isUnimodular_latMiddle`, LevelBridge; LatticeChart.lean:57-64)
new/filling/filling-data.b4m :: theColumnIndexSetHasKElementsInternals :: blocked(`Data.card_X` of Columns/ColumnDefs.lean:63 has no theorem in new/columns/column-defs.b4m; FillingData.lean:42 `grind [card_X, n]`)
new/filling/degree-bounds.b4m :: theBesselCoordinatesAreBoundedByAPowerOfBInternals :: expanded (card_X₀, hasLogBound counts); also uses `Data.filling_fits` (Seesaw/BesselGeneric) -- request
new/filling/degree-bounds.b4m :: theLogOfTheBesselDegreeIsInItsWindowInternals :: expanded (counts, card_rowIndex); also uses `nominalWeight_le_w_sub`, `log_w_le` (Data/Weights), `varsigma_strictAnti`, `paramW_lt_iff` (Exchange/AlgebraicPartDefs), `filling_fits` -- request (statements not in the mirrors)
new/filling/column-coords.b4m :: theColumnsAreCoordinatizedByTheClassesAndTheBesselCoordinatesInternals :: leaf (ColumnCoords.lean:41-53; structure `Fits`, `freeLevelEquiv` of Lib, aut_columnLevel field)
new/filling/amplitude-sums.b4m :: theBesselSubgroupIsStableInternals :: leaf (AmplitudeSums.lean:16-17, unfolds IsStable of Setup.lean:400)
new/filling/amplitude-sums.b4m :: aCoordinateOfASumOfIntegralsIsTheIntegralOfTheSumInternals :: leaf (AmplitudeSums.lean:28-33 `tsum_integral_apply`, Mathlib only)
new/filling/amplitude-sums.b4m :: theAmplitudeSumMovesByTheUnipotentCharactersInternals :: expanded (exists_rat_approx_unipotentChar_eq, tsum_classCutoff_eq_one)
new/filling/near-terms.b4m :: theBesselTermsInThePrincipalLevelAreClassUnipotentsInternals :: expanded (LevelBridge three; Lib: exists_besselU_mul_toBesselH, eq_and_eq_one_of_doubleCoset_rep, mem_unitaryLevel_of_besselU_mul)
new/filling/box-partition.b4m :: theClassCutoffsSumToOneInternals, theCutoffSumsOverABoxAreBoundedInternals, theCutPointsAreCarriedIntoTheBoxByAClassUnipotentInternals :: expanded
new/filling/unipotent-covolume.b4m :: theClassCutoffIntegratesToTheUnipotentCovolumeInternals :: expanded
new/realplace/bessel-orthonormal.b4m :: theCoordinatesOfABesselSystemAreOrthonormalInternals :: leaf (BesselOrthonormal.lean:10-30; Lib RealMeasures, structure fields of BesselSystem)
new/realplace/frame-norm.b4m :: all 3 :: leaf (FrameNorm.lean:25-47)
new/filling/level-bridge.b4m :: all 5 :: leaf (LevelBridge.lean; Lib and same-file only)
new/filling/stable-cells.b4m :: theFrameDiscriminantIsInvariantUnderUnipotentTranslationInternals :: leaf (StableCells.lean:57-60, uses same-file leadingMinor_frameGram_besselU_mul)
new/filling/fixed-lines.b4m, top-floor.b4m, finite-system.b4m, block-bound.b4m, bessel-system.b4m :: frontier (stated one layer; their own Lean proofs use further Filling modules: ThinClasses, GlobalToLocal, LinkPairing, GlobalSieve, StandardLevel, EichlerFlag, CrudeBoundDefs not yet mirrored), bessel-system openCellConst_pos leaf
new/filling/crude-energy.b4m :: theEnergyOfAStableSetIsBoundedByItsLinkEnergyInternals :: expanded
new/filling/schur-test.b4m :: energy_add_le leaf (SchurTest.lean:34-39); energy_sub_cut_le expanded
Not reached: New/Patching OnePrime/OnePrimeTie, TwistedHecke, Weil, GaloisRep, Forms, SiegelWeil, Core, DiscreteSeries (no hole of fill3's files uses them).

### lib3
lib/analytic/dirichlet-theta.b4m :: norm_gaussianMonomial_le, summable_and_norm_gaussianTheta_le, mellin_differentiableOn_and_bounded, mellin_gaussianTheta, gaussianMellin_differentiableOn_and_bdd, exists_pos_le_norm_gaussianMellin, norm_gaussianTheta_char_le, mellin_gaussianTheta_char :: leaf (read all of Lib/Analytic/DirichletTheta/MellinTheta.lean lines 1-178: bodies cite only same-file lemmas and Mathlib; the only cross-file lemma, norm_gaussSum_of_isPrimitive, is already an antecedent of the two functional-equation holes)
lib/adelic/cusp-forms.b4m :: inner_formRep :: expanded (identDistrib_orbitMeasure_mul_right, IsForm.comp_mul_right)
lib/adelic/cusp-forms.b4m :: measureReal_pos_of_isLevel :: leaf (RealConvolution.lean:53, one line from IsLevel fields + Mathlib measure lemmas)
lib/adelic/cusp-forms.b4m :: covolumeSq_le :: expanded (hadamard_det_inequality)
lib/adelic/cusp-forms.b4m :: covolumeSq_elim_le :: expanded (fischer_det_inequality)
lib/adelic/cusp-forms.b4m :: norm_map_det_gram_le :: expanded (norm_det_sq_le_of_posSemidef)
lib/adelic/cusp-forms.b4m :: norm_inner_le_one :: expanded, partly (smul_classSum_mem, gramForm_map_weightRep, classIntegral_eq_of_le, levelOf_le_Kf); still to state: exists_mul_mem_integralAbove/weylGauge_* are same-mirror (CuspForms/ClassReps)
lib/adelic/cusp-forms.b4m :: finrank_levelSpace_smoothFormRep :: leaf (DeltaForms.lean:134-136, one simp with freeLevelEquiv, same file)
lib/adelic/mass.b4m :: mass_pos (filling) :: leaf (MassBasic.lean:188 = classSum_one_pos, same mirror)
lib/adelic/mass.b4m :: classSum_stdRatPoints_eq_mass etc. :: expanded (classSum_card_orbit, reindex_equiv, relIndex_levelOf)
lib/adelic/adele-topology.b4m :: card_ResField :: leaf (AdeleTopology.lean:37 card_congr; same-file defs only)
lib/general/groups.b4m :: asAlgebraHom_eq_sum :: leaf (CentralProjections.lean:15, Finsupp.sum_fintype)
lib/general/groups.b4m :: IsCentralProj.one_sub :: leaf (CentralProjections.lean:46, Mathlib IsIdempotentElem.one_sub)
lib/general/groups.b4m :: IsCentralProj.self_adjoint :: leaf w.r.t. other mirrors (CentralConvolution.lean:14-17 uses asAlgebraHom_eq_sum, IsCentralProj.map/isChar: same mirror)
lib/general/groups.b4m :: tupleIdem multiply to e0 :: leaf (FillingTheorem.lean:32-40: a step of a New proof, simp over defs e₀, tupleIdem, asAlgebraHom_eq_sum, reindex_equiv; only same-mirror lemmas)
lib/weil/unramified.b4m :: reduceFamily_liftResidue :: leaf (SphericalHecke.lean:196, `by grind`)
lib/local-gl/green.b4m :: isCentralProj_sum_tupleIdem :: blocked(cycle): proof chain tupleIdem_orthogonal -> labelIdem_orthogonal -> Shintani isIrrChar_labelChar/rankInner_labelChar/evalGL_conj, but Shintani/LabelCharacters imports Green/LabelDegree, so mirrors lib/local-gl/{green,shintani}.b4m would import each other; also Groups piTensorElem lemmas
lib/local-gl/green.b4m :: labelChar_degree_bounds :: open, not expanded (Green-internal chain uses Combinatorics/Average finMean_{equiv,prod,sum,eq,const_mul,comp_surjective,conj}, Groups irreducible_criteria_of_isClassFunction/IsChar.*, LinearAlgebra charpoly_dvd_charpoly_aeval_comp, charpoly_fromBlocks_zero₂₁')
lib/siegel-weil/mass-ratio.b4m :: abs_log_mass_ratio_sub_le :: expanded, partly (remaining: Weil/Construction isOpen_stdLattice, isCompact_stdLattice, dot_mem, traceOneAdele_mem, smul_mem_stdLattice; LinearAlgebra mulVec_mem_intVectors_iff, single_mem_intVectors; General/Measure setIntegral_add_mem, IsCompact.integrableOn; HeckeL abs_log_norm_eulerProd_le, hasSum_eulerProd)

### rows3
# rows3 verdicts (original holes of the files rows3 owns)

Lean lines read: `New/Heights/Heights.lean` 33-77; `New/Heights/OneDeterminant.lean` 1-149; `New/Exchange/TriangleNorms.lean` 1-66; `New/Exchange/CostOfSquares.lean` 1-63; `New/Exchange/LValueRatio.lean` 1-48; `New/Exchange/TriangleLevelExponent.lean` 145-175; `New/Selmer/{FitTwistsExist,TwistForRows,RowsExist,DenominatorBound,ValueFamilies,HeckeStableSubspaces}.lean`; `New/Trace/GoodFormTransfer.lean` 1-118; `New/Columns/ColumnDefs.lean` 30-100; `New/Rows/MemberKernels.lean` 105-115.

## leaf
- new/heights/heights.b4m :: theHeightIsMonotone :: leaf (`HeightLe.mono`: `h.imp ... gcongr; aesop`, Heights.lean:48-49)
- new/heights/heights.b4m :: theHeightOfAProductIsAtMostTheSumOfTheHeights :: leaf (`HeightLe.mul`, Heights.lean:57-62; Mathlib only)
- new/heights/heights.b4m :: theHeightOfAPowerIsAtMostThePowerOfTheHeight :: leaf (`HeightLe.pow` via `HeightLe.prod`, `of_le`, `mul`, all in Heights.lean:51-71)
- new/heights/one-determinant.b4m :: aFamilyOfRowsExtendsToABasisByMembersOfASpanningSet :: leaf (Mathlib only, OneDeterminant.lean:108-115)
- new/heights/one-determinant.b4m :: theDimensionOfASubspaceIsBoundedByTheDyadSum :: leaf (`dyadSum`, `inner_dyadSum` of the same file, OneDeterminant.lean:63-85). The nullary predicate loses the Hilbert-space hypotheses; not restorable without inner product space vocabulary.
- new/heights/one-determinant.b4m :: theInnerProductOfTranslateSumsIsTheCardinalityTimesTheSum :: leaf (Mathlib only, OneDeterminant.lean:21-22). Same abstraction caveat.
- new/heights/one-determinant.b4m :: fewTranslatesOfASpreadFamilyNearlySpanTheTarget :: leaf (`exists_few_translates`, OneDeterminant.lean:96-107; Mathlib only)
- new/exchange/triangle-norms.b4m :: theWeightedChainOfATriangleHasInnerProductsTheHeckeValues :: leaf (`inner_weightedChain_eq` uses `IsTriangle` fields and its own `weightedChain_descent`/`eq_zero_of_weightedChain`, TriangleNorms.lean:35-66)
- new/exchange/algebraic-part-defs.b4m :: everyBlockOfTheChainFitsInTheFinalRank :: leaf (`Data.card_Y_le`: `simp [n]; grw [hj]; grind`; only definitions of Curve/LiveSum)
- new/rows/member-kernels.b4m :: theRowWeightsAreAHarishChandraParameter :: leaf (`exists_isHCParam_of_hasGap` calls the same file's `exists_isHCParam_of_le`; the abstraction drops the `HasGap` hypothesis `hc` and `s`, `l`; faithful statement needs HCParam vocabulary)
- new/exchange/l-value-ratio.b4m :: theTrivialTwistHasNoPlacesAndTheTrivialCharacter :: leaf (`tauto`)

## blocked
- new/heights/heights.b4m :: theProductFormulaMakesTheHeightOfOneNonnegative :: blocked(Lib vocabulary: `PadicAlgCl`; the proof uses `PadicAlgCl.norm_extends` (Lib/General/NumberTheory/Valuation), `mk_complex_eq_mk_padicAlgCl` (Lib/PadicHodge/PeriodRings/Ainf), `exists_ringEquiv_extend` (Lib/General/LinearAlgebra/CommonEigenvectors), `isAlgebraic_of_padic`)

## expanded (this wave, or already expanded and checked)
- new/selmer/fit-twists-exist.b4m :: aFitFamilyOfTwistsExists :: expanded (rows-exist, twist-for-rows, denominator-bound, isApt_rank_one, coprime_q_of_isAuxiliary, range_goodLift_le, exists_length_shaOdd_le). Still unstated: `trivialLift_mem_range_tupleProj_rank_one`, `lifts_auxLift`, `auxPair_lifts_trivialLift`, `goodForms_inf_eigenPart_eq_bot`, `classNumber_le`, `ellVal`/`crudeUnit` bookkeeping.
- new/selmer/twist-for-rows.b4m :: someTwistMakesEverySelmerGroupShort :: expanded (balanced rows, anticyclotomic twist, value families x3, chosen place, crude unit). Lib uses unstated: `artinMap_surjective`, `exists_localArtin_eq`, `normLength_mono`, `length_mono`.
- new/selmer/rows-exist.b4m :: everyEigensystemHasARowServingAllTwistsOfTheData :: expanded (labelled columns x3, apt auxPair, HC parameter, row type). Unstated: `isEigenform_of_hasHeckePolyAt` (GaloisRep/LabelUniqueness), `decrPosition_paramW`, `hasGap_signsY_paramW`.
- new/selmer/denominator-bound.b4m :: shortSelmerGroupsBoundTheDenominators :: expanded (ribet columns, base level, prime triangles, determinant bound, Hecke string x3, isotypic x2). Unstated: `exists_diagOp_mem_ellIntegralForms` (Patching/OnePrimeTie), `card_classAut_dvd_chosenGroupOrder`, `heckePolyOnForms_eq_smul`.
- new/columns/chain-valuation.b4m :: theRamifiedColumnsAreSpannedByTheShortOnes :: expanded (scales, piPlaces count, column block count, trivial stabilisers). Unstated: `cycloConductor_mem_different`, `Data.Translations`, `translateSum`.
- new/columns/chain-valuation.b4m :: theRamifyingOperatorPullsASubspaceBackToAlmostItsDimension :: expanded (previously; split level). Unstated: `IndexDvd.comap` (Core/ModuleIndex), `centralRep`.
- new/columns/column-defs.b4m :: thePlacesDividingThePiAreASplitLevelForTheLevelPrime :: expanded (N_modEq_one). Unstated: `star_mem_iff`, `q_eq_of_modEq_one`, `v_N_eq_exp_neg_one`.
- new/columns/column-defs.b4m :: theNumberOfIdempotentPlacesIsTheNumberOfInfinitePlaces :: expanded (split level, bijection, N_modEq_one).
- new/columns/local-statement.b4m :: both holes :: expanded (chain sum, block counts, level, class counts, diagram weights, jet size, norm of pi, prime sum, jets of combs, sqrt Weyl norm; marked sets, loss, collision sums, gauge at N, gauge homogeneity). Unstated: `isLiftWeight_kappa`, `weylNormSq_restrictToY_le`, `hasLogUpper_of_le*`, `exists_indexDvd_fourierOp_pow`.
- new/columns/size-estimates.b4m :: theAllowedLossesAreBoundedByTheBudget :: expanded (previously; scales).
- new/trace/bad-share.b4m :: theTupleIdempotentsLeaveOutLittle :: expanded (previously; Green degree bounds).
- new/trace/good-form-transfer.b4m :: both holes :: expanded (trace_heckeOnGood_eq, whose own hole cites iSup_eigenPart and exists_hecke_proj_eigenPart). Lib unstated: `exists_labelIdem_eq_off_irreducible`, `Space.exists_trace_eq`, `charpoly_eq_mul_of_trace_pow_add`.
- new/exchange/chain-norms.b4m :: theStandardLevelIndexOfTheLastResidueLevelIsAScalarMultiple :: expanded (three GradingsOfY counts). Lib unstated: `index_pi_univ`, `index_rangeParabolic`, `relIndex_levelOf`, `card_ResField`.
- new/exchange/character-lift-norm.b4m :: theAuxiliaryLiftsAreInjectiveWithSummableInnerProducts :: expanded (card_V, inner_eq_petersson, fitsParams_auxPair, row count). Unstated: `rallis_inner_product_euler` and the Lib SharpData/Arrow lemmas, `AuxPair.FitsParams.isEdge`, `isHCParam_paramV` (New/Forms), `ker_reductionK₀_eq`.
- new/exchange/crude-rows.b4m :: theRowsAreSpannedByCrudeRows :: expanded (short forms span, stabilisers, block fit, HC parameter of Y, grid divisibility/period/end indices/end level). Unstated: `principalLevel_le_chosenLevel`, `cycloConductor_mem_different`, many Lib CuspForms lemmas.
- new/exchange/triangle-arrows.b4m :: theLiftsFormATriangle :: expanded (trivial twist, cost lemmas, one square, square-law Fourier x2, grid parameters x3). Lib unstated: Petersson/Rallis/Arrow lemmas; unstated New: `exists_isTameFor` consumers' `Magnitudes` facts.
- new/exchange/cost-of-squares.b4m :: both holes :: expanded (heights mono/mul; level exponent, trivial twist). `HeightLe.prod` for the empty product and `card_𝔪` (uses GradingsOfY `card_levelModulus_resRing`, stated in chain-norms) remain unstated as antecedents.
- new/exchange/triangle-level-exponent.b4m :: aFamilyDifferingByPowersOfTheLevelNormHasTheSameHeightBound :: expanded (heights mono; the `IsFitFamily.coprime` field is a structure field, not a theorem).
- new/rows/monomial-coefficient-vector.b4m :: both holes :: expanded (Weyl gauge lemmas x4 in lib/adelic/cusp-forms; sqrt Weyl norm, class sum, central projection; standard classes). Unstated: `IsChar.isIntegral`, `norm_le_one_of_isIntegral`, `iota_goodProjTranslate_apply`'s `iota_principalRep`, `principalLevel_le_levelOf`, `card_GL_dvd_chosenGroupOrder`, `le_of_hasLogBound`.
- new/rows/comparison-forms.b4m :: everyLiftHasComparisonForms :: expanded (rows nonzero, rows = good forms, separation x2). Unstated: `modKernelBilin_apply` (Lib), GluedFormTheta scalars (defs).
- new/rows/lift-volume-height.b4m :: theLiftVolumesHaveASmallHeight :: expanded (added: denominator_le, range_goodLift_le, heightLe_of_eq_zpow_mul).
- new/rows/hecke-value-height.b4m, new/rows/row-volume.b4m :: expanded (previously); no edits other than range_goodLift_le added to row-volume.
- new/endgame/long-forms.b4m :: all five holes :: expanded (previously; checked against the Lean uses lists: every New/ theorem and each of the Lib LevelForms facts the proofs use has an antecedent). `Data.exists_family_covolumeSq_le`'s `covolumeSq_le` is the cusp-forms covolume bound already cited.

## new holes opened by this wave (all bare, not yet read to the bottom)
Each is the next wave's frontier; see out/rows3.report.md for the list.

### seesaw3
# seesaw3 verdicts (hole whose antecedents were empty at the start of wave 3)

Lean lines read are under `grh-compact/src/New/...`. "same-file" = the proof cites only lemmas of its own Lean module (a mirror-file theorem or instance), which stay inside the hole.

new/data/different.b4m :: aPrimeDividingTheTowerLevelDividesTheNormOfTheGeneratorInternals :: leaf (Data/Different.lean 47-51: towerDeg, hp.dvd_mul, PrimeSevenModEight, Parameters fields)
new/data/different.b4m :: twoToTheSPlusOneDividesTheTowerLevelInternals :: leaf (Different.lean 153-154: grind [Parameters, towerDeg, mul_dvd_mul])
new/data/different.b4m :: theParameterPrimeExceedsSixtyFourInternals :: leaf (Different.lean 52: grind [dvd_trans] on the Parameters fields)
new/data/different.b4m :: theTowerLevelTimesThePrimeDividesTheOmegaLevelInternals :: leaf (Different.lean 71-73: grw with Nat.log_le_self, mul_pow)
new/data/different.b4m :: thePlaceClassOfAPlaceNamedByACoprimeIntegerIsThatIntegerInternals :: leaf (Different.lean 163-166: simp on placeClass/placeOfInt, Mathlib ZMod lemmas)
new/data/different.b4m :: theTopPlacesNumberTheTowerDegreeInternals :: leaf (Different.lean 134-136: card_infinitePlace_E, Subgroup.index_ker; same-file)
new/data/different.b4m :: theInfinitePlacesNumberTheTowerDegreeTimesTheTotientInternals :: leaf (Different.lean 127-129: natDegree_cyclotomic, expand_towerDeg_cyclotomic; same-file. placeMulEquiv, a same-file def, uses irreducible_cyclotomic, which uses QuadField.nonempty_algHom_of_isPrimitiveRoot / totient_mul_totient_le_finrank of Lib/General/NumberTheory/QuadField: a def-level dependence, not stated)
new/data/different.b4m :: theDifferentGeneratorAtAPlaceIsTheRelativeDifferentGeneratorTimesTheRootOfTheParameterPrimeInternals :: leaf (Different.lean 364-367: simp on ϖ, norm_embedding_eq; same-file exists_unit_mul_relDifferentGen_real)
new/data/different.b4m :: theProductOfTheDifferentGeneratorOverThePlacesIsThePowerOfTheRootDiscriminantInternals :: expanded (Different.lean 358-363 uses rootDiscr_pos, abs_discr_eq_rootDiscr_pow of Lib/General/Analysis/ZpowSum; both cited from lib/general/analysis.b4m; oper rootDiscriminant is now defined from cyclotomicField)
new/data/different.b4m :: theCyclotomicFieldOverTheQuadraticFieldIsCMInternals (new) :: leaf (the instance IsTotallyComplex (P.E s) is Mathlib isTotallyComplex_of_algebra)
new/data/different.b4m :: theConductorTimesThePrimeLiesInTheDifferentOfTheCyclotomicFieldInternals (new) :: expanded (Different.lean 295-297 via different_eq_span_relDifferentGen_mul <- relDifferent_spec <- differentIdeal_eq_span_of_dvd; cited from lib/general/analysis.b4m)
new/data/different.b4m :: parametersAreAdmissible, parametersExist :: leaf (the fields and constructor of `structure Parameters`, Different.lean 22-27; no proof)
new/data/admissible-data.b4m :: theScalesOfDataAreSeparated :: leaf (field `Data.scale`, AdmissibleData.lean 31-33)
new/data/admissible-data.b4m :: aDataExistsWithAnyFieldsThatSatisfyItsConditionsInternals :: leaf (constructor Data.mk, AdmissibleData.lean 23-50)
new/data/admissible-data.b4m :: aDataWithAnotherSecondScaleExists :: leaf (Data update, no proof)
new/data/admissible-data.b4m :: theChowlaSelbergConstantIsBoundedByTheSizeConstantInternals :: leaf (inline `grind [c, sum_nonneg]`, Endgame/ShortAndEnough.lean 76 and def Parameters.c, AdmissibleData.lean 15-18; the chosen C is a natural number)
new/data/magnitudes.b4m :: everyThickPlaceHasClassMinusOneInternals :: leaf (Magnitudes.lean 33-34: the field `thick_eq_neg_one_mod`)
new/data/magnitudes.b4m :: theCountsOfDataAreWithinTheirLogBoundsInternals :: expanded (Magnitudes.lean 21-22 c_ge uses lt_d; 155-157 hasLogBound_f uses card_infinitePlace_E; scales are the HasLogBound base)
new/data/magnitudes.b4m :: theRankIsOneLessThanTheChainLengthAndTheLiftCountInternals (new) :: expanded (Magnitudes.lean 138-139 via nat_le_of_hasLogBound: the scales)
new/data/magnitudes.b4m :: theLiftCountIsEvenInternals (new) :: leaf (Magnitudes.lean 30: grind [D.m_pow])
new/data/weil-data-of-e.b4m :: aPrimeOneModTheTowerLevelTimesThePrimeSplitsInTheQuadraticFieldInternals :: leaf (WeilDataOfE.lean 137: simp [natCast_eq_natCast'], Mathlib)
new/data/weil-data-of-e.b4m :: theInfinitePlacesAreInBijectionWithThePlacesDividingThePiInternals :: expanded, partial (WeilDataOfE.lean 178-182 uses FinPlace.exists_natCast_mem [quad-field], star_mem_iff <- natCast_notMem_sq <- dvd_differentIdeal_of_mem_sq [analysis] and cycloConductor_mem_different [different]; still not stated: FinPlace.natCast_mem_iff_dvd and mem_star_place / star_natCast of Lib; see requests)
new/data/chosen-place-levels.b4m :: everySubgroupOfTheChosenLevelLeavesTrivialStabilisersInternals :: expanded (ChosenPlaceLevels.lean 78-82: classAut_eq_bot [new lib/shimura/integral-model.b4m], finrank_eq_two_mul_card_infinitePlace [analysis], nat_lt_of_hasLogBound [scales])
new/data/data-exist.b4m :: thereAreTwoPairsOfPrimesWhoseCrossProductIsPrincipalInternals :: leaf (DataExist.lean 41-45: Fintype.exists_ne_map_eq_of_card_lt, ClassGroup, Mathlib)
new/data/data-exist.b4m :: thereIsAThreeTermFreeSetOfPlacesInACosetOfACyclicGroupInternals :: leaf (DataExist.lean 20-34: Mathlib `Behrend.exists_large_sphere`, pow_injOn_Iio_orderOf)
new/endgame/prime-error.b4m :: primeErrorAtExpIsThePrimeErrorAtTheExponential :: leaf (definition of `primeError d M ·.exp`; no proof)
new/endgame/prime-error.b4m :: thePrimeErrorIsTheWeightedSumOfTheTwistedVonMangoldtFunctionLessTheMainTermsInternals :: leaf (PrimeError.lean 60-64: simp [primeError, lambdaSum, sum_div], sum_congr_of_eq_on_inter)
new/endgame/prime-error.b4m :: theMeanLogDerivativeAtOneIsTheChowlaSelbergConstantInternals :: leaf (PrimeError.lean 52-56: unfolds logDerivMean, chowlaSelbergConst, entireL, riemannZeta₁; definitions only)
new/endgame/prime-error.b4m :: theTwistedVonMangoldtWeightIsNonnegativeAndAtMostTwiceItsArgumentInternals :: leaf (PrimeError.lean 41-43: vonMangoldt_nonneg, vonMangoldt_le_log, Real.log_le_self, Mathlib)
new/endgame/short-and-enough.b4m :: theBoundedExponentsOfPrimesAreTheValuationsOfARationalNumberInternals :: leaf (ShortAndEnough.lean 21-28: explicit q = ∏ l^g_l; Mathlib padic norm)
new/seesaw/index-types.b4m :: theBigOmegaIsTheExponentialOfTheChowlaSelbergConstantTimesTwoPiOverTheRootDiscriminantInternals :: leaf (Parameters.bigOmega is that definition, Different.lean 100-103)
new/seesaw/index-types.b4m :: theRowIndexHasTheRankParameterManyElementsInternals :: expanded (IndexTypes.lean 311: simp; grind [ϱ, n] uses Magnitudes r_add and m_even)
new/seesaw/seesaw-theorem.b4m :: theSeesawIdentityHoldsInternals :: expanded (now from the faithful theSeesawIdentityHoldsForEveryTwist)
new/seesaw/seesaw-theorem.b4m :: theSeesawIdentityHoldsForEveryTwistInternals (new) :: expanded (SeesawTheorem.lean 134-148: exists_isAdmissibleComb_reducedVacuum, exists_isGoodDatum_of_invariant [GoodDatumExists], normUnit_smul [AdmissibleComb], unfoldStage_even, evaluatedDatum_out [UnfoldingStages], ArrowPair.finEval_inclXFin [EdgePair], exists_isAdmissibleComb_unfolding [same file], exists_last_stage_map [Filling/DegreeBounds], m_eq_two_mul_varrho_add_two [Trace/GoodIdempotent]; TensorChain.map_pure / pure_congr / liftInPairs (Lib/Weil/GaussSum/LocalHomUnit) are definitional and not stated)
new/seesaw/admissible-comb.b4m :: aCombinationOfAFamilyAndOfCombinationsOfItsMembersIsACombinationInternals (new) :: leaf (AdmissibleComb.lean 33-39: same-file only)
new/seesaw/admissible-comb.b4m :: aScaledFamilyCombinationHasTheNormalisedUnitMultipleOfAnAdmissibleCombinationInternals (new) :: leaf (AdmissibleComb.lean 78-83: smul_of_eq_zero_or_isOfFinOrder, same-file)
new/seesaw/good-datum-exists.b4m :: theLiftCountIsTwiceTheNumberOfPlanesPlusTwoInternals (new, belongs to trace/good-idempotent.b4m) :: expanded (Trace/GoodIdempotent.lean 27: grind [ϱ] with m_even)
new/seesaw/good-datum-exists.b4m :: theEvaluatedDataAreAdmissibleCombinationsOfTheReducedVacuaInternals (new) :: blocked (GoodDatumExists.lean 23-55 uses isAdmissibleEval_pairEvalY <- isAdmissibleEval_finEval, inv_xFin_mulVec_mem_of_spansLattice, isAdmissibleComb_weil_vacElem of New/Seesaw/AdmissibleEvaluation, PairTensorData, Lib/Weil; none stated yet)
new/seesaw/good-datum-exists.b4m :: anInvariantAdmissibleCombinationOfTheReducedVacuaYieldsAGoodDatumInternals (new) :: expanded, partial (GoodDatumExists.lean 117-132 uses IsAdmissibleComb.bind [stated], m_eq [stated], D.le_of_hasLogBound [scales, not listed], and same-file isAdmissibleComb_reducedVacuum <- AdmissibleEvaluation/PairTensorData, not stated)
new/seesaw/unfolding-stages.b4m :: theStageOfTheUnfoldingAtAnEvenIndexIsAMatrixCoefficientOfThePairedLiftsInternals (new) :: blocked (UnfoldingStages.lean 38-60 uses zeroTermFin_spec [Lib/Weil], poincare_bessel_normal_form [Filling], EdgePair, GradingsOfY lemmas)
new/seesaw/unfolding-stages.b4m :: theEvaluatedDatumAtTheRepresentativesIsTheEvaluatedDatumInternals (new) :: blocked (UnfoldingStages.lean 62-67 uses thetaKernelY_omega_upsilonY, mem_levelOf)
new/seesaw/edge-pair.b4m :: theFiniteEvaluationOfAPairCommutesWithTheFinitePointsOfTheUnitaryGroupsInternals (new) :: blocked (EdgePair.lean 211-219 uses leftInverse_arrowTensor, arrowTensor_map_liftWeilFin, arrowTensor_finEval, zeroTerm_splitting_tripleWeil, Lib/Weil)
new/seesaw/seesaw-theorem.b4m :: theUnfoldingOfAStageIsAnAdmissibleCombinationInternals (new) :: blocked (SeesawTheorem.lean 79-132 uses exists_stage_cut [same file], integral_mul_formLift_swap, integral_besselGroup_unfold [Lib/Weil], exists_integral_eq_sum_over_cut, coverMultiplicity_smul [IntegralAsCosetSum], isArrow_datumY [GradingsOfY], isGeneric_unfoldStage, unfoldStage_update [UnfoldingStages], card_Y_le, absNorm_piGBar, chosenLevel_inf_trivialOn_le [PairTensorData], integral_poincare [PoincareSeries], and via exists_stage_cut: exists_cut_coverMultiplicity_dvd, hasNearLines_*, exists_isAdaptedAt, besselFin lemmas)
new/seesaw/seesaw-theorem.b4m :: theLastStageMapGivesTheSeesawIdentityInternals (new, belongs to filling/degree-bounds.b4m) :: blocked (Filling/DegreeBounds.lean 18-30 uses toAlgForm, integral_algFormCoeff_blockEmb, branching, restrictToY)
lib/shimura/integral-model.b4m :: aSubgroupBelowTheLevelOfManyPlacesHasTrivialStabilisersInternals (new) :: blocked (Lib/Shimura/IntegralModel/NeatLevel.lean 316-330 uses eq_one_of_congr_large_norm, isSignedFrameFor_one, mem_prod_finPlace_iff of Lib/Adelic; not stated)

