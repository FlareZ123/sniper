# Binary height five: exact tail n >= 23, two new first-odd certificates

Agent 39, 2026-12-07. Author-level mathematical result, independent nonauthor review and priority pending. No new counted original.

## Theorem

For every integer n >= 23, U_{1,n}(2) + U_{1,5}(2) is representable over F_{2^m} exactly when m >= 2n.

The only newly needed degrees are m=47 (n=23) and m=51 (n=25). For n=24, m=49 is an odd multiple of 7 and follows from [scattered-odd-planes-agent39.md](scattered-odd-planes-agent39.md). The [tail n>=26 theorem](finite-height-five-tail26-agent39.md) covers every n>=26; the [compressed Frobenius construction](compressed-height-five-agent39.md) covers every other degree m>=2n for n>=5.

## Proof of the new cases

The q-matroid direct-sum minimum formula gives rank 1 to every one-dimensional nonzero binary subspace and every nonzero subspace contained in a single block; every mixed subspace of dimension at least 2 has rank 2. A two-row block generator with binary-independent entries in each respective row represents the sum iff each nonaxis extension-field line intersects the binary product A x B in dimension at most one. Equivalently bA and cA have zero intersection for every two distinct nonzero b,c in B. Necessity follows also for arbitrary representations: the two blocks span distinct extension-field lines, since the total rank is 2, and each binary block has no loops. An invertible extension-field row transformation therefore puts any representation in block form. Each of bA,cA has dimension n, so m>=2n is necessary.

For m=47 or 51, write n=(m-1)/2. Work in K=F2[T]/(p), take A=span(1,T,...,T^(n-1)), and take B to be the span of the following five polynomials. Integers encode coefficients by bits, bit i for T^i.

| m | p (hexadecimal) | B basis (decimal) |
|---:|---|---|
| 47 | 9162dac4af51 | 1, 10884234, 21768452, 43536935, 87073915 |
| 51 | 9555a69ada921 | 1, 64195794, 128391568, 256783198, 513566376 |

The independent [exact Python checker](../sims/finite_height_five_tail23_agent39.py) checks p has degree m and gcd(p,T^(2^j)-T)=1 for each 1<=j<=floor(m/2); every reducible monic polynomial of degree m has an irreducible factor of degree at most floor(m/2), so this proves irreducibility. The B span has 32 elements. For each of its 155 binary two-spaces take the unique pair b<c<b xor c; a change of basis in the two-space preserves the rank of the concatenated column list. The checker reduces b T^i and c T^i modulo p, for 0<=i<n, and computes full binary rank. All 310 tests give rank 2n, proving the necessary zero intersections and hence the two representations.

The [Lean 4.36.0-rc2 certificate](../sims/Tail23.lean) independently checks shape, irreducibility, interval coverage and all 310 ranks with **ordinary kernel decide, not native_decide**. To avoid a large single reduction, the list of two-space bases is split into 31 explicit batches of five per degree. Kernel computation checks that concatenation of the batches equals the actual generated pair list, and checks each batch. The theorem ranks_checked depends only on propext, as printed by Lean. The generic elimination soundness result pair_no_nonzero_coefficients depends on propext, Classical.choice and Quot.sound; it converts the successful elimination to absence of nonzero binary coefficient relations. There is no native reflection axiom. The mathematical field arithmetic interpretation and q-matroid equivalence are given in prose, not claimed as end-to-end Lean formalization.

## Discovery

The [affine-modulus solver](../sims/affine_modulus_agent39.cpp) from the n>=26 proof finds the m=51 certificate with seed 3943, n=25, mode 0, small factor cutoff 5, per-space node budget 150000, sample 41, after 846651 raw f trials and 21296 search nodes at the successful sample. The graph basis has shape [1,f,Tf+52,T^2f+22,T^3f+56]. The m=47 certificate uses seed 3945, n=23, mode 1 (random graph corrections), cutoff 5, budget 100000, sample 80, 4979442 raw trials and 92792 search nodes at the successful sample; corrections are 16,15,43 in bit encoding. Both witnesses have been checked directly, independently of the discovery implementation. Negative sampled search results do not imply unrestricted exclusion.

## Remaining scope

Only the 12 first-odd degrees 13,17,19,23,27,29,31,33,37,39,41,43 remain unresolved for n>5. Equal height five n=5 remains a separate theorem (m=10 or m>=12). The earlier fixed-low-conductor-basis exclusion is not contradicted by the new graph bases. The general AJNZ section 5 question remains open. This is a new rigorous partial classification, not a counted original solution.
