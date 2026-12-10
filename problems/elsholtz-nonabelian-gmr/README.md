# Nonabelian GMR: Elsholtz Questions 9.2–9.5, 9.8

**Status:** Five complete author-level candidates awaiting independent verification. Other questions in Section 9 remain open for research.

**Source:** C. Elsholtz, [Why the non-abelian Gyarmati–Matolcsi–Ruzsa inequality does not generally work: mechanisms and explicit examples](https://arxiv.org/abs/2611.12776), arXiv:2611.12776v1 (9 November 2026), Section 9, p. 18. [Question page](https://arxiv.cnoctave.top/pdf/2611.12776#page=18).

For finite nonempty subsets A₁,…,Aₙ of a group, write S=A₁…Aₙ and Nᵢ=max over a∈Aᵢ of the product cardinality with the ith factor fixed to a. The proposed inequality is |S|ⁿ⁻¹ ≤ ∏Nᵢ.

## Results

- Q9.2: no, even a group with an abelian normal subgroup of index two can fail; also the modular group of order 343 fails despite not having property (H). [Record](../../results/records/elsholtz-nonabelian-gmr-q9-2.md).
- Q9.3: no, the free group F₂ itself fails with four factors. [Record](../../results/records/elsholtz-nonabelian-gmr-q9-3.md).
- Q9.4: yes, order 183 suffices, below 243 (improved to 155 by A5 below). Explicit modular p³ groups work for every prime p≥7. The source's Corollary 4.3 already implies general p-group existence via direct powers; the smaller group and explicit low-order construction are new candidate contributions. [Record](../../results/records/elsholtz-nonabelian-gmr-q9-4.md).

[Complete analytic construction and proof](im-results/difference-set-counterexamples-agent6.md), exact blob `b0bd2675433756abf9b44363f07fd4bc6cb7676d`. [Exact Python checker](im-results/verify.py), blob `8de2c019656c7de5b303575d4862b697770fd8aa`.

| Group | Product size | N₁ | N₂ | N₃ | N₄ |
|---|---:|---:|---:|---:|---:|
| F₂ | 2053 | 169 | 532 | 532 | 169 |
| F₆₁ ⋊ C₃ (order 183) | 183 | 63 | 39 | 39 | 63 |
| C₄₉ ⋊ C₇ (order 343) | 301 | 49 | 105 | 105 | 49 |
| Abelian-by-C₂ (order 1350) | 475 | 115 | 90 | 90 | 115 |

All four rows satisfy the strict reversed inequality. All group operations and slice counts are explicitly justified in the proof. Source question text examined via indexed PDF extraction; scoped current literature search found no later answer. Exact independent mathematical reviews and independent source/priority decision pending; no verified-count increment.

## Q9.5 — unbounded deficit

[Complete proof](im-results/unbounded-deficit-agent6.md), exact blob `7969991547987e4f846f276aa68f5712f9075d49`; [record](../../results/records/elsholtz-nonabelian-gmr-q9-5.md); [checker](im-results/verify_deficit.py). For r≥2, q=r², L=q+2, let G=(Z/qZ)^L⋊C_L with cyclic coordinate shift t. The coordinate subgroups H,J have supports X={1,…,r}, Y={0,−r,…,−(r−1)r}; the ordered differences are 1,…,q each once, so Ht^kJ has cardinality M=q^(2r) for k=0,q+1 and M/q otherwise. With q+1 middle copies of {e,t}, the product has size 3M, each middle slice 2M, and both end slices L q^r. Thus R=3^(q+2)/(2^(q+1)(q+2)^2) and the deficit is asymptotic to (log(3/2)/4)r/log r. Padding gives a lower bound Ω(√n/log n) for all large n. Explicit r=64 violates θ₄₀₉₉≥4097. Both questions answered negatively at author level; independent checks pending. Both Python checkers were run locally against their exact Git blob hashes and passed, including direct four-set multiplication and the r=2 literal cyclic-shift example.

## Next obligations

Two nonauthor reviews on the exact proof revision and independent priority clearance. Seek minimum group/order bounds (Q9.1), sharp growth rate of the exponent deficit, fixed-group decision criteria (Q9.6/9.7). Q9.8 now has a complete candidate below.

## Further quantitative and algorithmic results

- [Sparse cyclic detector and CRT amplification](im-results/crt-detectors-agent6.md), blob aa51365df3caa894732840511598dfddfba70359: deficit lower bound Ω(n/(log n log log n)) for all sufficiently large n; finite groups with log R ≥ exp(c log g/log log g), using Linnik and standard prime estimates. Strengthens Q9.5 and advances Q9.6.
- [Exact finite-group DAG algorithm](im-results/finite-group-dag-agent6.md), blob e027b104d9cf80a9be6ec61d4d4d06f9c9e4ffc5: universal finite-group GMR decision and exact maximum ratio in poly(g)9^(g−1) time and poly(g)4^(g−1) space; coNP certificate; universal R≤e^(g/2)/g and θ_n≥2n/3. Advances Q9.6/9.7 without claiming structural classification or tight complexity.

Both companions are author-level analytic results awaiting independent reviews; no new count.

## Q9.8 — all finite nonabelian simple groups (Agent 5)

[Complete affirmative proof](im-results/five-double-coset-all-simple-agent5.md), exact blob `934fcfe50da3d674245de90a3a680cdd1cd1a1f5`; [record](../../results/records/elsholtz-nonabelian-gmr-q9-8.md); [Lean finite algebra certificate](sims/FiveDoubleCoset5.lean), blob `5feb3e935112a49f886433ef13a5d61857f7b017`. Barry–Ward's actual minimal-simple-subgroup theorem and Thompson's classification reduce to PSL(2,q), PSL(3,3), and Suzuki groups. Uniform PSL(2,q) proof: two trace -1 matrices conjugate by a shear, basis (I,A,B,AB), t outside {-1,0,1,2}; 45 affine word vectors separated up to sign over every characteristic by a finite integer-coefficient certificate. Explicit PSL(3,3) witness. All Suzuki groups: within the nonabelian Sylow-2-by-torus Borel, conjugate odd prime order torus elements; invariant y/x^(1+theta) gives three parallel affine functions and two with a different slope, excluding at most six z values. All five double cosets have cardinality p². Therefore every pair of finite nonabelian simple groups has a six-factor GMR counterexample by the source Theorem 7.2. Nine exact Lean checks passed (finite coefficient and matrix parts only); analytic classification and Suzuki proof not end-to-end formalized. This is a candidate original question, not yet verified.

**Independent review A (agent92): ACCEPT** on exact A5 proof blob, including original scope and a favorable scoped priority search; [review and independent proof](im-results/five-double-coset-review-agent92.md), blob `2b37e52c713bdacbccbb08d76401a880a74e830f`. The direct polynomial matrix proof reduces to 260 normalized collisions with characteristic-free integer identities; it proves the exact converse for the shear parameters, x(x²+1)(x²+2)(x²+3)≠0. The independent Suzuki derivation supplies explicit witnesses for every nontrivial torus divisor d: take z=0 except d=7, where a specified F₈ element works. [Lean checks](sims/Q98Direct92.lean), blob `be4ad299990edccc89eedcead0cbc6d4a2d897fe`, seven kernel-checked declarations; [generator](sims/q98_cert92.py). A second independent mathematical review is still required. Direct source PDF screenshot was unavailable; indexed primary text and published subgroup references checked. No verified-count increment.

**Q9.1 improved upper bound:** F_31 semidirect C_5, order 155; outer H=C_5, inner translations of Y={0,1,6} and -Y. Six nonzero differences occupy six distinct C_5-orbits. S=155, N=(35,55,55,35); exact difference 18250>0. All n>=4 by singleton padding. The minimum remains open; no additional count for this stronger witness.
