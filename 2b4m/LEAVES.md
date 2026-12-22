# Leaf verdicts

Each hole an agent read the Lean proof for: leaf (no cross-file theorem used), expanded, or blocked, with the Lean lines read.

## fill3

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

## fill4

# fill4 verdicts (file :: hole :: verdict)

## Original bare holes of the files fill4 owns (not in LEAVES.md)
new/filling/block-bound.b4m :: theBlockOfAStableLevelSetIsBoundedByTheClassSizesInternals :: expanded (BlockBound.lean 304-394: 14 antecedents, listed in the file)
new/filling/fixed-lines.b4m :: theNonunitsAtTheChosenPlacesHaveSmallVolumeInternals :: expanded (FixedLines.lean 19-38; New use is Setup.chosenPlaces_q; the rest is Lib: FinitePlaceDensity, AdelicModulus, LocalProduct, SphericalHecke, not stated)
new/filling/top-floor.b4m :: theIntegralGroupOfAStandardLevelHasMeasureAtLeastAPowerOfOneHalfInternals :: expanded (TopFloor.lean 210-213; StandardLevel.le_stackMeasure_boxSet)
new/filling/top-floor.b4m :: theBottomValueOfTheFloorFormIsBoundedByTheMainTermInternals :: expanded (TopFloor.lean 387-418 and lintegral_shells_le 270-300; five RealPlace antecedents; not stated: Lib exists_content/exists_ideal_cardQuot_eq/lintegral_le_idealZeta_mul, RealPlace LevelGauge two_le_and_pairs_le/md_le and WeightPlancherel hasFibreBound_floorQuadric, StandardLevel fields box_eq/gauge/integral_data)
new/filling/finite-system.b4m :: thePhaseSumsAreDominatedByTheLocalBesselKernelsInternals :: expanded (FiniteSystem.lean 156-235 read, siegel_sum_le_lintegral_quadric 47-150 skimmed; 11 antecedents; not stated: Lib OneVector uses, GlobalToLocal md_evalPlaces_rpow_half, eq_one_of_mem_floorGroup_inf)
new/filling/near-terms.b4m :: theTermPositionsAreIntegralInternals :: leaf (NearTerms.lean termsOver.isIntMatrix_termPosition, a one-line unfolding of termsOver)
new/filling/near-terms.b4m :: aVectorOnWhichTheMiddleFormVanishesIsZeroHoldsInternals :: leaf (eq_zero_of_ratMiddle_form_eq_zero, one simp over middleGram, Lib Φ lemmas)
new/filling/near-terms.b4m :: theTermsOfNonzeroDiscriminantHaveTheLastLevelInternals :: leaf (hasLevel_last uses same-file map_termDisc_eq_norm)
new/filling/near-terms.b4m :: theClassCoordinatesCarryTheLatticeFormToTheRationalFormInternals :: expanded (classCoord_conj_splitGram uses EichlerFlag.gram_besselLatticeBasis; Lib gram_inv_of_gram_eq, gram_mul_of_gram_eq, toBesselH not stated)
new/filling/near-terms.b4m :: theElementCongruentToOneAtTheChosenPlacesIsOneInternals :: expanded (eq_one_of_reduceAt_eq_one uses Lib/Shimura classAut_eq_bot and Setup.chosenPlaces_q)

## New mirror holes created by fill4 (Lean lines read)
new/filling/near-terms.b4m :: thePowersOfTheLevelPrimeUpToTheTailBoundAreBoundedByTheTailScale, theFourthPowerOfTheTailScaleIsAPowerOfTheBase :: expanded (NearTerms.lean, 3-line proofs by Setup size bounds)
new/filling/near-terms.b4m :: aTranslateOfANearTermByTheFrameFixingUnipotentsIsNearInternals :: leaf (IsNear.mul_of_mem_besselU0: same-file mul_mem_boxedPoints_iff, ratToInf_mem_besselU0)
new/filling/box-partition.b4m :: theLeadingMinorOfALevelTermIsPositiveInternals :: leaf (HasLevel.minorNorm_pos, `simp [minorNorm, h.2]`)
new/filling/box-partition.b4m :: theFrameVectorsOfTermsWithTheSameFrameImageDifferByAFrameCombinationInternals :: frontier (statement read, proof not read)
new/filling/stable-cells.b4m :: theTermsOfAGivenLevelFormAStableSetInternals :: expanded (isStable_hasLevel: frameDisc_frameGram_besselU_mul; Lib leadingMinor_frameGram_besselU_mul)
new/realplace/frame-norm.b4m :: theRealFrameGramIsInvariantUnderTheBesselSubgroupOnBothSidesInternals :: leaf (FrameNorm.lean realFrameGram_mul_invariant: same-file realFrameGram_eq_inner, frameVector_mul)
new/realplace/volume-kernel.b4m :: theFrameVolumeIsInvariantUnderTheFrameFixingUnipotentsInternals :: leaf (frameVolume_mul_left, 2 lines over Lib unipotentOf)
new/realplace/volume-kernel.b4m :: aSmallColumnOfAnIntegralMatrixVanishesInternals :: expanded (col_eq_zero_of_norm_lt_one; still to state: BoxPartition gram_classCoordX₀)
new/realplace/volume-kernel.b4m :: theFrameImagesOfTermsOfTheSameClassDifferByARowCombination, theVolumeRatioOfAFrameIsBoundedByAKernelOfSmallIntegral :: frontier (statements read, proofs not read)
new/realplace/open-cell-bound.b4m :: theBesselSystemHasAnOpenCellBoundInternals :: frontier (statement read, proof not read)
new/filling/amplitude-sums.b4m :: theAmplitudeSumVanishesWhereTheCharacterDoesNotAgree, theAmplitudeSumIsTheIntegralOfTheKernelAgainstAChangeOfWeight :: expanded (AmplitudeSums.lean full proofs read; Lib identDistrib_orbitMeasure, IsCutoff, orbit lemmas not stated)
new/filling/schur-test.b4m :: aBesselKernelThatDoesNotVanishHasItsArgumentsInTheCut, theSquaredAbsoluteAmplitudeIsBoundedByTheSchurIntegrals :: expanded (SchurTest.lean proofs read)
new/filling/schur-test.b4m :: aNearTermHasALargeClassSizeAndASmallCellMassInternals :: expanded, partly (proof read; not stated: IsNear.norm_map_leadingMinor_le, Lib mass_pos, rootDiscr_pos)
new/filling/schur-test.b4m :: theAveragedBoxCutoffIntegralIsBoundedByTheAverageInternals :: frontier (statement read, proof not read)
new/filling/link-pairing.b4m :: theIndicesOfATermOfAGivenLevelAreAtLeastOneInternals :: expanded (same-file exists_lifts_linkDiscSq_le; Lib exists_basis_matrix; BoxPartition minorNorm_pos)
new/filling/thin-classes.b4m :: three holes :: expanded (ThinClasses.lean 1-149 read; antecedents listed in the file; Lib uses not stated)
new/filling/eichler-flag.b4m :: theGramMatrixOfTheBesselLatticeBasisIsTheLatticeMiddleGramInternals :: leaf (EichlerFlag.lean:45-48, simp and algebra over same-file defs)
new/filling/standard-level.b4m :: theGroupOfIntegralIsometriesOfAStandardLevelHasMassAtLeastAPowerOfTheUnitVolumeInternals :: frontier (statement read, proof not read)
new/filling/global-to-local.b4m :: theTermPositionOfAFloorGroupElementIsInTheFloorGroupWithTheSameFrameProductsInternals :: leaf (GlobalToLocal.lean 157-169, same-file defs and Lib floorGroup)
new/filling/global-to-local.b4m :: theTailVectorOfAnEvaluationIsTheEvaluationOfTheTailVectorInternals :: leaf (GlobalToLocal.lean 214-217, one simp over defs)
new/filling/global-to-local.b4m :: theCorrelationOfALevelIsTheCosetAmplitudeOfTheFilling, theLevelOfAFillingIsTheCongruenceGroupAtTheChosenPlaces, theReductionOfTwoElementsAgreesExactlyWhenTheirQuotientIsInTheCongruenceGroup, theBesselSubgroupHasTheOrderOfItsLeviImageTimesTheUnipotentOrderInTheFiniteLevelGroup, theMeasureOfALevelIsTheImageOrderTimesTheMeasureOfTheCongruenceGroup :: frontier (statements read, proofs not read)
new/filling/top-floor.b4m :: four new level holes (exists_coset, massRatio_ne_zero_and_ne_top, lintegral_energy_le_topKernel, eventually_sum_packets_le_energy) :: frontier (statements read, proofs not read)
new/realplace/{local-theorem,flat-charts,weight-plancherel}.b4m :: five holes :: frontier (statements read, proofs not read)

Not reached: New/Patching, TwistedHecke, Core, Weil, GaloisRep, Forms, SiegelWeil, DiscreteSeries: no hole in fill4's files uses them.

## lib3

