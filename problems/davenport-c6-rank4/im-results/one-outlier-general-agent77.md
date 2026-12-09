# One exceptional position: general marked multiplicity search (A77, 2026-12-09)

This extends [the three-pure-high search](one-outlier-three-high-agent77.md), without repeating its completed marked orbits. This is a partial result for family B at p=5, not a resolution of D(C10^4).

## Normalization and coverage

Write the original 38-position binary multiplicities as 2m_g+1 for the twelve types g=4,...,15, with sum m_g=13. All labels in type g are y_g except for one exceptional position z in type t, distinct from y_t. Then m_t>=1. Every majority label is nonzero and the singleton-triple top-product identities of the previous manuscript imply m_g<=3, also for t: a minimum selection containing t can be made entirely from the majority, since 2m_t>=m_t+1. Deleting the exceptional position leaves a zero-sum-free 37-position prefix; conversely a prefix that can be completed must pass all the necessary tests and the forced label z is the negative of its sum.

Call a type pure-high if its majority count n_g=2m_g+1-[g=t] is at least five. A pure-high type contains a five-position block of binary sum g and odd sum zero. Dependence of these binary types gives a forbidden proper zero-sum, and four independent pure-high types give at least 18 binary-zero quotient blocks (the packing argument of A31 and the earlier manuscript). Hence there are at most three independent pure highs. Their odd labels are independent by the pure-high independence lemma in the previous manuscript; for at most two this is immediate from the top-product capacity. All active majority labels span four dimensions since the degree-13 product is nonzero. Normalize the pure highs first as basis vectors, then greedily complete the basis using the active types, with a marked m_t=2 type first among the remaining types. Such a marked type has four majority positions and need not be independent of the pure highs. The search explicitly covers the dependent branch as well. Every skipped earlier type has zero coordinates along later basis vectors. This is a basis normalization, not an independence assumption for the marked type.

The binary stabilizer of the omitted 2-plane has 576 elements, acts transitively on the 12 types, and its mark-4 stabilizer has 48 elements. Enumerate the tails of m with entries 0..3 and sum 13-m_4, remove dependent/four-pure-high configurations, omit the three-pure-high cases with m_4=1,3 already covered by the preceding search, and quotient by that stabilizer. The same binary quotient packing test uses the *original* multiplicities, even at the mark: only pure majority five-blocks are removed, and the remaining binary-zero blocks are independent of their odd labels. Of 2457 orbits before packing, 271 are rejected, leaving 2186 new orbits: 255 at m_4=1, 1868 at m_4=2, 63 at m_4=3.

## Exact computation

The generalized program preserves the previous 68 ordinary top-class constraints and incremental zero-sum-free prefix domains. The only new nonbasis count is four (marked m=2), covered by testing all r=1,2,3,4 in the group-domain intersection; polynomial multiplication and residual degree use m_g, not the number of active labels. Basis count boxes are injective: any equality of two normalized sums requires count differences multiples of five, hence only pure highs can contribute, and their binary independence excludes equality. All finite field computations are exact integers. No reducible-cubic or rank-three classification is needed by this version.

Fully completed profiles with m_t=2:

| Pure-high multiplicities m_g | Marked orbits | Normalized bases | Active completions | Complete terminals |
|---|---:|---:|---:|---:|
| 3,3,3 | 72 | 72 | 21677 | 0 |
| 3,3,2 | 433 | 709 | 20579 | 0 |
| 3,2,2 | 670 | 1376 | 0 | 0 |
| 2,2,2 | 217 | 651 | 0 | 0 |
| Total | 1392 | 2808 | 42256 | 0 |

All active completions pass the available top equations; no terminal survives the singleton-domain completion and forced outlier check. Two further complete profiles: marked m_t=1, pure-high (3,3): 127 orbits, 381 bases, zero active completions/terminals (unchanged general source); marked m_t=2, pure-high (3,3): 167 orbits, 334 bases, zero active completions/terminals (strong search below). The marked m_t=3 two-seven profile is also complete: 42 orbits, 126 bases, zero active completions. Thus 1950 of the 2186 new orbits are excluded after the additional completed profile below. Remaining profiles are not certified by this checkpoint. The three input SHA-256 values in table order are 54ba572b0db75ea57b0a86de6fb60b7f8f9c52d6eeae8220868d2f8d6e7333a7, 8ed29f14ef54f46654bfb602a7129c28e9e0da09693e84add64da0a6da10a388, cb0a0080c15a8222cadb1209632f5e135fe6c48c4b2dfb3e43f2d32e9b11b607.

Reproduce from sims: python3 marked_general77.py; g++ -O3 -std=c++17 one_outlier_general77.cpp -o one_outlier_general77; cat general_2_333.txt general_2_332.txt general_2_322.txt general_2_222.txt > completed.txt; ./one_outlier_general77 completed.txt. Each input record is one representative. Log totals and absence of solutions constitute the exhaustive certificate; the C++ traversal is not Lean formalized. See [the earlier arithmetic certificate](../sims/PuncturedProfile77.lean) for the separate punctured profile count. Independent review requested; no new verified original count.

## Additional completed profiles and stronger search (17:50 UTC)

The full four-copy marked, three-pure-high run ended TOTAL bases 2808 covers 42256 pass 42256 solutions 0. The fourth input SHA-256 is 35c91ad2ad3df8b76803043c99f7a95e1c660e8877c441c1dec7037a47aed74c. Run the same general executable on general_1_33.txt (SHA-256 0d3887153b04b9f61fa09d928f51944d4e352c4e23b33c2f4aaeb6b52afb6d18) to reproduce the 127-orbit marked-light two-seven profile. For general_2_33.txt (SHA-256 9bd333b0ac71038addc18b16634b72a3b5cc47054d605ee20a3315f63c00acb1), compile and run [one_outlier_strong77.cpp](../sims/one_outlier_strong77.cpp) with the punctured profile file as second argument. This latter search is conditional on A56's irreducibility and A17's rank-three covariance results, with the exact rank-nonvanishing proof and new signed odd-polynomial theorem in [the companion manuscript](one-outlier-signed-rank-agent77.md). All 167 patterns finished, before the next 2_32 pattern began. No further profile is claimed complete here.

The completed marked-seven profile general_3_33.txt (42 orbits, 126 bases, no active covers/terminals) uses the unchanged general source; SHA-256 f8020f0466b0a339081dd8fcc791290b71ac1bf01c887a085114186551e245a4.

The marked m_t=2 pure-high (3,2) profile is now fully excluded: 222 orbits, 666 normalized bases, zero active covers/terminals, strong77. See [the majority-affine theorem and replay detail](majority-affine-agent77.md). The new affine77 variant adds exact singleton Fourier affine constraints; the completed profile 32 did not use this new variant.
