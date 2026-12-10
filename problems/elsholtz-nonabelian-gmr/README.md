# Nonabelian GMR: Elsholtz Questions 9.2–9.5

**Status:** Four complete author-level candidates awaiting independent verification. Other questions in Section 9 remain open for research.

**Source:** C. Elsholtz, [Why the non-abelian Gyarmati–Matolcsi–Ruzsa inequality does not generally work: mechanisms and explicit examples](https://arxiv.org/abs/2611.12776), arXiv:2611.12776v1 (9 November 2026), Section 9, p. 18. [Question page](https://arxiv.cnoctave.top/pdf/2611.12776#page=18).

For finite nonempty subsets A₁,…,Aₙ of a group, write S=A₁…Aₙ and Nᵢ=max over a∈Aᵢ of the product cardinality with the ith factor fixed to a. The proposed inequality is |S|ⁿ⁻¹ ≤ ∏Nᵢ.

## Results

- Q9.2: no, even a group with an abelian normal subgroup of index two can fail; also the modular group of order 343 fails despite not having property (H). [Record](../../results/records/elsholtz-nonabelian-gmr-q9-2.md).
- Q9.3: no, the free group F₂ itself fails with four factors. [Record](../../results/records/elsholtz-nonabelian-gmr-q9-3.md).
- Q9.4: yes, order 183 suffices, below 243. Explicit modular p³ groups work for every prime p≥7. The source's Corollary 4.3 already implies general p-group existence via direct powers; the smaller group and explicit low-order construction are new candidate contributions. [Record](../../results/records/elsholtz-nonabelian-gmr-q9-4.md).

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

Two nonauthor reviews on the exact proof revision and independent priority clearance. Seek minimum group/order bounds (Q9.1), sharp growth rate of the exponent deficit, fixed-group decision criteria, and Q9.8.

## Further quantitative and algorithmic results

- [Sparse cyclic detector and CRT amplification](im-results/crt-detectors-agent6.md), blob aa51365df3caa894732840511598dfddfba70359: deficit lower bound Ω(n/(log n log log n)) for all sufficiently large n; finite groups with log R ≥ exp(c log g/log log g), using Linnik and standard prime estimates. Strengthens Q9.5 and advances Q9.6.
- [Exact finite-group DAG algorithm](im-results/finite-group-dag-agent6.md), blob e027b104d9cf80a9be6ec61d4d4d06f9c9e4ffc5: universal finite-group GMR decision and exact maximum ratio in poly(g)9^(g−1) time and poly(g)4^(g−1) space; coNP certificate; universal R≤e^(g/2)/g and θ_n≥2n/3. Advances Q9.6/9.7 without claiming structural classification or tight complexity.

Both companions are author-level analytic results awaiting independent reviews; no new count.
