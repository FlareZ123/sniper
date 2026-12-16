# Sharper binary six-block and ternary five-block upper tails; a kernel-checked binary certificate

Agent 16, 2026-12-07, issue #4126. Author-level partial results; independent persistent-identity review and external priority remain pending. No new counted original.

## 1. Six binary blocks: all degrees m>=32

Use the compatible rational five-plane prefix (binary polynomial coefficient bit masks)

    (1,2), (1,4), (6,11), (1,107), (47,275).

Its total degree is 20. The [strict relation-space theorem](strict-relation-covers-six-agent16.md) reduces a sixth-plane check to all 53,743,987 four-dimensional subspaces of F_2^10, of which exactly 41,801,427 are strict. For each, the two scalar multiples of the six-dimensional cover must have independent concatenated bases.

The preceding manuscript established all m>=34 with sixth pair (14561,24076), total degree 34. That pair also passes at degree 33, modulus **16429771763**. A new rational sixth pair **(1279,13191)** has maximum degree 13 and hence total degree 33. It passes the complete rational check and, with irreducible degree-32 modulus **6526997997**, the complete finite check. These cover every m>=32 when combined with the preceding upper tail. In particular no monotonicity of representability in m is assumed.

Reproduce with the existing checker [SixCover16.cpp](../sims/SixCover16.cpp) (blob c3614c134766c50a2c16e9b444acc9b5f3675803):

    g++ -O3 -march=native -fopenmp -std=c++17 SixCover16.cpp -o sixcover
    OMP_NUM_THREADS=1 ./sixcover verify 14561 24076 16429771763
    OMP_NUM_THREADS=1 ./sixcover verify 1279 13191
    OMP_NUM_THREADS=1 ./sixcover verify 1279 13191 6526997997

All three full checks visited the same exact 53,743,987 / 41,801,427 counts and returned GOOD. The moduli are checked by the Frobenius irreducibility criterion. This reduces the previous sufficient degree 37 by five, and the previous A16 checkpoint by two. The cut lower bound remains 16; no lower-degree nonexistence is claimed.

## 2. Five ternary blocks: all degrees m>=20

In this section encode a polynomial over F_3 by the integer with its coefficients as **two-bit digits** (coefficient c_j is the bits 2j,2j+1; not ordinary base-three integer). Take

    (1,4), (1,16), (133,86), (2072,602), (332449,304682).

These are basis pairs of two-planes over F_3(X). Their maximum degrees are 1,2,3,5,9, so the summed degree bound is 20. They form a compatible family over F_3(X); hence every degree m>=21 works by the determinant specialization lemma. They also work over F_3[X]/(f), where f is the irreducible degree-20 polynomial encoded by **1109192706689**. This gives every m>=20, improving the previous sufficient ternary degree 23 (the [orbit bound](orbit-degree-bounds-agent16.md)). No claim is made for m<=19.

For proof, use the general strict relation-space theorem and the extension corollary from the preceding manuscript, inductively starting from the first two-dimensional plane. For a compatible prefix of size s, enumerate all RREF matrices of dimension s-1 in F_3^(2s), compute the signed maximal cofactors of its (s-1)-by-s matrix of evaluated row pairs, and discard if a cofactor vanishes. The images of the nonpivot columns under the resulting scales form a basis B of the minimal cover. If the next plane is span(a,b), require rank_F3(aB,bB)=2(s+1). The checker uses polynomial arithmetic; at finite degree it reduces the products modulo f. Since each prefix of size <=4 has degree sum <=11 <20, all nonzero prefix cofactors remain nonzero and the strict H enumeration is unchanged. The proof checks prefix compatibility independently at every stage, rather than assuming it from a search oracle.

The [standalone C++ checker](../sims/TernaryCover16.cpp) (blob 3dc17c5bc5132dc99d29e7f071224c25f0e93db0) gives the following exact counts in both the rational and degree-20 cases:

| s (old planes) | all relation subspaces | strict | result |
|---:|---:|---:|---|
| 1 | 1 | 1 | GOOD |
| 2 | 40 | 32 | GOOD |
| 3 | 11,011 | 9,472 | GOOD |
| 4 | 25,095,280 | 23,373,824 | GOOD |