lib/analytic/dirichlet-theta.b4m :: norm_gaussianMonomial_le, summable_and_norm_gaussianTheta_le, mellin_differentiableOn_and_bounded, mellin_gaussianTheta, gaussianMellin_differentiableOn_and_bdd, exists_pos_le_norm_gaussianMellin, norm_gaussianTheta_char_le, mellin_gaussianTheta_char :: leaf (read all of Lib/Analytic/DirichletTheta/MellinTheta.lean lines 1-178: bodies cite only same-file lemmas and Mathlib; the only cross-file lemma, norm_gaussSum_of_isPrimitive, is already an antecedent of the two functional-equation holes)
lib/adelic/cusp-forms.b4m :: thePrincipalRepresentationIsUnitaryInternals :: expanded (identDistrib_orbitMeasure_mul_right, IsForm.comp_mul_right)
lib/adelic/cusp-forms.b4m :: theStandardPrincipalLevelHasPositiveVolumeInternals :: leaf (RealConvolution.lean:53, one line from IsLevel fields + Mathlib measure lemmas)
lib/adelic/cusp-forms.b4m :: theCovolumeOfShortFormsIsAtMostTheExponentialOfTheirNumberTimesTheirNormInternals :: expanded (hadamard_det_inequality)
lib/adelic/cusp-forms.b4m :: theCovolumeOfAnAdjoinedFamilyIsAtMostTheExponentialOfTheSumInternals :: expanded (fischer_det_inequality)
lib/adelic/cusp-forms.b4m :: theGramDeterminantIsBoundedByTheCovolumeInternals :: expanded (norm_det_sq_le_of_posSemidef)
lib/adelic/cusp-forms.b4m :: theScaledPairingOfIntegralFormsIsIntegralInternals :: expanded, partly (smul_classSum_mem, gramForm_map_weightRep, classIntegral_eq_of_le, levelOf_le_Kf); still to state: exists_mul_mem_integralAbove/weylGauge_* are same-mirror (CuspForms/ClassReps)
lib/adelic/cusp-forms.b4m :: theLevelSpaceDimensionIsTheClassCountTimesTheWeightDimensionInternals :: leaf (DeltaForms.lean:134-136, one simp with freeLevelEquiv, same file)
lib/adelic/mass.b4m :: mass_pos (filling) :: leaf (MassBasic.lean:188 = classSum_one_pos, same mirror)
lib/adelic/mass.b4m :: classSum_stdRatPoints_eq_mass etc. :: expanded (classSum_card_orbit, reindex_equiv, relIndex_levelOf)
lib/adelic/adele-topology.b4m :: theResidueFieldOfAFinitePlaceHasThePlaceNormAsItsSizeInternals :: leaf (AdeleTopology.lean:37 card_congr; same-file defs only)
lib/general/groups.b4m :: theTupleIdempotentsMultiplyToTheRowProjectionInternals :: leaf (CentralProjections.lean:15, Finsupp.sum_fintype)
lib/general/groups.b4m :: theAlgebraHomomorphismIsTheSumOfTranslatesInternals :: leaf (CentralProjections.lean:15, Finsupp.sum_fintype)
lib/general/groups.b4m :: theComplementOfACentralProjectionIsACentralProjectionInternals :: leaf (CentralProjections.lean:46, Mathlib IsIdempotentElem.one_sub)
lib/general/groups.b4m :: aCentralProjectionActsSelfAdjointlyInternals :: leaf w.r.t. other mirrors (CentralConvolution.lean:14-17 uses asAlgebraHom_eq_sum, IsCentralProj.map/isChar: same mirror)
lib/general/groups.b4m :: tupleIdem multiply to e0 :: leaf (FillingTheorem.lean:32-40: a step of a New proof, simp over defs e₀, tupleIdem, asAlgebraHom_eq_sum, reindex_equiv; only same-mirror lemmas)
lib/weil/unramified.b4m :: theReductionOfALiftedResidueFamilyIsTheFamilyInternals :: leaf (SphericalHecke.lean:196, `by grind`)
lib/local-gl/green.b4m :: theSumOfTheTupleIdempotentsIsACentralProjectionInternals :: blocked(cycle): proof chain tupleIdem_orthogonal -> labelIdem_orthogonal -> Shintani isIrrChar_labelChar/rankInner_labelChar/evalGL_conj, but Shintani/LabelCharacters imports Green/LabelDegree, so mirrors lib/local-gl/{green,shintani}.b4m would import each other; also Groups piTensorElem lemmas
lib/local-gl/label-degree.b4m :: theLabelCharactersHaveTheGreenDegreeBoundsInternals :: open, not expanded (Green-internal chain uses Combinatorics/Average finMean_{equiv,prod,sum,eq,const_mul,comp_surjective,conj}, Groups irreducible_criteria_of_isClassFunction/IsChar.*, LinearAlgebra charpoly_dvd_charpoly_aeval_comp, charpoly_fromBlocks_zero₂₁')
lib/siegel-weil/mass-ratio.b4m :: theLogMassRatiosAreAsymptoticInternals :: expanded, partly (remaining: Weil/Construction isOpen_stdLattice, isCompact_stdLattice, dot_mem, traceOneAdele_mem, smul_mem_stdLattice; LinearAlgebra mulVec_mem_intVectors_iff, single_mem_intVectors; General/Measure setIntegral_add_mem, IsCompact.integrableOn; HeckeL abs_log_norm_eulerProd_le, hasSum_eulerProd)

## libA

# libA verdicts (Lib/{Adelic,Weil,SiegelWeil,Shimura})

Lean lines read: Adelic/Adeles/{AdeleSelfDual 1-28, AdditiveCharBasic 1-60, AdditiveCharDefs 55-65, AdeleTopology 85-140, CoprimeValuation 215-235}; Adelic/QuotientMeasure/{Unimodular 100-200, Packing 1-135}; Adelic/Reduction/{Defs 180-225, FirstMinimum 1-100, MinkowskiSecond 15-35}; Adelic/Poincare/{BesselSubgroup 35-90, MiddleGroupEmbedding 1-60}; Adelic/Unitary/CongruenceLevel 100-165, 365-400; Adelic/CuspForms/{ClassReps 1-110, RealConvolution 25-45}; Adelic/Hecke/ClassMean 140-175; Adelic/Transference/MassBasic 1-125; Adelic/Witt/FrameAction 150-190; Weil/Construction/FiniteVacuum 1-50; Weil/DualPair/{Lift 40-50, PairSplitting 276-290}; Weil/MixedModel/{AdelicSum 148-158, ZeroTerm 268-276}; SiegelWeil/Formula/{SiegelWeilFormula 1-35, ZeroTermHeight 78-86}; SiegelWeil/OneVector/OneVector 1-161; SiegelWeil/Mass/TorusMajorant 1-150; Shimura/IntegralModel/NeatLevel 280-338; General/{Analysis/FundamentalDomain 115-125, Measure/SubgroupIntegral 50-56, LinearAlgebra/ColumnLattices 180-190}; ClassField/HeckeL/EulerProduct 222-245.

lib/adelic/adele-self-dual.b4m :: theAdditiveCharacterOfAnAdeleIsThatOfItsHalfTrace (ψf_half) :: expanded (ψf_star, AdditiveCharBasic.lean:43)
lib/adelic/adele-topology.b4m :: theResidueFieldOfAFinitePlaceHasThePlaceNormAsItsSizeInternals :: leaf (LEAVES.md)
lib/adelic/adele-topology.b4m :: theFieldIsDenseInItsFiniteAdeles (denseRange_algebraMap_finAdele, new) :: leaf (AdeleTopology.lean:134-136, same file: exists_forall_mul_mem_Ô, dense_Ô)
lib/adelic/adele-topology.b4m :: everyFiniteAdeleIsAFieldElementPlusAnIntegralAdele (exists_sub_mem_Ô, new) :: leaf (AdeleTopology.lean:138-139, same file)
lib/adelic/adele-topology.b4m :: everyIntegralFiniteAdeleIsCongruentToAnIntegerModuloANonzeroInteger (exists_dvd_sub_algebraMap, new) :: frontier (AdeleTopology.lean:118-: not read to the end)
lib/adelic/additive-char-defs.b4m :: both holes (ψf_eq, ψf_of_mem, new) :: frontier (AdditiveCharDefs.lean:60-63, `simp [ψf]` over the definition; not read further)
lib/adelic/additive-char-basic.b4m :: theFiniteAdditiveCharacterOfAnAdeleIsThatOfItsConjugateInternals :: expanded (denseRange_algebraMap_finAdele)
lib/adelic/additive-char-basic.b4m :: anAdeleHasTrivialCharacterOnTheIntegralAdelesExactlyWhenItsMultiplesByTheDifferentAreIntegralInternals :: expanded (exists_sub_mem_Ô, ψf_eq, ψf_of_mem)
lib/adelic/additive-char-basic.b4m :: theAbsoluteNormOfAnElementIsTheProductOfItsSquaredEmbeddingNormsInternals :: leaf (AdditiveCharBasic.lean:46-47: Mathlib prod_eq_abs_norm)
lib/adelic/minkowski-second.b4m :: anIntegerWithAllEmbeddingsOfNormBelowOneVanishesInternals :: leaf (MinkowskiSecond.lean:18-20: Mathlib one_le_house_of_isIntegral)
lib/adelic/first-minimum.b4m :: everyVectorHasAnIntegerMultipleInTheBaseLatticeInternals :: expanded (exists_forall_mul_mem_Ô)
lib/adelic/first-minimum.b4m :: theFirstMinimumIsBoundedByTheNormOfEveryNonzeroLatticeVectorInternals :: leaf (FirstMinimum.lean:33-34, same file)
lib/adelic/first-minimum.b4m :: theFirstMinimumOfADefiniteLatticeIsAtLeastOneBoundInternals :: expanded (eq_zero_of_norm_Φ via form_eq_zero_of_norm_mul_lt_one)
lib/adelic/first-minimum.b4m :: theFirstMinimumOfALatticeIsPositiveInternals :: expanded (exists_forall_mul_mem_Ô; one_le_firstMinimum is same-file)
lib/adelic/coprime-valuation.b4m :: anIntegerLiesInTheConjugatePlaceExactlyWhenItsConjugateLiesInThePlaceInternals :: leaf (CoprimeValuation.lean:226, `.rfl`)
lib/adelic/coprime-valuation.b4m :: theConjugateOfANaturalNumberIsItselfInternals :: leaf (Mathlib)
lib/adelic/cusp-forms.b4m :: weylGauge_smul, weylGauge_mul, weylGauge_sum_le :: leaf (ClassReps.lean:35-50, defs and Mathlib only)
lib/adelic/cusp-forms.b4m :: theLevelOfTheFormsIsContainedInTheLocalLevelOfEverySetInternals :: expanded (mem_Kf_iff, LocalComponents.lean:57)
lib/adelic/cusp-forms.b4m :: theSquareRootOfTheWeylNormOfASumIsBoundedBySumOfTheSquareRootsOfTheNormsOfItsTermsInternals :: expanded (coe_weylNormSq, GLn/Branching/BranchingVector.lean:54; local placeholder)
lib/adelic/cusp-forms.b4m :: theStandardPrincipalLevelHasPositiveVolumeInternals :: leaf (LEAVES.md)
lib/adelic/cusp-forms.b4m :: integral_quotMeasure_eq_classSum (new) :: frontier (RealConvolution.lean:29-: uses measurePreserving_orbitMeasure, classSum, exists_transporter)
lib/adelic/mass.b4m :: mass_pos (field) :: leaf (MassBasic.lean:188 = classSum_one_pos, ClassMean.lean:146, same mirror)
lib/adelic/mass.b4m :: classIntegral_eq_classSum_mul / classIntegral_eq_of_le :: leaf (ClassMean.lean:149-163: same-file lemmas HasFiniteType.of_le, classSum_one_of_le, classSum_eq_relIndex_smul)
lib/adelic/mass.b4m :: aFiniteAdeleIsNearAFieldElementAtEveryInfinitePlaceModuloIntegersInternals :: expanded (exists_norm_sub_archCoords_le, one_le_firstMinimum, exists_sub_mem_Ô)
lib/adelic/mass.b4m :: exists_norm_sub_archCoords_le (new) :: expanded (weak_transference_covering_radius, firstMinimum_le, exists_smul_mem_baseLattice, forall_ψf_mul_eq_one)
lib/adelic/poincare.b4m :: besselS_le_normalizer_besselU, mem_unitaryLevel_of_besselU_mul, exists_besselU_mul_toBesselH :: expanded (floor-group lemmas of Lib/DiscreteSeries/Bruhat, conj_mem_unitriangular, apply_inr_of_mem_besselU); five antecedents are local placeholder holes, see requests
lib/adelic/frame-action.b4m :: level_besselFrame, besselFrame_injective, apply_inr_of_mem_besselU (new) :: leaf (FrameAction.lean:155-170, `simp`/`grind` over definitions)
lib/adelic/quotient-measure.b4m :: theOrbitMeasureIsDistributedAsItsRightTranslateInternals :: leaf (Unimodular.lean:168-171, same-file identDistrib_orbitMeasure_comp + Mathlib)
lib/adelic/quotient-measure.b4m :: aSeparatedBoundedFamilyInANormedSpaceIsBoundedByAPackingNumberInternals :: leaf (Packing.lean:118-124, Mathlib addHaar balls)
lib/adelic/quotient-measure.b4m :: weak_transference_covering_radius (new) :: leaf (Unimodular.lean:135-148, same-file weak_transference, minkowski_pow_le_abs_det)
lib/adelic/reduction.b4m :: aRightTranslateOfAFormIsAFormInternals :: leaf (Defs.lean:209-210, same-file IsAutomorphic.comp_mul_right)
lib/adelic/unitary.b4m :: aLevelIsContainedInTheMaximalCompactSubgroupInternals :: leaf (CongruenceLevel.lean:121 `map_subtype_le`)
lib/adelic/unitary.b4m :: theRelativeIndexOfALevelIsTheIndexOfItsReductionSubgroupInternals :: leaf (CongruenceLevel.lean:159-160, same-file exists_reduceFamily_eq, reduceGL_surjective)
lib/adelic/unitary.b4m :: mem_prod_finPlace_iff (new) :: leaf (CongruenceLevel.lean:371-372, Mathlib prod_eq_iInf_of_pairwise_isCoprime; isCoprime_of_ne is a FinPlace lemma not read)
lib/adelic/unitary.b4m :: bijective_quot_Ô, map_under_Ô (new) :: expanded (exists_dvd_sub_algebraMap)
lib/adelic/local-components.b4m :: mem_Kf_iff (new) :: frontier (LocalComponents.lean:57 `mem_intGL_Ô`, not read)
lib/weil/unramified.b4m :: theReductionOfALiftedResidueFamilyIsTheFamilyInternals :: leaf (LEAVES.md)
lib/weil/construction.b4m, dual-pair.b4m, mixed-model.b4m :: all new holes :: frontier (statements only; proofs unread)
lib/siegel-weil/formula.b4m :: both new holes :: frontier
lib/siegel-weil/one-vector.b4m :: siegelsFormulaGivesTheClassSumOfTheVectorsOfAGivenNormInternals :: expanded (siegel_weil, zeroTerm_lagrangian_eq_theta, theta_rat_mul, hasSum_theta_sourceTerm, mem_of_cosets, exists_isAdapted_and_frame_eq, integral_quotMeasure_eq_classSum, isOpen/isCompact_codifferent, laplace_pow, exists_fundDomain_prod [placeholder]). Also used but not stated: isDualFamily_ratAdeles, integral_fintype..., Weil/DualPair symm_homSource_zeroTerm_eq_integral, sourceTerm_eq_mixedTerm, PairSumNegation vacElem lemmas, ZeroTerm kCoord/lCoord lemmas.
lib/siegel-weil/torus-majorant.b4m :: theGaussSumIntegralIsBoundedByTheIdealZetaInternals :: expanded (isOpen/isCompact/smul_mem_stdLattice, ψf_half, ψf_of_mem, single_mem_intVectors [placeholder], setIntegral_add_mem [placeholder]); not stated: volume_Ô, relIndex_add_measure_inf, IsCompact.relIndex_ne_zero_add
lib/siegel-weil/torus-majorant.b4m :: thePowerOfTheIdealZetaSumIsBoundedInternals :: expanded (bijective_quot_Ô, map_under_Ô, hasSum_eulerProd and abs_log_norm_eulerProd_le [placeholders])
lib/siegel-weil/torus-majorant.b4m :: isOpen_codifferent, isCompact_codifferent (new) :: expanded (ψf_of_mem; forall_ψf_mul_eq_one)
lib/siegel-weil/mass-ratio.b4m :: theLogMassRatiosAreAsymptoticInternals :: expanded (unchanged; its former "remaining" items are now reached through the torus-majorant holes)
lib/shimura/integral-model.b4m :: aSubgroupBelowTheLevelOfManyPlacesHasTrivialStabilisersInternals :: expanded (eq_one_of_congr_large_norm same mirror, mem_prod_finPlace_iff); isSignedFrameFor_one is same-file, mem_levelOf (CongruenceLevel) not stated
lib/shimura/integral-model.b4m :: eq_one_of_congr_large_norm (new) :: expanded (abs_norm_eq_prod_norm_sq, finrank_eq_two_mul_card_infinitePlace); similitude_and_root_norm same-file

## libB

# libB verdicts (file :: hole/Lean name :: verdict (Lean lines read))

lib/general/analysis.b4m :: theOstrowskiTausskyInequalityBoundsTheDeterminantInternals :: leaf (Lib/General/Analysis/OstrowskiTaussky.lean:95-106, Mathlib matrix lemmas only)
lib/general/groups.b4m :: theConvolutionByACentralProjectionDoesNotIncreaseTheSumOfSquaredNormsInternals :: leaf wrt other mirrors (Lib/General/Groups/CentralConvolution.lean:22-30: self_adjoint, asAlgebraHom_eq_sum, IsCentralProj.map, all this mirror)
lib/general/groups.b4m :: theTensorProductsOfElementsWithAZeroFactorProductMultiplyToZeroInternals :: leaf (CentralProjections.lean:41-42)
lib/general/groups.b4m :: theTensorProductOfCentralProjectionsIsACentralProjectionOfTheProductGroupInternals :: leaf wrt other mirrors (CentralProjections.lean:53-54: IsCentralProj.map, IsClassFunction, same mirror)
lib/general/groups.b4m :: IsChar.isIntegral (new) :: leaf wrt other mirrors (VirtualCharacters.lean:55-58: exists_sum_addChar_zpowers, same file)
lib/general/groups.b4m :: irreducible_criteria_of_isClassFunction (new), IsChar.exists_classInner_eq (new) :: frontier, bare (IrreducibleCharacters.lean:20-40 read; exists_classInner_eq uses finMean_sum/finMean_const_mul of General/Combinatorics/Average, not yet stated)
lib/general/number-theory.b4m :: theGradedCoordinatesOfAGroupHaveAUniqueTranslateInTheBoxInternals :: leaf (FundamentalDomains.lean:42-55, Mathlib + structural recursion on degrees)
lib/general/number-theory.b4m :: theClassLatticeHasAMeasurableStrictFundamentalDomainOfTheExpectedVolumeInternals :: expanded (FundamentalDomains.lean:18-40: frameTorsionClass_surjective, toRealVectors_injective, mem_classLattice, genIndex_eq_inv_finIdeleAbs, ideleAbs_det_mkAdelicGL, lintegral_encard_rat_points; three stand-in holes, see requests)
lib/general/number-theory.b4m :: lFunctionZerosAreSymmetricInternals :: leaf (ZeroSymmetry.lean:26-33: exists_isPrimitive_changeLevel_eq, same file)
lib/general/number-theory.b4m :: exists_isPrimitive_changeLevel_eq (new) :: leaf (ZeroSymmetry.lean:22-24)
lib/general/number-theory.b4m :: chiKIsTheLegendreSymbolInternals :: leaf (QuadField.lean:25, `simp [chiK, legendreSym]`)
lib/general/number-theory.b4m :: classNumber_le (new) :: leaf (ClassNumberBound.lean:9-24, Mathlib)
lib/general/quad-field.b4m :: theNormOfTheSpanOfAnIntegerIsItsProductWithItsConjugateInternals :: leaf (QuadField.lean:98-99, abs_norm_eq_norm_sq same file)
lib/general/quad-field.b4m :: theGeneratorTimesItsComplementIsTheQuarterNormInternals :: leaf (QuadField.lean:117, `simp; grind [sqrtNegD_sq]`)
lib/general/quad-field.b4m :: theDifferentIsGeneratedByTheSquareRootAndTheIntegersByTheGeneratorInternals :: expanded (QuadField.lean:121-129: differentIdeal_eq_span_of_dvd, dvd_differentIdeal_of_mem_sq cited; c₀_mul_one_sub same mirror)
lib/general/quad-field.b4m :: two_pow_dvd_or_of_pow_eq_one, two_pow_le_of_pow_eq_one :: leaf (QuadFieldSplitting.lean:79-92)
lib/general/quad-field.b4m :: QuadField.prime_inert_or_eq_mul, QuadField.q_eq_iff_legendreSym_ne_neg_one :: leaf wrt other mirrors (QuadFieldSplitting.lean:94-141: absNorm_span_eq_mul_star, chiK_two, chiK_cases, exists_q_eq_pow, eq_map_c₀_pow_iff, different_eq_span_and_adjoin_c₀, all this mirror)
lib/analytic/polya-vinogradov.b4m :: thePartialSumsOfANonPrincipalCharacterAreBoundedInternals :: expanded (PolyaVinogradov.lean:30-63: exists_isPrimitive_changeLevel_eq, norm_gaussSum_of_isPrimitive)
lib/analytic/primes.b4m :: exists_norm_LFunction_le, eventually_mul_norm_deriv_entireL_lt, exists_prime_modEq_one_log_mem :: expanded already (antecedents present; AuxiliaryPrimes.lean:17-119 read: remaining uses are Mathlib: norm_LFunction_product_ge_one, isBigO_psi_sub_theta_sqrt)
lib/analytic/dirichlet-theta.b4m :: theTailOfTheThetaIntegralOfAPrimitiveCharacterIsAtLeastHalfOfTheWholeIntegralInternals :: expanded already (MellinTheta.lean:157-178: norm_gaussianTheta_functional_equation)
lib/gln/dual.b4m :: aMultipleOfAClassSumOfElementsOfASubmonoidLiesInTheSubmonoidInternals :: leaf (Dual/ClassSum.lean:101-105, Mathlib)
lib/gln/dual.b4m :: theClassSumOfAFunctionWithBoundedSquareRootIsBoundedByTheNumberOfDoubleCosetsTimesTheSquareInternals :: leaf (ClassSum.lean:111-113, `simp_all [Real.sqrt_le_iff]; grw ...`)
lib/gln/schur-module.b4m :: theGramFormOfWeightVectorsIsInvariantUnderTheWeightRepresentationInternals :: leaf wrt other mirrors (SchurModule/WeightRepBasic.lean:121-124: gramForm_conjWeylRep, map_weightRep, conjWeylRep, same directory)
lib/galois-rep/base-change.b4m :: theClassSumOfAnOrbitCountIsTheClassCountAtTheStabiliserInternals :: expanded (OrbitClassSum.lean:123-140: exists_transporter, card_classAut_out from Adelic/Hecke/ClassMean; stand-in hole, see requests)
lib/discrete-series/bessel.b4m :: injective_freeEntries_besselU, measurePreserving_freeEntries_besselHaar :: leaf wrt other mirrors (Bessel/RealMeasures.lean:148-157 and 192-205: exists_measurePreserving_freeEntries, besselHaar₀_spec, mem_besselU0_iff_apply, same directory)
lib/cyclotomic/voronoi.b4m :: everyNonzeroExponentHasAStickelbergerBoundInternals :: expanded (StickelbergerInteger.lean:43-50: LFunction_neg_nat_eq_zero_iff uses LFunction_one_sub_eq_zero; lines 70-117 read, rest same file or Mathlib)
lib/cyclotomic/odd-sha.b4m :: theLengthOfTheOddShaOfACmFieldInACyclotomicFieldIsBoundedInternals :: expanded (OddShaBound.lean:64-134 read; ten cross-file prerequisites stated, see report)
lib/local-gl/green-functions.b4m :: aSimilarityClassIsUnchangedByAnEquivalenceThatConjugatesTheEndomorphismsInternals :: leaf (Green/MackeyFormula.lean:76-84, same file)
lib/local-gl/green-functions.b4m :: theRankInnerProductOfAProductWithAFunctionOfDimensionDIsTheRankInnerProductWithTheSkewInternals :: leaf wrt other mirrors (Green/CuspidalFunction.lean:19-22: rankInner_mul_eq_sum_skew, InductionMean, this mirror)
lib/local-gl/green-functions.b4m :: greenTau_eq_zero_of_dim_ne, labelChar_eq_greenTau :: leaf (Green/GreenTau.lean:16-17 and 29, `by aesop`, `by simp [...]`)
lib/local-gl/green-functions.b4m :: rankInner_eq_classInner_simClassOf, classInner_evalGL :: expanded (Green/InductionMean.lean:18-30: finMean_equiv of General/Combinatorics/Average)
lib/local-gl/green-functions.b4m :: theCuspidalFunctionAtMultiplicationByAGeneratorIsTheSumOfItsValuesOverTheRootsInternals :: frontier, bare (CuspidalAtScalars.lean:14-63 read; uses moebius_and_greenCuspidal_lsmul, card_GL_eq_prod of this mirror and Mathlib)
lib/local-gl/label-degree.b4m :: theLabelsOverAnAlgebraicallyClosedFieldAreBuiltFromTheIrreduciblesByMultiplicationInternals :: leaf (Green/LabelDegree.lean:18-26)
lib/local-gl/label-degree.b4m :: theLabelCharactersHaveTheGreenDegreeBoundsInternals :: expanded (LabelDegree.lean:30-57: rankInner_mul_eq_rankInner_skew, greenTau_eq_zero_of_dim_ne, labelChar_eq_greenTau, rankInner_eq_classInner_simClassOf, mulMu_greenCuspidal_lsmul, induction_irreducible_mul)
lib/local-gl/shintani.b4m :: theEvaluationOfAFunctionOfSimilarityClassesOnTheGeneralLinearGroupIsAClassFunctionInternals :: expanded (Shintani/LabelCharacters.lean:251-252: simClassOf_eq_of_equiv)
lib/local-gl/shintani.b4m :: theLabelCharactersOfTheSameDegreeAreOrthonormalForTheRankInnerProductInternals :: expanded (LabelCharacters.lean:445-460: induction_irreducible_mul, rankInner_mul_eq_rankInner_skew, greenTau_eq_zero_of_dim_ne; skew_greenTau_labelChar_eq_zero same file)
lib/local-gl/shintani.b4m :: theLabelCharacterOfALabelOfTheRankOfTheSpaceIsAnIrreducibleCharacterInternals :: expanded (LabelCharacters.lean:466-478: irreducible_criteria_of_isClassFunction, IsChar.exists_classInner_eq, classInner_evalGL, induction_irreducible_mul; exists_lift_brauerLift same file)
lib/general/combinatorics.b4m :: theMeanOfAFunctionIsUnchangedByAnEquivalenceOfTheIndexSetsInternals :: leaf (Average.lean:110-111)
lib/general/algebra.b4m :: aSubmoduleOfFunctionsDetectedAtFinitelyManyPointsHasLengthAtMostTheValuationOfTheProductOfTheOrdersInternals :: leaf wrt other mirrors (FittingDuality.lean:150-157: length_ker_le_addVal_det, same file)
lib/class-field/places.b4m :: theCyclotomicCharacterModuloNIsSurjectiveOnTheAbsoluteGaloisGroupOfTheRationalsInternals :: leaf (CyclotomicCharacter.lean:158-159, Mathlib Rat.finrank)
lib/class-field/places.b4m :: anIntegralElementHasNormAtMostOneUnderAnyRingMapIntoAnUltrametricFieldInternals :: leaf (UnramifiedCharacters.lean:20-21, Mathlib valuation integers)
lib/class-field/places.b4m :: aMapOfGaloisGroupsCompatibleWithTheActionsIsAClosedEmbeddingOntoTheSubgroupFixingTheFieldInternals :: frontier, bare (ProfiniteGalois.lean:94-100 read in part)
lib/class-field/global.b4m :: index_pow_at_places_le, exists_detecting_points_hom, artinMap_surjective :: frontier, bare (Avatars.lean:42-52, 211-230 and NormTheorems.lean:17-30 read; uses of density of primes, idele index lemmas still to state)
lib/class-field/local.b4m :: theLocalArtinSymbolOfASuitableIdeleIsTheClassOfTheFrobeniusPowerElementInternals :: frontier, bare (ArtinMapAtPlace.lean:140-160 read)
lib/cyclotomic/kolyvagin.b4m :: nsmul_component_eq_zero, exists_detecting_points_component, cycPowDirichlet_smul_eq_self :: nsmul: expanded to cycCharMod_surjective (ComponentBound.lean:360-395); the other two frontier, bare
lib/local-gl/trace-formula.b4m :: theSumOfTheInnerProductsOfAnOrthonormalBasisOfKernelFormsIsTheSameForAllSignaturesInternals :: frontier, bare (TraceComparison.lean:195-283 read; cross-file uses listed in its comment)
lib/padic-hodge/period-rings.b4m :: theAlgebraicClosureOfThePadicNumbersHasTheCardinalityOfTheComplexNumbersInternals :: leaf (Ainf.lean:16-17)
lib/general/linear-algebra.b4m :: aCountableRingExtendsToAnIsomorphismOfTheComplexNumbersWithAnyAlgebraicallyClosedFieldOfTheSameCardinalityInternals :: leaf (CommonEigenvectors.lean:35-45)
lib/cm/genus.b4m :: aComplexNumberBoundedUnderAllTwoAdicIdentificationsIsAlgebraicInternals :: expanded (QuadraticZeta.lean:17-24: exists_ringEquiv_extend, mk_complex_eq_mk_padicAlgCl)
lib/analytic/landau.b4m :: IsPolar.landau, entireL_ne_zero, tendsto_sub_mul_logDeriv_entireL, LSeriesHasSum_mul_vonMangoldt, laplace_pow, integrableOn_laplace_of_abs_le, quadTwist_apply, quadTwist_ne_one :: leaf (BREAKUP.md verdicts from an earlier wave; not re-read)

## rows3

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

## rows4

# rows4 verdicts (file :: hole :: verdict)

new/selmer/base-level-of-label.b4m :: theImageOfAnAptTupleProjectionLiesInABaseLevelOfBoundedDenominatorInternals :: expanded (BaseLevelOfLabel exists_baseLevel: AptTuples card_le, tupleProj_eq_self_of_mem_range; JetExponentBound IsMarked.card_le; FitTwists isOfFinOrder_prod_psi_det; LabelledColumns twist_avatar, isLabelledColumn_of_hasProductLabel, normalisedRep_quadratic_on_inertia; LabelRigidity hasParahoricType_chosenGLRep). Unstated: Data card_GL_dvd_chosenGroupOrder, card_classAut_dvd_chosenGroupOrder, nat_le_of_hasLogBound; Seesaw BlockIndex.card
new/selmer/ribet-element.b4m :: theColumnsOfAPrimeTriangleGiveARibetElementOfTheStatedOrderInternals :: expanded (RibetElement.lean ribet_columns: ribet_first_order, hasTriangleCost_tateTwist, exists_inertia_eigenvalues, IsColumn.eq_one_of_mem_inertiaAbove, three Corepresentable lemmas, IsLatticeIn x3, card_le_of_subset_placesAboveG, g_pow_sub_one_dvd_chosenGroupOrder, placesDividing_union_subset_badPlaces, algebraMap_mem_cycloField). Unstated: Data HasLogBound.pos, nat_le_of_hasLogBound; Seesaw AdmissibleComb.single
new/selmer/row-balanced.b4m :: aRowIsBalancedAtEveryChosenPlaceAboveTheGroupOrderPrimeToTheResidueCharacteristicInternals :: expanded (RowBalanced.lean IsRow.eventually_isBalanced: IsLatticeIn x3, card_le_of_subset_placesAboveG, finrank_crysCocycles_eq_add_neg_jumps, obeying_crysRels, sum_complexEmbOf_le, placesDividing_union_subset_badPlaces). Unstated antecedent: ellVal_le_crudeUnit (AptTuples; a theorem of apt-tuples.b4m, not wired into this hole)
new/selmer/triangle-primes.b4m :: primeTrianglesOfEveryLevelPowerExistAtTaylorWilesPlacesInternals :: expanded (TrianglePrimes.lean exists_isPrimeTriangle: Corepresentable mem_selmerModule_of_tame_eq_zero, four_dvd_cycChar_sub_one; ReciprocityLaw eq_zero_of_mem_evenClasses, exists_isLaw, primeBelowPlus_star)
new/selmer/twist-theorem.b4m :: anAnticyclotomicTwistRamifiedAtAuxiliaryPlacesShortensFinitelyManySelmerGroupsInternals :: expanded (TwistTheorem.lean exists_anticyclotomic_twist: LinePointPowers x2, RootsOfUnityPoints, TiltingLemma x2)
new/selmer/labelled-columns.b4m :: all 3 :: expanded (twist_avatar: LevelPlacesChosen avatar_conjGal_mul, isChosen_chosenPlace, isLabelledAt_avatar, BadShare IsPrimitiveLabel.scaleRoots; isRow: apt ellVal_le_crudeUnit, FitTwists dvd_card_resField_sub_one, isChosen_chosenPlace, norm_natCast_le_norm_sub_of_pow_eq_one, scaleRoots; hasProductLabel: HeckeStableSubspaces isConjSelfDual_of_attached, local_clauses_of_conjPlace, isChosen_chosenPlace). Unstated: Data IsChosen.not_star, Seesaw q_eq_g, omega_zpow_mul_pow_eq_one, BlockIndex.card, Data.Magnitudes nat_lt_of_hasLogBound
new/selmer/hecke-stable-subspaces.b4m :: everyGoodFamilyOfLabelsIsAptForTheAuxiliaryPairsOfATwistInternals :: expanded (isChosen_chosenPlace; unstated Data r_odd, t_odd, Seesaw card_rowIndex, omega_zpow_mul_pow_eq_one)
new/selmer/hecke-stable-subspaces.b4m :: theOrthogonalComplementOfAHeckeStableSubspaceIsHeckeStableInternals :: expanded (FitTwists innerAt_heckePolyOnForms)
new/selmer/hecke-stable-subspaces.b4m :: aHeckeStableSubspaceOfTheFormsContainsEveryFormAllOfWhoseIsotypicPartsLieInInternals :: leaf w.r.t. mirrors (HeckeStableSubspaces.lean:119-126 uses Lib BaseLevel/LevelForms/LocalTranslates/SphericalHecke lemmas only)
new/selmer/value-families.b4m :: aRamifiedPairHasAFamilyOfValuesThatBoundsItsRatiosAtEveryAuxiliaryTwistInternals :: expanded (TriangleLevelExponent norm_apply_one_le, twist_one_spec already a theorem, LevelPlacesChosen norm_natCast_le_norm_sub_of_pow_eq_one). Unstated: Data IsChosen.not_star, Seesaw isChosen_iff, BlockIndex.card
new/selmer/value-families.b4m :: anAuxiliaryTwistIsTheInverseAvatarOfATameCharacterWithTheSamePlacesInternals :: leaf (ValueFamilies.lean:97-106: Lib artinMap_surjective, exists_mem_tameChars, same-file invAvatar_eq_of_artinMap_eq)
new/selmer/value-families.b4m :: theInverseAvatarOfATameCharacterIsTheInverseOfItsValueAtAnIdeleInternals :: leaf (ValueFamilies.lean:92-95)
new/selmer/apt-tuples.b4m :: someChosenPlaceAboveTheGroupOrderIsNotAboveTheResidueCharacteristicInternals :: blocked(uses Seesaw IndexTypes q_eq_g, Data.ChosenPlaceLevels chosenEquiv: requests)
new/selmer/apt-tuples.b4m :: theValuationOfAPowerOfTheGroupOrderMinusOneIsBoundedByTheCrudeUnitInternals :: blocked(Data.Magnitudes HasLogBound.pos: request)
new/selmer/determinant-bound.b4m :: aGramDeterminantOfIntegrallyPairedFormsIsBoundedByTheOperatorLengthsInternals :: leaf (DeterminantBound.lean:111-127; Lib exists_val_coeff_le_val_eval, IsIntMatrix.det_mem, exists_fun_fin_finrank_span_eq only)
new/selmer/fit-twists.b4m :: denominator_le, iSup_eigenPart, exists_hecke_proj_eigenPart :: previously judged (rows3: expanded/leaf); not re-read
new/selmer/hecke-string.b4m :: all 3 :: not read (budget); frontier
new/exchange/algebraic-part-defs.b4m :: theWeightOfTheLastBlockOfTheChainIsAHarishChandraParameterInternals :: expanded (hasGap_gridParam). Unstated: trace good-idempotent m_eq_two_mul_varrho_add_two (theorem exists; oper vocabulary varrho not importable here), Data k_pos
new/exchange/algebraic-part-defs.b4m :: card_V, varsigma_strictAnti, paramW_lt_iff :: not expanded (card_V uses Seesaw card_rowIndex, BlockIndex.card: request; the other two use no cross-file theorem)
new/exchange/grid-moduli.b4m :: thePiTimesItsConjugateDividesTheGridLevelGeneratorInternals :: leaf (GridModuli.lean:142 `by simp [NeZero.ne]`)
new/exchange/grid-moduli.b4m :: theAuxiliaryPairOfAnLValueDatumFitsTheParametersOfTheGridInternals :: leaf w.r.t. mirrors (GridModuli.lean:14-19; uses AuxPair.isHCParam_paramV of New/Forms, not mirrored)
new/exchange/grid-move.b4m :: boxes_endWeightData_le, endLevel_le_principalLevel :: expanded (abs_gridParam_le, card_gridIndex_le, boxes_le_of_isHCParam; gridModulus_one_ideal). Unstated: Data nat_le_of_hasLogBound, Seesaw BlockIndex.card
new/exchange/grid-first-columns.b4m :: theGridPeriodOfAFormIsAScalarTimesItsEndPeriodInternals :: blocked(Seesaw PairTensorData isEdgeFamily_grid, levelIndex_eq_untwisted: requests)
new/exchange/grid-parameters.b4m :: paramsCorrespond_grid, paramsCorrespond_first_arrow, card_gridIndex :: blocked(Data le_of_hasLogBound; Seesaw BlockIndex.card: requests)
new/exchange/cost-of-squares.b4m :: aScalarWithNormSquaredTheLValueProductOfARamifiedPairCostsOneSquareInternals :: expanded (isTameFor_of_hasWeight, places_modulus_eq_union, twist_one_spec, heightLe_of_eq_zpow_mul, Pair.lValueProd_eq)
new/exchange/cost-of-squares.b4m :: aCharacterTameForASquarefreeModulusIsPrimitiveInternals :: leaf (CostOfSquares.lean:42-50; Lib modulus lemmas only)
new/exchange/one-square.b4m :: fourEdgeFamiliesOfLiftsAroundASquareCommuteUpToAScalarOfOneSquareInternals :: expanded (exchange_theorem; ExchangeTheorem.lean:21-46 also exists_equalRankThetaRatio_value, exchange_of_partners from EqualRankValue: stated in new/exchange/exchange-theorem.b4m and equal-rank-value.b4m)
new/exchange/square-law-fourier.b4m :: theSquareLawGivesTheFourierTransformOfTheNextDatumUpToAScalarOfUnitCostInternals :: leaf (SquareLawFourier.lean:202-216; Lib matrix_gauss_sum and same-file sum_eq_nextDatum)
new/exchange/square-law-fourier.b4m :: theSquareLawGivesTheSumOfTheNextDatumUpToTheOrdersOfTheGeneralLinearGroupsInternals :: expanded (partner_block, new/exchange/block-partners.b4m)
new/exchange/l-value-ratio.b4m :: theTrivialTwistHasNoPlacesAndTheTrivialCharacterInternals :: leaf (judged rows3, `tauto`)
new/rows/separation.b4m :: all 3 :: frontier (cosetKernelSum_eq_fNatural uses Rows Carrier, LineCoordinates, RealMatching, StackedDeterminants, GridModuli two; eq_zero_of_integral_fNatural_tableTheta uses NaturalFormNear, SparseThetaSum isolation, Forms AuxiliaryPair, GridModuli five, CharacterLiftNorm auxLift_injective; isRowType_auxPair uses only Data magnitudes)
new/rows/member-kernels.b4m :: theJetsOfAnAdmissibleCombAreBoundedByTheSizeOfTheVacuumInternals :: not expanded (Curve ConjugatesOfJets exists_semilinear_isJetConjugate, Seesaw AdmissibleComb smul_mem)
new/rows/row-volume.b4m :: theVolumeOfTheChainFactorsIntoLiftVolumesInternals :: not expanded (ChainNorms inner_iotaAtLevel, CharacterLiftNorm, CostOfSquares, TriangleArrows, TriangleNorms, GoodFormTransfer x3, LabelRigidity x2: all mirrored or newly mirrored except inner_iotaAtLevel check)
new/rows/row-volume.b4m :: theGoodLiftsLieInASubspaceThatContainsTheLiftsOfTheEigenformsOfEachGoodIdempotentInternals :: leaf-ish: uses FitTwists iSup_eigenPart, principalRep_mem_eigenPart (iSup_eigenPart already an antecedent)
new/columns, new/trace (good-form-transfer, good-idempotent) :: not re-read this wave (judged in LEAVES.md rows3 section)

## seesaw3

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
new/data/admissible-data.b4m :: theScalesOfDataAreSeparatedInternals :: leaf (field `Data.scale`, AdmissibleData.lean 31-33)
new/data/admissible-data.b4m :: aDataExistsWithAnyFieldsThatSatisfyItsConditionsInternals :: leaf (constructor Data.mk, AdmissibleData.lean 23-50)
new/data/admissible-data.b4m :: aDataWithAnotherSecondScaleExistsInternals :: leaf (Data update, no proof)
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
new/endgame/prime-error.b4m :: primeErrorAtExpIsThePrimeErrorAtTheExponentialInternals :: leaf (definition of `primeError d M ·.exp`; no proof)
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

## seesaw4

# seesaw4 leaf verdicts (file :: hole :: verdict)

new/seesaw/gradings-of-y.b4m :: theResidueRingOfALevelModulusHasTheNormsOfItsPlacesAsItsCardinalityInternals :: leaf (GradingsOfY.lean 174-176 `card_levelModulus_resRing`: Fintype.card_eq_nat_card, Ideal.absNorm, Mathlib; same-file def levelModulus)
new/seesaw/gradings-of-y.b4m :: theGeneralLinearGroupOfTheLevelModulusHasTheStandardLevelIndexAsItsCardinalityInternals :: leaf modulo Lib (GradingsOfY.lean 171-181: same-file ker_reductionK₀_eq, plus Lib/Adelic `Modulus.stdLevelIndex_levelOfSubgroup`, requested; no New module)
new/seesaw/gradings-of-y.b4m :: aParabolicOfTheBlockNumberHasACardinalityThatIsAFixedPowerOfTheRingSizeInternals :: leaf (GradingsOfY.lean 158-170 `card_parabolic_blockNumber`: Matrix.fromBlocks, Nat.card_pi, Mathlib only)
new/seesaw/gradings-of-y.b4m :: theKernelOfTheLevelPairActsOnTheVacuumDatumByTheRatioOfTheTameCharactersInternals :: leaf (GradingsOfY.lean 70-79: pairWeil_modDatum_single, apply_det_eq_prod, Lib/Weil only)
new/seesaw/gradings-of-y.b4m :: theDatumOfEachLiftBelowTheLastIsAnArrowBothWaysInternals :: leaf (GradingsOfY.lean 103-107: paramsCorrespond_grid, isEdge_jointHarmonic, Lib only)
new/seesaw/bessel-generic.b4m :: theFillingOfTheDataFitsTheSpaceYZeroInternals :: blocked(BesselGeneric.lean 18-26 uses Data.exists_besselSystem [FillingData.lean:56], isCuspKernel_paramW [GoodIdempotent.lean:154], exists_spaceY [GoodIdempotent.lean:80], nat_le_of_hasLogBound [Magnitudes.lean:125]; none is stated in new/filling/filling-data.b4m or new/trace/good-idempotent.b4m, files of other agents; see seesaw4.requests.md)
new/seesaw/bessel-generic.b4m :: aPoincareSeriesTakesTheSameValueAtTranslatesByRationalBesselPointsInternals :: leaf (BesselGeneric.lean 41-43: tsum reindexing, Mathlib)
new/seesaw/bessel-generic.b4m :: aNonzeroPoincareSeriesValueIsMovedIntoThePrincipalLevelByTheBesselSubgroupInternals :: leaf (BesselGeneric.lean 47-52: same-file poincare, mem_stdPrincipalLevel_iff of Filling setup; no theorem of another module)
new/seesaw/bessel-generic.b4m :: thePoincareSeriesOfAColumnHasTheBesselNormalFormInternals :: expanded (BesselGeneric.lean 58-95 uses poincare_rat_mul [stated], theFillingOfAnyDataIsAdmissible [filling-admissible]; Lib exists_eq_map_mul_rep_mul, levelSpace_smoothFormRep_apply, unipotentChar_eq_of_mem_principalLevel requested)
new/seesaw/bessel-generic.b4m :: thePoincareSeriesOfAColumnIsGenericInternals :: expanded (BesselGeneric.lean 100-123 uses poincare_bessel_normal_form, exists_besselFin_mul_mem_of_ne_zero, poincare_rat_mul; all stated)
new/seesaw/index-types.b4m :: theLevelPrimeIsOneModuloTheCyclotomicConductorInternals :: expanded (IndexTypes.lean 151-152 `grind [N, ModEq.of_dvd, N₁_mul_d_dvd_M_omega, sq]`: N window [stated] and theTowerLevelTimesThePrimeDividesTheOmegaLevel [different])
new/data/weights.b4m :: theNominalWeightIsAtMostTheLiftWeightLessTheHalfGapInternals :: expanded (Weights.lean 29-30 uses Magnitudes roundUp_mem_Icc, stated in new/data/magnitudes.b4m)
new/data/magnitudes.b4m :: aRealNumberAtLeastAnExponentialRoundsUpToTheNextMultipleOfTheStepInternals :: leaf (Magnitudes.lean 169-172: ceil_lt_add_one, le_ceil; Mathlib)
new/seesaw/admissible-comb.b4m :: aSingleMemberOfAFamilyIsACombinationInternals, aLinearMapOfACombination...Internals, aUnitMultipleOf...Internals, aFiniteSumOfMembers...Internals, aCombinationWhoseMembersAreRootsOfUnity...Internals, aBilinearMapOfTwoCombinations...Internals, aPureTensorOfCombinations...Internals :: leaf (AdmissibleComb.lean 18-25 (single, of_sum), 47-49 (map), 51-54 (smul), 58-60 (of_eq...), 62-65 (map_bilinear), 80-86 (pure); same-file lemmas, Mathlib, TensorChain.pure congruence of Lib.Weil.GaussSum only)
new/seesaw/integral-away.b4m :: all four Internals :: leaf (IntegralAway.lean 22-36: same-file, Mathlib norm_natCast_eq_one, Lib finMultiplier/Gf lemmas only; no New module)
new/seesaw/moved-vacuum-comb.b4m :: aMovedTranslateOfTheVacuumIsAnAdmissibleCombinationOfVacuumTranslatesInternals :: expanded (MovedVacuumComb.lean 14-22 uses IsAdmissibleComb.of_sum and of_eq_isOfFinOrder_smul, stated in admissible-comb; Lib norm_finMultiplier_sq, omega_vacElem_sum, finHeisOp_finHeisOp requested)
new/seesaw/admissible-evaluation.b4m :: aStandardSettingHasAnAdmissibleStandardEvaluationInternals :: expanded (AdmissibleEvaluation.lean 77-155 uses isAdmissibleComb_weil_vacElem, star_mem_weightedTranslations, div_mem_integralAway, IsAdmissibleComb.map/of_eq; Lib leftInverse_arrowTensor, name_boxIndicator, ω_name_on requested)
new/seesaw/admissible-evaluation.b4m :: theFiniteEvaluationOfAnArrowPairIsAnAdmissibleEvaluationInternals :: expanded (AdmissibleEvaluation.lean 162-215 uses exists_isAdmissibleEval_std, mulVec_mem_weightedTranslations, smul_of_eq_zero_or_isOfFinOrder; Lib zeroTermFin_finHeisOp_vacElem requested)
new/seesaw/good-datum-exists.b4m :: theEvaluationOfEachPairOfStepsIsAdmissibleInternals :: expanded (GoodDatumExists.lean 17-34 uses isAdmissibleEval_finEval, inv_xFin_mulVec_mem_of_spansLattice, m_eq_two_mul_varrho_add_two; PairTensorData spansLattice_gradingY, v_chosenIdele unmirrored, see requests)
new/seesaw/good-datum-exists.b4m :: theEvaluatedDataAreAdmissibleCombinationsOfTheReducedVacuaInternals :: expanded (GoodDatumExists.lean 36-68; was blocked; now antecedents in admissible-comb, moved-vacuum-comb, integral-away, admissible-evaluation; still unmirrored: PairTensorData absNorm_piGBar, reducedVacuum; New/Curve isAdmissibleComb_name; Lib finMultiplier_*, projOn_vacElem, arrowProduct_vacElem)
new/seesaw/double-lift-value.b4m :: both Internals :: leaf (DoubleLiftValue.lean 24-48, 53-105: Lib.Weil theta/Heisenberg lemmas, same-file; no New module besides EdgePair's zeroTerm_splitting_tripleWeil, same Lean file as ArrowPair)
new/seesaw/integral-as-coset-sum.b4m :: both Internals :: leaf (IntegralAsCosetSum.lean 24-50, 63-106: same-file coverMultiplicity_smul, measure_union_cosets, Mathlib/Lib haar measure lemmas)
new/seesaw/unfolding-stages.b4m :: theStageOfTheUnfoldingAtAnEvenIndexIsAMatrixCoefficientOfThePairedLiftsInternals :: expanded, partial (UnfoldingStages.lean 38-60 uses integral_theta_eq_lift₂, ArrowPair.integral_constTermAtT_mul [stated in double-lift-value], poincare_bessel_normal_form, isGeneric_poincare [bessel-generic], isArrow_datumY [gradings-of-y]; Lib zeroTermFin_spec, pairWeil_integrated_all, isGeneric_unfoldStep requested)
new/seesaw/unfolding-stages.b4m :: theEvaluatedDatumAtTheRepresentativesIsTheEvaluatedDatumInternals :: expanded (UnfoldingStages.lean 62-67 uses thetaKernelY_omega_upsilonY [gradings-of-y]; Lib mem_levelOf)
new/seesaw/edge-pair.b4m :: theFiniteEvaluationOfAPairCommutesWithTheFinitePointsOfTheUnitaryGroupsInternals :: leaf modulo Lib (EdgePair.lean 211-219: same-file arrowTensor_finEval, zeroTerm_splitting_tripleWeil, inclX_mul_stringMap_mul_inclX_inv; Lib leftInverse_arrowTensor, arrowTensor_map_liftWeilFin, homHeisOp_arrowProduct, arrowProduct_twistedPairWeil, pairWeil_homHeisOp requested)
new/seesaw/seesaw-theorem.b4m :: theUnfoldingOfAStageIsAnAdmissibleCombinationInternals :: expanded (SeesawTheorem.lean 79-132; was blocked; now antecedents in integral-as-coset-sum, integral-away, admissible-comb; hasNearLines_of_unfoldStage_ne_zero and exists_stage_cut are same-Lean-file/UnfoldingStages and unstated; Lib integral_besselGroup_unfold, integral_mul_formLift_swap, relIndex_principalLevel_le requested)
new/data/chosen-place-levels.b4m :: everySubgroupOfTheChosenLevelLeavesTrivialStabilisersInternals :: expanded (already has antecedents citing lib/shimura classAut_eq_bot; unchanged)


## Verified leaves keyed by hole name (ledger1)

lib/adelic/adele-topology.b4m :: aNonzeroIntegerScalesAFiniteFamilyOfFiniteAdelesIntoTheIntegralAdelesInternals :: leaf (AdeleTopology.lean:99-139, same-file lemmas and Mathlib only)
lib/adelic/adele-topology.b4m :: everyFiniteAdeleIsAFieldElementPlusAnIntegralAdeleInternals :: leaf (AdeleTopology.lean:99-139, same-file lemmas and Mathlib only)
lib/adelic/adele-topology.b4m :: theFieldIsDenseInItsFiniteAdelesInternals :: leaf (AdeleTopology.lean:99-139, same-file lemmas and Mathlib only)
lib/adelic/cusp-forms.b4m :: theGaugeIsUnchangedByTranslatingByAnIntegralElementAboveInternals :: leaf (ClassReps.lean:35-50, defs and Mathlib only)
lib/adelic/cusp-forms.b4m :: theGaugeOfAScalarMultipleScalesByTheLocalNormOfTheScalarInternals :: leaf (ClassReps.lean:35-50, defs and Mathlib only)
lib/adelic/cusp-forms.b4m :: theGaugeOfASumIsBoundedByAnyCommonBoundOfTheGaugesOfItsTermsInternals :: leaf (ClassReps.lean:35-50, defs and Mathlib only)
lib/adelic/frame-action.b4m :: aUnipotentElementKeepsTheRowsOutsideTheFirstBlockAwayFromTheDualColumnsInternals :: leaf (FrameAction.lean:155-170, simp/grind over definitions)
lib/adelic/frame-action.b4m :: theBesselFrameIsAnInjectiveMapInternals :: leaf (FrameAction.lean:155-170, simp/grind over definitions)
lib/adelic/frame-action.b4m :: theFloorOfTheBesselFrameIndexIsTheIndexItselfInternals :: leaf (FrameAction.lean:155-170, simp/grind over definitions)
lib/adelic/mass.b4m :: theClassIntegralOfALeftInvariantFunctionIsTheScaledClassSumAtASmallerLevelInternals :: leaf (MassBasic.lean:188; ClassMean.lean:146-163, same mirror)
lib/adelic/mass.b4m :: theMassOfAFieldIsPositiveInternals :: leaf (MassBasic.lean:188; ClassMean.lean:146-163, same mirror)
lib/adelic/quotient-measure.b4m :: everyLatticeWhoseDualHasNoShortVectorsIsWithinTheTransferenceBoundOfEveryVectorInternals :: leaf (Unimodular.lean:135-148, same-file weak_transference, minkowski_pow_le_abs_det)
lib/adelic/unitary.b4m :: anIntegerLiesInTheProductOfAnInjectiveFamilyOfPlacesExactlyWhenItLiesInEachPlaceInternals :: leaf (CongruenceLevel.lean:371-372, Mathlib prod_eq_iInf_of_pairwise_isCoprime)
new/data/different.b4m :: parametersAreAdmissibleInternals :: leaf (Different.lean 22-27 structure fields; Mathlib instance, no cross-file theorem)
new/data/different.b4m :: parametersExistInternals :: leaf (Different.lean 22-27 structure fields; Mathlib instance, no cross-file theorem)
new/data/different.b4m :: theCyclotomicFieldOverTheQuadraticFieldIsCMInternals :: leaf (Different.lean 22-27 structure fields; Mathlib instance, no cross-file theorem)
new/data/magnitudes.b4m :: theLiftCountIsEvenInternals :: leaf (Magnitudes.lean 30: grind [D.m_pow])
new/exchange/algebraic-part-defs.b4m :: everyBlockOfTheChainFitsInTheFinalRankInternals :: leaf (Data.card_Y_le: simp [n]; grw [hj]; grind; definitions of Curve/LiveSum only)
new/exchange/triangle-norms.b4m :: theWeightedChainOfATriangleHasInnerProductsTheHeckeValuesInternals :: leaf (inner_weightedChain_eq uses IsTriangle fields and same-file weightedChain_descent)
new/filling/bessel-system.b4m :: theOpenCellConstantIsPositiveHoldsInternals :: leaf (openCellConst_pos, Filling bessel-system)
new/filling/level-bridge.b4m :: theFiniteImageIsInTheBesselLeviSubgroupInternals :: leaf (LevelBridge.lean; Lib and same-file only)
new/filling/level-bridge.b4m :: theMiddleLatticeFormIsUnimodularInternals :: leaf (LevelBridge.lean; Lib and same-file only)
new/filling/level-bridge.b4m :: thePrincipalLevelIsTheUnitaryLevelInternals :: leaf (LevelBridge.lean; Lib and same-file only)
new/filling/level-bridge.b4m :: theTermPositionIsTheConjugateByTheClassBasesInternals :: leaf (LevelBridge.lean; Lib and same-file only)
new/filling/schur-test.b4m :: theEnergyOfASumIsBoundedByTheEnergiesOfTheSummandsInternals :: leaf (SchurTest.lean:34-39 energy_add_le)
new/heights/heights.b4m :: theHeightIsMonotoneInternals :: leaf (Heights.lean HeightLe.mono/mul/pow, no cross-file theorem)
new/heights/heights.b4m :: theHeightOfAPowerIsAtMostThePowerOfTheHeightInternals :: leaf (Heights.lean HeightLe.mono/mul/pow, no cross-file theorem)
new/heights/heights.b4m :: theHeightOfAProductIsAtMostTheSumOfTheHeightsInternals :: leaf (Heights.lean HeightLe.mono/mul/pow, no cross-file theorem)
new/heights/one-determinant.b4m :: aFamilyOfRowsExtendsToABasisByMembersOfASpanningSetInternals :: leaf (Heights.lean HeightLe.mono/mul/pow, no cross-file theorem)
new/heights/one-determinant.b4m :: fewTranslatesOfASpreadFamilyNearlySpanTheTargetInternals :: leaf (Heights.lean HeightLe.mono/mul/pow, no cross-file theorem)
new/heights/one-determinant.b4m :: theDimensionOfASubspaceIsBoundedByTheDyadSumInternals :: leaf (Heights.lean HeightLe.mono/mul/pow, no cross-file theorem)
new/heights/one-determinant.b4m :: theInnerProductOfTranslateSumsIsTheCardinalityTimesTheSumInternals :: leaf (Heights.lean HeightLe.mono/mul/pow, no cross-file theorem)
new/realplace/frame-norm.b4m :: aFrameCombinationIsBoundedByTheNormAndTheFrameVectorsHoldsInternals :: leaf (FrameNorm.lean:25-47)
new/realplace/frame-norm.b4m :: aPointOfSmallSizeHasAUnipotentTranslateOfSmallNormHoldsInternals :: leaf (FrameNorm.lean:25-47)
new/realplace/frame-norm.b4m :: theBesselSizeIsInvariantUnderTheBesselSubgroupInternals :: leaf (FrameNorm.lean:25-47)
new/rows/member-kernels.b4m :: theRowWeightsAreAHarishChandraParameterInternals :: leaf (exists_isHCParam_of_hasGap calls same-file exists_isHCParam_of_le)
new/seesaw/admissible-comb.b4m :: aBilinearMapOfTwoCombinationsIsACombinationOfTheMappedFamiliesInternals :: leaf (AdmissibleComb.lean 18-86; same-file lemmas, Mathlib, TensorChain.pure congruence of Lib.Weil.GaussSum)
new/seesaw/admissible-comb.b4m :: aCombinationOfAFamilyAndOfCombinationsOfItsMembersIsACombinationInternals :: leaf (AdmissibleComb.lean 18-86; same-file lemmas, Mathlib, TensorChain.pure congruence of Lib.Weil.GaussSum)
new/seesaw/admissible-comb.b4m :: aCombinationWhoseMembersAreRootsOfUnityMultiplesOfAnotherFamilyIsACombinationOfItInternals :: leaf (AdmissibleComb.lean 18-86; same-file lemmas, Mathlib, TensorChain.pure congruence of Lib.Weil.GaussSum)
new/seesaw/admissible-comb.b4m :: aFiniteSumOfMembersIsACombinationWhenItsCoefficientsAreIntegralInternals :: leaf (AdmissibleComb.lean 18-86; same-file lemmas, Mathlib, TensorChain.pure congruence of Lib.Weil.GaussSum)
new/seesaw/admissible-comb.b4m :: aLinearMapOfACombinationIsACombinationOfTheMappedFamilyInternals :: leaf (AdmissibleComb.lean 18-86; same-file lemmas, Mathlib, TensorChain.pure congruence of Lib.Weil.GaussSum)
new/seesaw/admissible-comb.b4m :: aPureTensorOfCombinationsIsACombinationOfThePureTensorsInternals :: leaf (AdmissibleComb.lean 18-86; same-file lemmas, Mathlib, TensorChain.pure congruence of Lib.Weil.GaussSum)
new/seesaw/admissible-comb.b4m :: aScaledFamilyCombinationHasTheNormalisedUnitMultipleOfAnAdmissibleCombinationInternals :: leaf (AdmissibleComb.lean 18-86; same-file lemmas, Mathlib, TensorChain.pure congruence of Lib.Weil.GaussSum)
new/seesaw/admissible-comb.b4m :: aSingleMemberOfAFamilyIsACombinationInternals :: leaf (AdmissibleComb.lean 18-86; same-file lemmas, Mathlib, TensorChain.pure congruence of Lib.Weil.GaussSum)
new/seesaw/admissible-comb.b4m :: aUnitMultipleOfACombinationIsACombinationInternals :: leaf (AdmissibleComb.lean 18-86; same-file lemmas, Mathlib, TensorChain.pure congruence of Lib.Weil.GaussSum)

## Wave 5 verdicts

lib/adelic/unitary.b4m :: membershipInALevelIsMembershipOfTheReductionInTheSubgroupInternals :: leaf (CongruenceLevel.lean:123 `by simp [levelOf]`, definition only)
lib/adelic/adele-topology.b4m :: theConjugateOfAnIntegralFiniteAdeleIsIntegralInternals :: leaf (AdeleTopology.lean:161 `simp_all [mem_Ô]`, same-file lemma)
lib/weil/construction.b4m :: theStandardLatticeIsStableUnderScalarMultiplicationByTheIntegralAdelesInternals :: leaf (FiniteVacuum.lean:43 `simp_all [mem_stdLattice]`, same-file lemma)
lib/shimura/integral-model.b4m :: aSubgroupBelowTheLevelOfManyPlacesHasTrivialStabilisersInternals :: expanded (mem_levelOf added)
lib/siegel-weil/one-vector.b4m :: siegelsFormulaGivesTheClassSumOfTheVectorsOfAGivenNormInternals :: expanded (20 antecedents plus isLocallyConstant via lib/general/linear-algebra)
lib/siegel-weil/torus-majorant.b4m :: theGaussSumIntegralIsBoundedByTheIdealZetaInternals :: expanded (volume_Ô, relIndex lemmas added)
lib/adelic/adelic-modulus.b4m :: theGeneralIndexOfAFiniteIdeleEqualsTheInverseOfItsAbsoluteValueInternals :: expanded
lib/weil/dual-pair.b4m :: theThetaOfADatumIsTheSumOfTheThetasOfItsSourceTermsOverTheRationalMatricesInternals :: expanded
lib/galois-rep/base-change.b4m :: theClassSumOfAnOrbitCountIsTheClassCountAtTheStabiliserInternals :: expanded (antecedent theory(class_mean) stated; no stand-in left)
lib/general/number-theory.b4m :: theClassLatticeHasAMeasurableStrictFundamentalDomainOfTheExpectedVolumeInternals :: expanded (three theory(...) antecedents stated; no stand-in left)
lib/general/analysis.b4m :: theRootDiscriminantOfAFieldIsPositiveInternals :: ZpowSum.lean:39 :: Real.rpow_pos_of_pos, discr_ne_zero
lib/general/quad-field.b4m :: everyRationalPrimeLiesUnderAFinitePlaceInternals :: QuadFieldSplitting.lean:15-17 :: Mathlib nonempty_primesOver
lib/discrete-series/bruhat.b4m :: everyFloorGroupElementIsUnitriangularAtTheSameLevelInternals :: FloorGroups.lean:143 :: grind only (leaf, no Mathlib result named)
lib/discrete-series/bruhat.b4m :: everyFloorGroupElementAgreesWithTheIdentityAtTheEarlyIndicesInternals :: FloorGroups.lean:88-92 :: same-dir mem_floorGroup, oppositeIndex_spec; Mathlib congrFun₂
lib/discrete-series/bruhat.b4m :: theBesselSubgroupFactorsAsTheUnipotentGroupTimesTheFloorGroupInternals :: BigCell.lean:184-188 :: same-dir lemmas only (leaf)
lib/general/number-theory.b4m :: entireLVanishesWhereTheLFunctionDoesInternals :: QuadField.lean:29-31 (definition) :: Mathlib LFunctionTrivChar₁ facts
lib/general/groups.b4m :: aCharacterOfAFiniteGroupTakesIntegralValuesInternals :: VirtualCharacters.lean:55-58 :: same-file exists_sum_addChar_zpowers; Mathlib IsIntegral.sum, orderOf_pos
lib/local-gl/green-functions.b4m :: theFunctionTauOfAPolynomialVanishesOutsideItsDegreeInternals :: GreenTau.lean:29 :: aesop (leaf, no Mathlib result named)
lib/local-gl/green-functions.b4m :: theCharacterOfAnIrreducibleMonicLabelIsTheFunctionTauInternals :: GreenTau.lean:16-18 :: Mathlib normalizedFactors_irreducible, Monic.normalize_eq_self
lib/local-gl/green-functions.b4m :: theCuspidalFunctionAtMultiplicationByAGeneratorIsTheSumOfItsValuesOverTheRootsInternals :: UNREAD-complete; CuspidalAtScalars.lean:55-63 uses same-dir moebius_and_greenCuspidal_lsmul, card_GL_eq_prod and Shintani/LabelCharacters mulMu (to check def vs lemma)
new/selmer/level-places-chosen.b4m :: everyElementOfTheBaseFieldIsInTheCyclotomicFieldInternals :: leaf (LevelPlacesChosen.lean algebraMap_mem_cycloField, 2 lines: Subtype.prop)
new/selmer/determinant-bound.b4m :: theObeyingSubmoduleOfTheCrystallineRelationsIsTheIntersectionOfTheLocalOnesInternals :: leaf (DeterminantBound.lean obeying_crysRels, 2 lines: unfolds defs)
new/filling/box-partition.b4m :: theFrameVectorsOfTermsWithTheSameFrameImageDifferByAFrameCombinationInternals :: leaf (BoxPartition.lean 443-448: `ext; simp_all [frameVector, sub_mul]; grind`, definitions only)
new/seesaw/double-lift-value.b4m :: theIntegralOfTheConstantTermsOfAnArrowPairIsAConstantTimesTheIntegralOfTheThetaInternals :: expanded (DoubleLiftValue.lean 64-112 uses ArrowPair.zeroTerm_splitting_tripleWeil [stated now in edge-pair.b4m]; other uses Lib/Weil: theta_arrowProduct, integral_besselMeasure_eq_of_mean, constTermAtT_rat_mul, IsGeneric.unipotent_mul_constTerm)
new/seesaw/edge-pair.b4m :: theFiniteEvaluationOfAPairCommutesWithTheFinitePointsOfTheUnitaryGroupsInternals :: expanded (EdgePair.lean 211-219 uses arrowTensor_finEval and zeroTerm_splitting_tripleWeil [both stated now]; leftInverse_arrowTensor, arrowTensor_map_liftWeilFin Lib/Weil)
new/data/weights.b4m :: theLogOfALiftWeightIsAtMostTheLogOfTheNominalWeightPlusTheInverseOfTheMainScaleInternals :: expanded (Weights.lean 51-55 uses w_le_nominalWeight_add [same file: roundUp_mem_Icc, le_of_hasLogBound] ; antecedents scales + roundUp)
new/data/weil-data-of-e.b4m :: theInfinitePlacesAreInBijectionWithThePlacesDividingThePiInternals :: expanded (WeilDataOfE.lean 40-165 uses: exists_natCast_mem, natCast_mem_iff_dvd, mem_star_place, star_natCast, dvd_differentIdeal_of_mem_sq, cycloConductor_mem_different: all six are antecedents; the remaining uses are same-file lemmas (frob_ext, smul_eq_iff_exists_frobElem_pow, q_eq_pow, ...) and Mathlib/FinPlace API w.charP_quotient, w.exists_q_eq_pow, bijective_frobeniusAlgHom_pow not stated)
new/seesaw/admissible-evaluation.b4m :: theTranslationsOfAConjugatedReindexingAreWeightedByTheConjugatedReindexedWeightsInternals :: expanded (mul_le_one' std-need; mem_Ô Lib need)
new/seesaw/admissible-evaluation.b4m :: theConjugateTransposeOfAnIntegralMatrixCarriesWeightedTranslationsToWeightedTranslationsInternals :: expanded (mulVec_eq_sum, sum_mem, mul_le_one' std-needs; mem_Ô Lib need)
new/seesaw/integral-away.b4m :: aPointIntegralAwayFromTheLevelIsIntegralAboveEveryPrimeCoprimeToItInternals :: expanded (notMem_of_isCoprime_of_mem Lib need)
new/seesaw/integral-away.b4m :: aQuotientDividingAPowerOfTheLevelIsIntegralAwayFromItInternals :: expanded (norm_natCast_eq_one, natCast_mem std-needs)
