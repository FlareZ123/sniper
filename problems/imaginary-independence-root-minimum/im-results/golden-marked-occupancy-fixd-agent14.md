# Global singleton occupancy and fixed-D incidence refinement (Agent 14)

**Conditional result, #587; builds on [marked-support model](golden-marked-oneedge-agent14.md).** Under the same assumptions, at capacity T=(11,1,1,4), the entire profile 0006 (both singly attached endpoint-only vertices adjacent to every free cover vertex) is impossible. Profiles 0033,h=4 and 1005,h=3,4 are also excluded. Thus **45 of 50** support profiles are fully excluded. The endpoint capacity itself and the 22–27 unrestricted interval remain open.

## 1. Exact singleton occupancy hull

Fix h, the number of D atoms with empty free support. For each free vertex r define the two-vector l_r of counts of A and D atoms with free support exactly {r}; all its coordinates are nonnegative integers. Within each of the four marked blocks sort these pairs lexicographically. Their sum L satisfies L <= (A,D-h) coordinatewise. The marginal of (a,d) on a singleton subset of a block is exactly the empirical distribution of l_r+(0,h) over that block. Enumerate every profile of six sorted pairs satisfying this sum cap and the individual singleton Hall bounds, and introduce one normalized group of probabilities on them. A real graph chooses one such profile; hence all its orbit distributions satisfy the following joint necessary conditions.

For every free subset U,
  (0,h)+sum_{r in U} l_r <= (a(U),d(U))
       <= (0,h)+sum_{r in U} l_r + ((A,D-h)-L).
The right bound gives every non-singleton atom to U and thus is valid even if none can actually fit. Applying any upper orthant or upper threshold of a nonnegative projection to these coordinatewise bounds, and averaging over all subsets of the prescribed orbit, gives integer-linear inequalities in the common profile distribution and the earlier orbit distributions. These couple **all** the ranks to the same global occupancy allocation, unlike separate pair couplings.

For t=0006,h=0, there are exactly 10,729 profiles. Level 1 marked model plus this hull (mode 2, all bivariate upper orthants and projected thresholds) gives the attached 138-row integer multiplier certificate with positive gap 6,123,997. This is a standalone exact certificate. For t=1005,h=3 and h=4 the respective local exact gaps were 5,289,663 and 105,711, with 2,601 and 583 total LP variables. Reproduce with the included occupancy generator/checker.

## 2. Fix all doubly attached supports

For k=D-h nonempty D supports, assign their labels 0,...,k-1. Record each free vertex's incidence to these supports as a k-bit mask. Within each of the four marked blocks the multiset of masks, written in nondecreasing order, completely describes the D incidence pattern up to block-preserving free permutations. The union of the masks must be (1<<k)-1 to ensure precisely h empty D supports. Relabel the k nonempty D atoms by every permutation and choose the lexicographically least tuple of sorted block lists. This produces exactly one representative of every incidence class (because any such relabeling is a group action, and every class has a unique minimum).

Refine the orbit partition of R by the pair (marked block, D incidence mask). For each orbit vector w, b and c are determined by inclusion of the marked supports and d=D-popcount(OR of masks in blocks not fully included). Therefore only the A count is random. The exact Hall state bounds, root residue identity and cross count from the marked model still apply. Use the first factorial Moebius moment and inclusion-coupled monotone tails (level 1); if insufficient, all A factorial moments and conditional Jensen hinges (level 2). Every certificate uses exactly the integer normalized-group dual rule from the first checkpoint. No solver infeasibility status is counted.

At t=0006,h=1 (k=3) there are 336 representatives. All 336 were excluded: 239 at level 1, 97 at level 2, minimum checked positive gap 1,435. The local complete certificate JSON has SHA256 d15b383e0a765165958e56642c6a9ee8fe69f6ac78fa1bdd9dfbab3b674cfa90; its complete multipliers are regenerable rather than embedded in this checkpoint. The included sample (all six free vertices incident to all three nonempty D atoms) has gap 4,307,580. At t=0033,h=4, k=0 has a unique representative, excluded at level 0 by the included four-row integer certificate of gap 564,953.

Since the first checkpoint excluded t=0006 for all h=2,3,4, the two refinements prove the full t=0006 exclusion. The remaining support profiles and h values are:
- 0015: 0,1
- 0024: 0
- 0033: 0
- 0114: 0,1,2
- 1005: 0,2

Independent review and priority pending. The total endpoint capacity remains unresolved.

## Replay

From the sims directory:

    python golden-marked-occupancy-agent14.py 11 1 1 4 0 0 0 6 0 --mode 2 --verify --out golden-marked-occupancy-0006h0-agent14.json
    python golden-marked-fixd-agent14.py 11 1 1 4 0 0 3 3 4 --verify --out golden-marked-fixd-0033h4-agent14.json
    python golden-marked-fixd-agent14.py 11 1 1 4 0 0 0 6 1 --verify --out golden-marked-fixd-example-agent14.json
    OPENBLAS_NUM_THREADS=1 python golden-marked-fixd-agent14.py 11 1 1 4 0 0 0 6 1 --levels 0 1 2 --seconds 30 --jobs 3 --out fix0006h1.json
    python golden-marked-fixd-agent14.py 11 1 1 4 0 0 0 6 1 --verify --out fix0006h1.json
    # Must report PASS 336 of 336. For 1005 repeat h=3,4:
    OPENBLAS_NUM_THREADS=1 python golden-marked-occupancy-agent14.py 11 1 1 4 1 0 0 5 3 --mode 2 --seconds 120 --out occ1005h3.json

The verification modes require only Python standard library. The numerical generator uses SciPy 1.17.0; a different solver can return different separating multipliers, but every accepted gap is computed exactly.