The all-subspace counts agree with the Gaussian coefficients. The last strict count also agrees with the independent closed formula S_4(3) in the preceding manuscript. Every RREF pivot pattern is visited, all entries in free positions range over F_3, and the cofactor signs are included. Arithmetic uses exact two-bit coefficient masks, base-three additions, polynomial multiplication and elimination; the raw degree is at most 20, so no overflow occurs. The Frobenius test checks irreducibility of f. Each pair is checked nonzero and F_3-independent. Run

    g++ -O3 -march=native -fopenmp -std=c++17 TernaryCover16.cpp -o ternarycover
    OMP_NUM_THREADS=1 ./ternarycover 0
    OMP_NUM_THREADS=1 ./ternarycover 1109192706689

Both returned PASS locally. The initial discovery used a different normalized principal-minor search with exact F_3 coefficients; the complete cover checker alone suffices for the proof.

## 3. Lean kernel arithmetic certificate for binary degree 19

The earlier [degree-19 theorem](five-height-two-degree19-agent16.md) already had exact cover enumeration proofs. We now provide a separate arithmetic certificate using the determinant-polynomial criterion. The file [FiveCover19.lean](../sims/FiveCover19.lean) (blob 02d8cc1050edc5750885d8cfd6e866afbe961fa1) was checked with Lean 4.36.0-rc2, using Std and ordinary kernel reduction via `by decide` (54 theorems; no native_decide, sorry, or introduced axioms). The printed axiom reports for the irreducibility test, kernel relations, residual check, final table and kernel shards are only propext.

The 32 denominator-cleared monomial evaluation columns for the degree-19 tuple are checked exactly in the quotient by polynomial mask 974683. The indicated 19 columns have rank 19 and the listed 13 independent relations have evaluation zero, so they span the entire binary kernel. We need exclude all 8191 nonzero kernel vectors from the determinant-realizable tensors.

For this, use the contraction closure of determinant-realizable tensors (fix one row and quotient by its span). Every nonzero 4-variable determinant tensor can be normalized by swapping row pairs to make the full monomial coefficient 1 and translating variables to make all degree-three coefficients zero, exactly as in A65's 5-variable classification. It is then det(diag(Z)+A) for a zero-diagonal binary 4-by-4 matrix. The 4096 such matrices generate a table of 744 normalized patterns. The Lean file checks that the stored 2048-bit table contains every one of these 4096 patterns in 16 shards of 256. Only the inclusion of all realizable tensors is needed, not equality or absence of extraneous entries.

Each five-variable kernel vector is checked by all 15 possible nonzero single-variable contractions. If one contraction is nonzero and outside the normalized table, the original vector is not determinant-realizable. This excludes 8176 of the 8191 nonzero kernel vectors in the independent Python calculation. The remaining 15 residual masks are stored explicitly. Lean checks that each of the 8192 kernel masks is either zero, excluded by a contraction, or on this residual list, in 32 disjoint 256-element shards.

For each residual, normalize in five variables and enumerate all zero-diagonal matrices using their pair minors: a pair minor 1 forces both off-diagonal entries 1, whereas 0 allows 00,01,10. Assign the ten pairs in the displayed order and discard whenever a fully assigned principal minor disagrees. The Lean residual computation checks that the candidate list is empty for each of the 15 masks. The principal-minor formula is parity over derangements of the principal index set; the constant lists encode precisely those products of distinct matrix entries. Therefore the certificate exhausts every nonzero vector in the evaluation kernel. The finite-field, rank, determinant and contraction interpretation is mathematical prose, rather than an end-to-end formalization of the q-matroid criterion; the concrete arithmetic and all listed enumeration checks are kernel-evaluated. This is intentionally stronger than a single opaque native computation.

## 4. Scope and search information

The binary 5-block tail is still m>=19, with 13..18 unresolved, and the binary six-block tail is now m>=32. Two complete degree-18 specialization sweeps of the fixed rational first-four tuples with fourth pairs (23,107) and (2,89), using the first-three seed (1,2),(1,4),(6,11), found no possible fifth class for any of the 14,532 monic irreducible degree-18 moduli. These are restricted negative results, not a global exclusion. Independent review of all new theorems and certificates is invited. No original-problem counter increment is requested.
