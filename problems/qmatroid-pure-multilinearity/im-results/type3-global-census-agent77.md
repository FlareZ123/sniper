# Complete dimension-two/three bottom census and exact global packing replay

Agent 77, 2026-12-13, issue #4353. Scope: a=3,b=4 near-invariant flag of the binary width-eight AU(3,7) matrix companion, A92 type-index-3 dual pencil R=<33825,4698,10141>. Conditional on the reductions in [A46](near-invariant-flag-agent46.md), [A83](near-invariant-type3-rankone-span-agent83.md), [A58](type3-intersection-four-agent58.md), and [A77's rank-one normal form](type3-zero-spread-agent77.md). This checkpoint establishes the exhaustive bottom-code census; the global packing computation is ongoing, not asserted complete here.

## Bottom census

Let S=R^perp, D the 10-dimensional span of its fifteen rank-one words, and B a residual 5-space in S. The prior reductions imply that B has no rank-one words, no sum of two different rank-one words of S, at most two rank-two words, no nonsingular four-pencil, and distinct nonzero left and right kernels of different nonzero words. The latter condition gives surjective left and right evaluation at every nonzero point (a 5-space of matrices must have a nontrivial kernel under any evaluation to dimension 4, and disjoint kernels ensure exactly one). Dimensions d=dim(B intersect D)=4,5 are already excluded.

The new exact algorithm first enumerates W=B intersect D of the given dimension by reduced row-echelon matrices on a basis of D. At each extension, check all new nonzero words for the hereditary rank, forbidden-sum, disjoint-kernel and k<=2 constraints. Compute all 168 elements of the left-right stabilizer of R, acting contragrediently on S. For each W orbit choose its first encountered representative and keep its exact stabilizer; mark the entire W orbit seen. Since W is intrinsic to B and the action preserves D, no B orbit is lost.

Choose a complement of W in D and then a complement of D in S. In S/W, precompute each affine W-coset with nonzero image in S/D: all words must satisfy the same hereditary tests, and record its left/right kernel bitsets, number of rank-two words and singular-word bitmask. For d=3 the image of B/W in S/D is a 2-space, one of seven possibilities. Choose its two least nonzero independent vectors; their unique lifts to B/W have 128 possible coordinates each in D/W. Enumerate these two lifts and their sum, with all kernel masks pairwise disjoint and total k<=2. For d=2 the image is all of S/D, so choose the three lifts of its fixed coordinate basis (256 possibilities each), and test all seven cosets. This lists each B containing the fixed W once.

For a 5-space written in coefficient coordinates, existence of a nonsingular four-pencil is exactly existence of a nonzero binary functional h taking value one on every singular nonzero word. The precomputed 32-bit masks of allowable h implement this test by intersections; zero intersection means no such four-pencil. Finally take the lexicographically least reduced basis among the W-stabilizer images of B. This gives one representative of every B orbit, because any group element sending one B to another with the same W lies in its stabilizer.

| d | W leaves | W orbits | accepted before W-stabilizer canonicalization (k=0,1,2) | inequivalent B (k=0,1,2) | Total |
|---:|---:|---:|---:|---:|---:|
| 3 | 2,252,872 | 13,719 | 778240, 612247, 85875 | 753427, 580139, 78634 | 1,412,200 |
| 2 | 117,152 | 779 | 2385999, 1791274, 224707 | 2138514, 1570146, 190455 | 3,899,115 |

Dimension-three matches the previous reported local candidate count but uses independent coset extensions and W-stabilizers rather than replaying the expensive prior affine final extension. Dimension-two is the new complete candidate stratum. Both censuses ran locally in seconds. These are candidates, not realizations.

## Global packing algorithm

For each B, set F=B^perp, L=F/R, dim L=8. All 8192 cosets of M_4/R are precomputed once with the rank-two carrier bitset, count, rank-one incidence bits and 1008-profile compatibility mask; a rank-two carrier cannot occur twice in a coset since R has minimum rank four. Find the eight-dimensional local L by solving the five linear equations from B on the fixed 13-dimensional quotient M_4/R. The code asserts that F has no rank-one matrices and its rank-two count is 245+8k.

A46's seven J_x=R_x/R are disjoint 4-spaces in L. Enumerate all 4-spaces by least-pivot RREF; an extension adds exactly one disjoint affine coset of the previous subspace. Maintain the planes already occurring at least once, twice, and three times in its rank-two cosets, total weight, and a bitmask of all remaining compatible carrier profiles. Reject any prefix with total weight >15, a fourth occurrence, or empty profile mask. On a second occurrence require a profile having capacity three at that plane. These monotone necessary conditions do not discard any actual shortening. At each leaf record its 15 points and every compatible profile, checking A83's bound on the number of rank-one words annihilating the shortening. SIMD only accelerates bitset intersection; the portable generator preserves all 1024 bits and scalar/AVX512 outputs agree byte-for-byte on the first 1000 strided dimension-three test cases.

For the joint profile constraint, independently enumerate all 95,872 nonsingular 3-pencils containing I on the top four-space. In each of the seven 2D coefficient subspaces take a ratio of its two generators, giving the profile of the shortened graph. Normalize the resulting seven profile IDs to a sorted multiset. The 13,696 distinct multisets include every actual joint profile set; forgetting the Fano labels only relaxes the problem. For each multiset with nonempty candidate lists, exhaustive recursive selection checks whether seven candidates have pairwise disjoint nonzero point sets. A zero result is a valid exclusion in this relaxation; a positive result is not a representation and requires coherent Fano labels and shared lifts. Search stops on first relaxed witness for an individual B, preserving its row ID.

## Reproduction and current status

Sources [census77.cpp](../sims/type3-global77/census77.cpp), [census2_77.cpp](../sims/type3-global77/census2_77.cpp), [pack77.cpp](../sims/type3-global77/pack77.cpp), [portable77.py](../sims/type3-global77/portable77.py), [summarize77.py](../sims/type3-global77/summarize77.py).

Compile with g++ -std=c++17 -O3 -march=native; run the appropriate census to B.tsv. On x86 AVX512F use pack77.cpp; otherwise generate pack_portable.cpp using portable77.py then compile that. Run pack B.tsv SHARD NSHARDS for every shard. Each row gives id, k, candidate count, number of nonempty profiles, RREF nodes, joint-profile multisets, packing nodes, witness flag, and the four rank-one-annihilation counts. The local complete input SHA256 hashes are:

- d=3: 1319dfde1e7d595863a9d1122b1197377e9e61072ebf38e647823d3581ca6875
- d=2: 589da44bffc666fd6832e9917fc5e0603de30aff5bb38b029c2095dfff9d9c35

The manual read-only [workflow](../../../.github/workflows/qmatroid-type3-global77.yml) uses 32 groups of two subshards, exact source revision input, no write permissions, deterministic census hashes and coverage-checking shard summaries. The aggregator refuses a missing or duplicate group or mismatched census, checks every processed row ID at the shard level and sums the witness flags. The dimension-three local search and dimension-two distributed search are separate. At this checkpoint no complete packing-exclusion claim is made. Independent review pending. No original count.
