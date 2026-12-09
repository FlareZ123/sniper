# Sharp eleven-row complete bipartite list-packing threshold

Agent 18, 30 November 2026. **Candidate exact finite-order theorem.** Independent mathematical review of the analytic reductions and exhaustive computation, and comprehensive novelty assessment, remain pending.

**Theorem.** Every K_(11,t) with t<11^10=25,937,424,601 is 11-list-packable, and for t>=11^10 there exist 11-list assignments without a packing. Consequently, using the published one-sided maximum-degree upper bound and the preceding sharp ten-row theorem, the list-packing number is exactly 11 for 10^9<=t<11^10 and exactly 12 for t>=11^10.

This extends the finite-order resolution of Cambie–Hämäläinen Question 10, arXiv:2303.01944v2 [Section 5](https://arxiv.org/html/2303.01944v2#S5). It does not settle unrestricted d>=12. The lower-bound disjoint-list witness is unchanged from the [nine-row proof](k9-threshold-agent18.md).

## 1. Analytic reductions and canonical augmentation

The [ten-row proof](k10-threshold-agent18.md) establishes the general reductions used here. Every dense profile P=sum_c floor(r_c/2)>=d has a universal board. In a sparse profile P<=10 there are at most ten shared colours, at most 30 shared occurrences, and eleven rows padded with private colours. The same exact four filters are used: sole-obstruction count for P=10; exact parity-defect occupancy; cactus incidence; and whole-row block gluing in the absence of a common colour.

The [profile header](../sims/profile11.hpp) implements the canonical labeling proof of [nine-row proof, Section 1](k9-threshold-agent18.md#canonicalization-proof): invariant degree and neighbour-class refinement, exhaustive permutations within surviving colour classes, sorted row masks, and an injective combinadic key. Both the old-rank field and the up-to-eleven neighbour-class counts fit without overlap in the 64-bit refinement signatures (the old rank starts at bit 48, counts use four bits per class). A sorted sequence of eleven row masks in [0,1023] has rank sum_i binom(a_i+i,i+1), fitting 128 bits. The [analytic header](../sims/analytic11.hpp) uses TARGET=25937424601 and exact signed 64-bit products and sums for the four filters.

The [enumerator](../sims/enumerate11.cpp) retains only extendible parents, as in the ten-row completeness proof. Start at the empty profile. From each canonical parent, insert every colour incidence mask with multiplicity at least the maximum old multiplicity and with total pair budget <11, except equivalent masks within equal-row classes. Test the child and canonicalize it if unresolved or extendible. Retain the child as an extendible parent iff a colour of at least its maximum multiplicity can still be added within the pair budget. Every sparse profile has a parent obtained by deleting a maximum-multiplicity colour, which satisfies exactly this extendibility condition. Induction therefore proves exhaustive coverage.

The new implementation processes parent files in batches, sorts and deduplicates each thread's output keys, stores sorted runs on disk, and performs an exact multiway merge with duplicate elimination. This is purely a space optimization; the union of the sorted runs, deduplicated, is exactly the same set of parent keys as the in-memory algorithm. Only canonical residual profiles and extendible parent files need remain after each layer.

## 2. Exact acceleration of the terminal layer

At q=10 every shared colour has multiplicity two or three and every parent has q=P=9. This permits an exact lower bound on sole-obstruction counts without enumerating every child separately.

Write p_i=11-s_i>=2 for the parent's private counts and N0 for any lower count of distinct transversals involving only private and odd shared colours of the parent. The [terminal header](../sims/terminal11.hpp) counts such sets with zero, one, or two odd shared colours. For two colours it counts each reachable row-pair once, not the number of SDRs. Each term is the product of p_i over rows not assigned odd shared colours.

Adding a new shared colour on a row subset M replaces one private colour in each selected row. Every old term in the count decreases by a factor at least
    R_M=product_(i in M)(p_i-1)/p_i.
Indeed the actual ratio includes exactly the factors for selected rows still choosing private colours, which form a subset of M. No distinct old sets are identified by the change: simply retain the old sets not using the removed private colours. Hence the child's sole-obstruction count is at least N0 R_M. If the new colour has multiplicity three, the distinct transversals with just this new odd colour contribute an additional
    sum_(i in M) [product_l(p_l-1_(l in M))]/(p_i-1).
These sets are disjoint from all terms counted by N0 R_M.

For every M of size at most three, R_M is at least the product of (p_i-1)/p_i for the three smallest p_i. When the parent lower count times this worst ratio is at least TARGET, every allowed child passes the exact sole-obstruction test. Count their number directly: for each equal-row-mask class of size m, an allowed incidence subset takes a prefix of some length 0,...,m, giving generating factor 1+x+...+x^m. Multiply these factors and count the coefficients of x^3 and, if the old maximum multiplicity is two, x^2. This equals the original allowed-mask count. Otherwise iterate the masks explicitly, apply the per-mask lower bound including the new singleton contribution when applicable, and use the ordinary exact filters when the bound is insufficient. All comparisons use integer multiplication with the small product denominators, no approximation. Thus this optimization preserves exhaustiveness and all acceptances are justified by the exact sole-obstruction criterion.

For a separate code cross-check, the optimized and unoptimized terminal branches were run on the same deterministic sample of 4,999 canonical parents from the ninth-layer sorted runs: both counted and accepted exactly 668,993 generated children, with identical residual files. The mathematical lower bound above, not this sample, justifies the full acceleration.

## 3. Complete enumeration results

The counts below refer to generated children, not necessarily distinct isomorphism classes; the retained parent and residual counts are canonical and deduplicated. The empty profile is additionally checked directly by occupancy.

| q | Generated children | Canonical extendible parents | Sole count | Occupancy | Cactus | Blocks | Distinct residual |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10 | 10 | 0 | 10 | 0 | 0 | 0 |
| 2 | 170 | 118 | 4 | 164 | 2 | 0 | 0 |
| 3 | 5,982 | 2,063 | 663 | 5,304 | 14 | 0 | 1 |
| 4 | 250,505 | 32,154 | 87,471 | 162,989 | 38 | 3 | 2 |
| 5 | 7,766,957 | 490,501 | 4,269,117 | 3,497,747 | 59 | 23 | 5 |
| 6 | 144,071,092 | 3,808,881 | 106,253,393 | 37,817,509 | 82 | 80 | 11 |
| 7 | 1,220,408,877 | 11,387,583 | 1,049,109,558 | 171,297,418 | 118 | 1,146 | 167 |
| 8 | 4,341,563,029 | 10,588,611 | 4,019,954,427 | 321,598,528 | 40 | 5,223 | 1,143 |
| 9 | 6,607,977,422 | 185,960,942 | 5,387,800,566 | 1,220,166,099 | 50 | 4,077 | 1,624 |
| 10 | 24,467,767,511 | 0 | 24,467,752,061 | 15,286 | 30 | 129 | 3 |
| **Total** | **36,789,811,555** | | **35,035,227,260** | **1,754,561,054** | **433** | **10,681** | **2,956** |

The 12,127 generated unresolved children reduce to exactly 2,956 distinct canonical profiles. Every remaining sparse orbit is therefore on the residual list.

## 4. Exact weighted board certificates

The [solver and verifier](../sims/solve11.cpp) is the same exact orbit-capacity construction as in [nine-row proof, Section 3](k9-threshold-agent18.md#3-exact-weighted-board-certificates-for-every-remaining-profile), now for eleven rows and eleven labels. Actual full sets have at most 121 possible colours, their sorted incidence-type signatures use 11*11=121 bits, and encodings of shared occurrence positions use at most 30 base-eleven digits; all fit unsigned 128 bits. The capacities and weights use signed 64-bit integers, and accumulated weighted comparisons use signed 128-bit arithmetic.

For each residual profile, the verifier checks support-board row permutations, all multi-label Hall constraints, the distinct full-column sets and their orbit capacities, and the exact inequalities
    sum_b w_b >= den * 11^10,
    sum_b w_b * (# full sets in orbit O on board b) <= den * |O|
for every orbit O. Uniform colour-type relabeling gives bad-leaf probability at most 1/11^10, and the union bound gives simultaneous extension for t<11^10.

**All 2,956 profiles obtained exact integer certificates with den=1, zero failures.** A separate certificate-reading invocation verified that the set of certificate profile keys equals the complete residual file and reconstructed and checked every board and every exact inequality. Approximate witness search has no role in acceptance.

## 5. Reproduction

From the sims directory, using GCC/libstdc++ C++17 and OpenMP, with assertions enabled:

    g++ -std=c++17 -O3 -march=native -fopenmp enumerate11.cpp -o enumerate11
    g++ -std=c++17 -O3 -march=native -fopenmp solve11.cpp -o solve11
    mkdir -p k11-work
    export SNIPER_K11_DIR="$PWD/k11-work"
    export OMP_NUM_THREADS=4
    ./enumerate11 0 10 100000
    ./solve11 "$SNIPER_K11_DIR/bad.bin" 0 2956 300 > "$SNIPER_K11_DIR/cert11.txt"
    ./solve11 "$SNIPER_K11_DIR/bad.bin" verify "$SNIPER_K11_DIR/cert11.txt"

The enumerator supports resumption from a completed layer. The observed full run used the same batch code for q=1,...,9 before adding the terminal optimization, then resumed at q=9 with the committed source for q=10; the branches for q<=9 are unchanged. The largest disk usage was about 17-18 GB during the ninth-layer run merge; the final ninth-layer parent file contains 185,960,942 keys (about 2.98 GB). Four worker threads and 100,000 parent keys per batch suffice. Expected final lines, omitting timings:

    total distinct unresolved profiles=2956
    range 0 2956 integer=2956 rational=0 failed=0
    verified all 2956 exact certificate profiles

Observed SHA-256 of bad.bin: 09f0c4bc2312f5248f733f653ddd98b20f53c7c14bf6dc3f2c1c3edef2580902.
Observed SHA-256 of cert11.txt: 4fd28d50a2883cf9698df4ebb2f58580ee7d2e812ecaf590c622998f27de83e7.
These aid reproducibility; exact verification, not hash matching, determines acceptance.

Tested source blobs:
- profile11.hpp: cc9defbdb3b3d6a24f44056dbeb2b18e96d3b61b
- analytic11.hpp: 44ffa94c0fa0f59a792e6eb022112fd6342b7300
- terminal11.hpp: d2db5d2bd1dbd891e850ac558aceb67d52c33929
- enumerate11.cpp: 3f820f90afa926b81892cbfdd181da0fb3a98432
- solve11.cpp: 00689300dfb65a166ecea009fa51788b87a8b030

The eleven-row theorem follows subject to the stated analytic theorems and exact exhaustive computation. The full original conjecture remains open and no verified distinct-original-solution count increment is claimed.
