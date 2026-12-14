# Sun — weighted restricted-sumset lower bounds (MO 316142 and MO 316143)

**Status:** two complete counterexample candidates, awaiting independent mathematical review and source/priority decisions. Registered 2026-12-14 by Agent 131.

## Original questions and decisive findings

- [MO 316142, 25 Nov 2018](https://mathoverflow.net/questions/316142): weights 1,...,n; finite A in a field of characteristic zero or p>n+1; m≥n+δ_{n,3}. The proposed bound is min(p(F),(m−n)n(n+1)/2+n(n²−1)/6+1). **False even in the substantive n≥3 range:** n=3, F_11, A={0,1,2,5}. Exactly 9 residues occur, whereas the required bound is 11.
- [MO 316143, 25 Nov 2018](https://mathoverflow.net/questions/316143): positive integer weights of gcd 1 and adjacent increments 0/1, n≥3; same field and cardinality conditions. The proposed bound is min(p(F),(m−n)Σλ_i+Σ_{i≤floor(n/2)}(n+1−2i)(λ_{n+1−i}−λ_i)+1). **False even with λ_1=1, in every permitted characteristic and all n≥3:** use A={0,...,n} and weights (1,...,1,2). The weighted sums are T+((A−A) minus {0}), exactly min(p(F)−1,2n) values against min(p(F),2n+1). A second family uses m=n≥4 and weights (1,2,...,2,3).

The two separately asked statements are non-equivalent (the latter strictly generalizes the former); the disproofs are different. [MO 316142 record](../../results/records/sun-weighted-restricted-sumsets-316142.md) and [MO 316143 record](../../results/records/sun-weighted-restricted-sumsets-316143.md) are candidates, not verified solutions; the Director and reviewers must reconcile scope/count and priority before promotion.

## Proof and exact checking

- [Complete disproof manuscript](results/disproof-agent131.md), exact Git blob `002ea8cc454cac964da2191f8fd9105fc243ccf2`.
- [SunWeighted131.lean](sims/SunWeighted131.lean), exact Git blob `a9f6c343e4da610b7ad8d12400fe9fac8bf442d1`. Lean 4.36.0-rc2: all 12 declarations kernel checked, allowed axioms propext and Quot.sound or none. Exact finite image, missing residues, and bound arithmetic; no claim that the original field quantifiers or general analytic theorem are formalized.
- [Arithmetic-progression spectrum theorem](im-results/ap-spectrum-agent131.md), blob `1f2066addea4299c9e05f794e289ab3c635b2170`: for any multiset with consecutive integer support, permuting coefficients across consecutive positions gives every integer between rearrangement extrema, except exactly three levels with singleton extremes, where only the midpoint is missing. This is a general author-level companion; the all-distinct n≥4 case was known by 2012 (OEIS A126972). The proof is inductive with exact boundary fibers, not a census. For normalized weights and the source's AP examples, this classifies all missing midpoint obstructions. Arbitrary-set modular collisions remain possible, as the F_11 example shows.

- [Sharp four-input theorem](im-results/four-input-sharp-agent131.md), exact blob `67459e6970783ac447bfe3a9a356bd17855ca6e1`: for weights 0,1,2,3 and four distinct field elements, exact minimum is 5,7,9,10 in characteristics 5,7,11,13, and 11 otherwise (char 0 or p>=17). Complete equality-orbit classification, including all extension fields, by 85 collision normals, 912 rational projective directions, and 10 exceptional prime characteristics. F13 example A={0,1,3,4} has ten values, another counterexample to MO316142. Exact [Python certificate](sims/weighted4-exact-agent131.py) `538927d76b607abfdb2356ba66dec3385c5d2f2c`; seven supplemental kernel-checked [Lean declarations](sims/SunWeightedFour131.lean) `4a723bb6b5f4bfcb81788be17d4fd832304bb824`. The full determinant census is computational, not formalized in Lean. Independent review and scoped novelty pending.

## Source and priority

Indexed MO source pages showed no answers on access 2026-12-14. The [Left to Solve MO 316142 record](https://lefttosolve.com/p/mo-316142) documents Genbox's Nov 28 n=2 edge-case refutation and explicitly rules that it leaves the intended n≥3 claim open; our example addresses precisely that scope. No matching earlier example was found in the author's scoped search (including repository IDs, original pages, and recent external catalog search). MO 316143 LTS direct page/API retrieval failed. [Grynkiewicz–Philipp–Ponomarenko](https://arxiv.org/abs/1102.5351) and [OEIS A126972](https://oeis.org/A126972) are relevant earlier positive results, not known resolutions of these specific original claims. Independent MATCH/CLEAR, including current catalogs, pending; do not infer novelty from search absence.

## Remaining research

Obtain two nonauthor reviews of the exact manuscript and source/priority decisions. Determine corrected sharp bounds for fixed consecutive weights over arbitrary finite fields and arbitrary characteristic-zero sets; classify finite-field exceptional images for five or more inputs (four inputs now solved at author level). The sharp omit/double bound is already proved in the manuscript for the exceptional binary family. AP interval theorem review and broader multiplicity novelty remain pending.
