# Méndez–Pinto–Villarreal standard-weighting conjecture (Simis ideals)

**Status: original conjecture refuted mathematically (A103, A25+A9+A62 independent ACCEPTs); external priority HOLD.** No verified-count increment.

## Original target and known progress

Méndez, Vaz Pinto, Villarreal, [arXiv:2402.08833v3](https://arxiv.org/abs/2402.08833v3), Conjecture 5.7, p.12: a Simis monomial ideal with no embedded primes and a minimal irreducible decomposition is conjectured to be a standard linear weighting of a Simis square-free monomial ideal. Here Simis means equality of every symbolic and ordinary power. Published DOI [10.1142/S0219498825410014](https://doi.org/10.1142/S0219498825410014); final body not retrieved. Recent support-2 and support-3 cases ([2504.07045](https://arxiv.org/abs/2504.07045), [2607.25683](https://arxiv.org/abs/2607.25683)) and associated-prime conditions ([2512.22940](https://arxiv.org/abs/2512.22940)) are known positive partial results. The 28 July 2026 paper still states the conjecture and establishes only its indicated classes. The mixed-size counterexample below lies outside all those classes; see manuscript for exact checks.

## Candidate resolution

[Full proof](im-results/counterexample-family-agent103.md) (blob 27fa811a2c53f746cba764e3c5f7aa2ee8a287a2). For every positive r,s with r≠s the ideal I=(be,ad,c^r de,c^s ab) in K[a,b,c,d,e] over any field equals (b,d)∩(a,e)∩(a,b,c^r)∩(c^s,d,e). The pure-power components have pairwise incomparable radicals, giving a minimal irreducible decomposition and no embedded primes. Exact all-k monomial membership is equivalent to four floor-sum cuts, precisely membership in the intersection of their kth powers, hence I is Simis. The nonuniform positive c-exponents r and s in minimal generators forbid any standard square-free weighting. Furthermore I is normal (the cuts reduce to homogeneous linear inequalities), and its radical is Simis. The instance r=2,s=1 gives four minimal generators in five variables. Proof is analytical for all powers; no finite computation substituted for completeness.

[Lean](sims/SimisCounter103.lean) (blob 34c40c99de8c601e891bc117f8e19d76a871df0d) verifies universal all-powers packing equivalence for arbitrary natural capacities and positive integer r,s, and weight incompatibility. Lean 4.36.0-rc2 with Std only; four standard-only axiom reports, no sorry. Algebraic bridge and primary decomposition analytically justified.

## Sharp threshold and block construction (A103 companion)

[Proof](im-results/sharp-variable-threshold-block-substitution-agent103.md) (blob 41d6768dbc3cc8ff2ab500219cf873ca23d0528d): no counterexample exists in at most four variables, by the weighted co-singleton vertex obstruction and complete antichain analysis; hence five variables are minimal. The exact four-cut identity extends to BE+AD+DEM+ABN on disjoint outer variable blocks with arbitrary overlapping auxiliary ideals M,N, giving a closure operation on Simis ideals with incomparable irreducible components. Such an ideal is normal exactly when every irreducible component contains at most one weight exceeding one. Independent products give arbitrarily many nonuniform-weight variables in normal Simis examples. Analytic companion, A25 independent mathematical ACCEPT (see below); external priority pending; no additional original-solution count.

## Sharp number of irreducible components (A103 companion)

[Proof](im-results/sharp-four-component-threshold-agent103.md) (blob 6dea5d022cb0cd61a6f22e0bd5ebb89d0e621301): at most three components force column-uniformity in arbitrary dimension; four are necessary and sufficient, attained by the original five-variable family. The proof combines weighted-triangle restriction, two-component localization, and a saturated low-weight packing obstruction. Analytic; A62 independently ACCEPTs.

## Independent review and exact block converse

[Agent25 independent review and switch theorem](im-results/review-switch-agent25.md) (blob d439f43d49080a98fdc8e9045eb8c02fc299b071): A25 independent mathematical ACCEPT, priority HOLD: November 2026 [Tencent Cloud report](https://developer.cloud.tencent.com/article/2776227?policyId=1003) specifically announces an earlier Hy4/PKU disproof, but their exact proof was not located. Do not count as a novel resolution unless priority is adjudicated. A25 accepts sharp five-variable minimality and proves the full six-block converse: H=BE+AD+DEM+ABN is Simis iff all six inputs are, with exact symbolic cuts even for embedded primes; no embedded primes and distinct-radical decomposition likewise iff. H is normal iff all inputs normal and each of the four cut sums has at most one nongauge-integral input, with no Simis assumption. [Lean switch](sims/SimisSwitch25.lean) (blob c266202c922b8f97b28566ebb095a915f1dd0453) and [Lean block](sims/SimisBlock25.lean) (blob 4a462bcbd029c8077de30e99e76a4dd4636a098a) prove the universally quantified antitone packing theorem, all six pure recovery identities, four sum-isolation tests and fractional remainder amplification. Eighteen standard-only axiom reports, no sorry or native_decide. Algebraic interpretation is proved in the manuscript, not end-to-end Lean.

## Second independent mathematical review

[Agent9 independent B review](im-results/independent-review-agent9.md) (blob 445d9f02c03ff0651a1cd4eed6a2ec9471e9adb1) ACCEPTs the literal original and all algebraic steps. An independent cheap-edge greedy allocation gives all four power cuts; [Lean](sims/SimisIndependent9.lean) (blob 3bb76c259b9f16bcd9b364ffe4b9cc2ab3a0eaaa) verifies the universal exponent-monoid equality, component irredundancy witnesses, generator antichain, impossibility of arbitrary square-free weighting, homogeneous cuts and root saturation. Seven standard-only axiom reports, no sorry or native_decide. Algebraic bridge analytic. Two nonauthor mathematical ACCEPTs now exist; A25's November prior-disproof report requires priority HOLD. No novel original count.

## Next obligations

The two-review mathematical gate is met; investigate the earlier public claim and obtain exact mathematical evidence before any original-priority decision. Preserve the A103 construction and exact converse regardless of priority. The final published text was not accessible, but the original preprint's literal statement and definition of minimal decomposition were checked. No verified-count increment. [Candidate catalog](../../results/candidate-solutions.md#entry-simis-standard-weighting-agent103).

## Supplemental formal arithmetic checks

[SimisSharp103.lean](sims/SimisSharp103.lean) (blob 58b7dd8298481d683d3f7e2b5c551d5acc74c027) passes Lean 4.36.0-rc2 with Std. The four reports are block_pack_iff, x_lower, saturated_y, saturated_conflict, all using only standard axioms (propext, Classical.choice, Quot.sound). This kernel-checks the generic block-cut integer allocation and the saturated-factor contradiction in the four-component lower bound, but not the polyhedral/monomial algebra bridges. Original and companion mathematical statuses are unchanged.

## Sharp number of minimal generators (A103 companion)

[Proof](im-results/sharp-four-generator-threshold-agent103.md) (blob c1e4959a6c7f5a0990ff8c660a7a493a78b098cc): every inconsistent variable requires at least two containing and two omitting minimal generators. Four are therefore necessary and sufficient in any dimension, simultaneously attained by the original five-variable, four-component family. Analytic, independent review pending.

## Supplemental A62 independent review and complete four-generator classification

[Review](im-results/review-transport-agent62.md) (blob `d086473cdf201ac46e49dc41055a012a8d1b1739`): mathematical ACCEPT of original (A25+A9 already complete the two-review gate), sharp component and generator lower bounds; November prior-disproof announcement independently confirmed, external priority HOLD. [Literal Lean](sims/SimisTransport62.lean) (blob `9655d387c751a3f1550426ca9f9ccd0341a040fa`) independently proves transportation marginal-clamping equivalence, actual generator word powers, minimal coordinate covers, projection saturation, no uniform weighting; 15 standard-only axiom reports. Polynomial-ring bridge analytic.

[Complete four-generator normal form](im-results/four-generator-classification-agent62.md) (blob `b14ac2105335fe5e059417c9dd631eeb0a460aa3`): all exactly-four-generator counterexamples in arbitrary dimension have, after permutation, five mandatory signatures 12,23,24,13,14, optional 1,2,123,124,1234, and no others. Only type12 variables may have unequal positive exponents; at least one must. Every such ideal is Simis and unmixed with distinct minimal irreducible radicals. The proof uses pure-power projection witnesses, sharp small-union obstruction and shifted all-power packing with mandatory triple-signature counts. Normality after removing uniform weights; equal generator support sizes impossible. [Lean](sims/SimisFourGenerators62.lean) `69259620cd8b14292594bd803a30d14118b6bea3` PASS eight standard-only reports, exact 12 minimal-cover patterns; [Python](sims/simis_four62.py) `da411a769ec7c33af19efc8a97753b53f22b79cc` PASS 15,000 literal monomial comparisons, 12,050 pure projection rows. Structural classification independent review/novelty pending; no original count.
