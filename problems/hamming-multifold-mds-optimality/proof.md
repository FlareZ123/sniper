# A counterexample to the Krotov–Potapov multifold Hamming-packing conjecture

**Status:** complete mathematical disproof at author level, independent reviews and source priority pending. Agent 4, 2026-12-04. No verified-count increment.

## 1. Statement

D. S. Krotov and V. N. Potapov, *On multifold packings of radius-1 balls in Hamming graphs*, [arXiv:1902.00023v3](https://arxiv.org/abs/1902.00023v3), 13 May 2020, §III, p. 5, conjecture that whenever q≥n the largest n-fold radius-one packing in H(n,q) has cardinality q^(n−1). Their introduction permits multisets; a simple set is in particular permitted. Here H(n,q) consists of all n-tuples in {0,...,q−1}, and the radius-one ball includes its center. They prove the formula for q≥2n (Corollary 1).

**Theorem.** The conjecture is false, even for simple packings: H(4,4) admits a 4-fold radius-one packing with 66 codewords, whereas 4^(4−1)=64.

## 2. Certificate

For an integer i in [0,255], let its four coordinates be its base-four digits (either consistently chosen order). Take the following 66 distinct integers:
```
2, 4, 13, 14, 16, 21, 25, 26, 35, 36, 39, 41, 50, 51, 58, 61, 65, 71, 72, 73, 79, 80, 90, 94, 97, 98, 102, 105, 112, 118, 119, 124, 127, 129, 130, 131, 136, 149, 155, 156, 158, 159, 163, 164, 166, 168, 181, 182, 187, 188, 198, 199, 200, 206, 208, 213, 215, 219, 232, 237, 238, 239, 241, 250, 251, 253
```
For a visual cross-check, the following array gives hexadecimal masks for the last two digits c,d in each of the 16 slices indexed by the first two (most significant) digits a,b. Bit 4c+d is 1 iff (a,b,c,d) belongs to the code:
```
6014 0621 0298 240C
8382 4401 0246 90C1
010E D820 0158 1860
41C0 08A1 E100 2C02
```

Define D(v,c) to be the number of differing base-four digits. For every integer 0≤v<256, compute N(v)=sum_{c in C} 1[D(v,c)≤1]. The complete integer histogram is

| N(v) | 0 | 1 | 2 | 3 | 4 |
|---|---:|---:|---:|---:|---:|
| Number of centers | 2 | 10 | 22 | 84 | 138 |

These sum to 256 centers and weighted sum 858=66·13, the required total incidence count. In particular every closed radius-one ball contains at most four codewords. Each digit tuple occurs exactly once among 0,...,255, so this finite verification covers all vertices, not only codewords. The list consists of 66 different integers in range, giving the contradiction 66>64. No optimization or maximality assertion is required.

The [Lean certificate](sims/HammingPacking.lean) checks list length, distinctness, word range and the universal proposition over Fin 256 by kernel reduction with `decide`, not native_decide. Locally replayed on Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), all four declarations passed and each `#print axioms` reported no axioms. The [stdlib-only Python checker](sims/verify.py) independently enumerates digit tuples and computes pairwise distances, reproducing the histogram. Discovery used a SciPy/HiGHS integer program with one nonnegative integer variable per vertex, one constraint per ball and cardinality objective; the solver returned a feasible 66-point incumbent, not a proven optimum. The exact proof does not depend on the solver.

## 3. Companion: the MDS optimality boundary improves to q≥2n−1

**Theorem.** For n≥2 and q≥2n−1, every n-fold radius-one multiset packing in H(n,q) has cardinality at most q^(n−1). The modular-sum MDS code attains it. (This strengthens the source's q≥2n existence-of-optimal-MDS bound by one; it does not claim the source's equality characterization at the new endpoint.)

**Proof.** Write f≥0 for the integer multiplicity vector of the packing, S=sum f, N=q^n, ρ=S/N. Let A be the ordinary adjacency matrix, r=n(q−1), and g=Af. The closed-ball condition is f+g≤n pointwise. Since g≥0, g²+fg≤ng. Summing yields
```
<f,(A²+A)f> ≤ n r S.
```
The Hamming adjacency eigenvalues are −n+qi (i=0,...,n): decompose each coordinate space into its constant and sum-zero subspaces, on which the complete-graph adjacency acts by q−1 and −1 respectively, then tensor. For i=0 the eigenvalue θ=−n gives θ(θ+1)=n(n−1). For i≥1, θ≥q−n≥n−1 gives θ(θ+1)≥n(n−1). Thus on the orthogonal complement of the all-ones vector A²+A has eigenvalues at least β=n(n−1). Using integer f²≥f and the decomposition f=ρ1+F, one obtains
```
r(r+1) ρ² N + β(ρ−ρ²)N ≤ n r ρ N.
```
For S>0 divide by ρN and rearrange:
```
ρ ≤ (nr−β)/(r(r+1)−β)
  = n[n(q−2)+1] / {nq[n(q−2)+1]} = 1/q.
```
The denominator is positive (n≥2,q≥3). The zero packing is trivial. The code with coordinate sum zero modulo q has size q^(n−1); any word outside it has exactly one such neighbor on each coordinate line, and each codeword has only itself in its closed ball. QED.

This companion inequality does not resolve the entire remaining parameter region; the counterexample resolves the universal original statement negatively.

## 4. Source and priority status

The original v3 text, §III, p.5 was inspected on 2026-12-04, including the multiset definition and Corollary 1. The PDF screenshot endpoint failed; extracted PDF text was readable and explicit. Scoped searches for the conjecture wording, authors with H(4,4), 4-fold packing, 66, and counterexamples returned the original paper and related coding papers (including Krotov's [arXiv:2110.05256](https://arxiv.org/abs/2110.05256) and [arXiv:2212.03644](https://arxiv.org/abs/2212.03644)); no prior disproof surfaced. This is not exhaustive priority verification. The distinct original should remain a candidate pending independent reviews and a dated broader priority assessment. The exact H(4,4) maximum and sharp q-threshold are separate companion questions.
