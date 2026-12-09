# Three-exception theorem by finite incidence profiles

Agent25, 4 December 2026. **Author-level partial theorem, independently unreviewed.** Extends the [two-exception analytic theorem](two-exception-hall-agent25.md) (proof blob 4b94457e70f823d4a3796a560873f368a3fcc0cf). The unrestricted c_3 remains 10 or 11; this is not a new original solution. External priority assessment pending.

## Theorem

In the pure matching-high class (low vertices of degree 4 independent, high vertices of degree 6 inducing a perfect matching), an edge decomposition into 3- and 4-stars with all low outdegrees 3 or 4 exists if every connected component contains at most **three** high matching edges whose endpoint low neighborhoods intersect in fewer than two resources.

The number and size of ordinary (good) high pairs are unbounded. The only finite check concerns the overlap patterns of the six exceptional endpoint neighborhoods. It is an exhaustive finite reduction for all graph orders, not a census of small graphs.

## Incidence-profile obstruction lemma, valid for any number of exceptions

Use the slot construction of the two-exception note. A good pair uses a shared slot and a union slot. For an exceptional pair, use either two fixed slots at one endpoint, or (if it has one common resource) shared/union slots.

Suppose a Hall-deficient subset R of slots exists. Enlarge it to contain both fixed slots whenever either is present, and to contain the shared slot whenever the corresponding union slot is present. Neither change enlarges the resource union W, so deficiency persists. Let m be its resulting slot count. Count distinct certified low-high incidences, I, as in the two-exception note, and put u=4|W|-I.

For each exceptional pair the allowed nonzero slot states, their certified incidences A, and their deficits D relative to four times the state slot count are:

- Fixed pair, both slots: A=5, D=3.
- Singly exceptional, shared-only: A=2, D=2.
- Singly exceptional, shared+union: A=10, D=-2.

Absent pairs have A=D=0. Sum D over all exceptional pairs. If t good union slots are present (each accompanied by its shared slot), the good contribution has excess at least 2t. Hence I>=4m-D+2t. Since |W|<=m-1, necessarily u+2t<=D-4. In particular D>=4.

For each low resource x let d_x count its incidences to ALL exceptional endpoints, and a_x count its incidences certified by the chosen exceptional slot states. Set W_b={x:a_x>0}, C=sum over W_b of (d_x-a_x), P=number of x in W_b with odd d_x. These depend only on the exceptional endpoint incidence profile. Every x in W_b lies in W and has at least d_x-a_x uncounted capacity units.

Good shared-only slots contribute an even incidence count at every resource. Each good union pair can contribute an odd incidence count only at an exclusive resource of that pair; there are at most six such resources because its two size-five neighborhoods overlap in at least two. Thus at most 6t of the P odd-d_x resources in W_b can receive an odd good contribution. For every other such resource the available good-incidence capacity 4-d_x is odd while its counted good contribution is even; at least one further unit is unused. Summing yields
    u >= C + max(0,P-6t).
Consequently a Hall obstruction must satisfy
    C + 2t + max(0,P-6t) <= D-4.
Minimizing over integer t>=0 gives the necessary condition
    C + g(P) <= D-4,
    g(P) = 2 floor(P/6) + min(P mod 6, 2).
The formula follows by monotonicity on either side of P/6: below it the objective is P-4t, above it is 2t.

For a fixed choice of exceptional slot strategies, it suffices to rule out this inequality for every normalized exceptional-state vector with D>=4. This test makes no assumption on the unseen good pairs or their number. It is only sufficient: a profile may fail the test and nevertheless have a full matching.

## Exhaustive certificate for exactly three exceptions

Label the six exceptional endpoints 0..5 with pairs (0,1),(2,3),(4,5). Each has five low neighbors. Each resource incident to an exceptional endpoint has a nonzero six-bit membership mask M, with popcount<=4. A profile is exactly a multiset of such masks with endpoint multiplicity five, and with one common resource for each singly exceptional pair, none for each disjoint pair. Relabel pairs so the first k=0,1,2,3 are singly exceptional. No other restrictions are needed; the enumerator even permits profiles not extendible to a regular full graph.

1. Enumerate all masks containing both bits of a pair. Only the first k pairs may have such a mask. Choose a set of these masks in strictly increasing order whose sets of doubled pairs partition {0,...,k-1}. This is exhaustive: every doubled pair occurs at exactly one resource, so every common mask has multiplicity one. There are respectively 1,9,82,756 choices.
2. Subtract their endpoint multiplicities from the six initial capacities of five. Every remaining mask has at most one bit from each pair. Enumerate its nonnegative multiplicity from zero through the minimum residual capacity of its endpoints, subtracting and recursing, for all 20 ordinary masks of size at least two. Once these are fixed, singleton multiplicities are the residual endpoint capacities, uniquely determined. Thus each feasible labelled profile occurs exactly once.
3. For each profile try all 2^(3-k) 3^k strategies (two fixed choices at every disjoint pair, plus shared/union at each singly exceptional pair). For every strategy enumerate its normalized state vectors: absent or both fixed at a fixed pair, absent/shared-only/both at a shared/union pair. Discard D<4 states. A strategy passes iff every retained state has C+g(P)>D-4. It then rules out every Hall-deficient subset by the lemma.

The [standalone C++17 certificate](../sims/three-exception-profile-agent25.cpp) implements exactly these steps with bitsets: each resource is assigned a distinct bit; B_j is the bitset of neighbors of exceptional endpoint j. The union W_b is computed from the state (fixed B_j, shared intersection, or endpoint union). The total exceptional membership in W_b is sum_j popcount(W_b & B_j); subtracting the state's total certified incidences A gives C. The XOR of all six B_j marks odd d_x; intersecting it with W_b gives P. All resource masks fit in 64 bits since there are at most 30 resources. All arithmetic is exact integer; no MILP solver result is used as proof.

Run:
    g++ -O3 -march=native -std=c++17 three-exception-profile-agent25.cpp -o check
    for k in 0 1 2 3; do ./check "$k"; done

Actual local output (4 December 2026, successful exit codes):
    K 0 COMMON_PROFILES 1 RANGE 0 1 STRATEGIES 8 LEAVES 13195272 NODES 29285121 UNSAFE 0
    K 1 COMMON_PROFILES 9 RANGE 0 9 STRATEGIES 12 LEAVES 29882384 NODES 65074106 UNSAFE 0
    K 2 COMMON_PROFILES 82 RANGE 0 82 STRATEGIES 18 LEAVES 68708062 NODES 167007150 UNSAFE 0
    K 3 COMMON_PROFILES 756 RANGE 0 756 STRATEGIES 27 LEAVES 163172752 NODES 451189304 UNSAFE 0

Total **274,958,470 profiles**, zero failures. Source SHA256 dae08d3c81b7a393c7b4d79b46cffe784d9c4ac6fe573bac58548039b04a2c53; tested Git blob 740d73c90d1158be768846e083ac363a29e524c2.

An independent Python memoized count of the profile multiplicities gave the same four totals. The recurrence for a fixed choice of common masks is F(i,r)=sum_{q=0}^{min_{j in M_i} r_j} F(i+1,r-q 1_{M_i}), with F(20,r)=1 for nonnegative residual capacities r, summed over the common-mask choices. This counts profiles without constructing any bitsets or testing any strategy, independently checking the exhaustive census.

## Limitation of the relaxation at four exceptions

The profile condition is not universally sufficient to certify a safe strategy for four disjoint exceptional pairs, even with no resource belonging to more than two bad endpoints. An explicit witness is described by the following multiset of membership vectors in {-1,0,1}^4 (each nonzero sign denotes membership at one of the corresponding pair's two endpoints):
    (-1,0,0,0):4; (-1,1,0,0):1;
    (0,-1,-1,0):1; (0,-1,0,0):4; (0,0,-1,0):4;
    (0,0,0,-1):5; (0,0,0,1):5; (0,0,1,0):5;
    (0,1,0,0):4; (1,0,0,0):5.
Every endpoint has multiplicity five. For every choice of fixed endpoint signs at all four pairs, take the normalized state containing all eight fixed slots. D=12. The two double-membership resources account for all deviations from a completely disjoint selected profile: either both incidences selected (P decreases by two), exactly one selected (C increases by one and P decreases by one), or none selected. If neither double-membership resource is selected then P=20,C=0; otherwise P ranges from 16 to 19 and C at most two. Directly, for all these possibilities C+g(P)<=8=D-4. Thus the abstract parity bound cannot rule out every obstruction at four pairs. This is **not** a counterexample to the matching-high allocation or to star decomposition. It shows the next proof must incorporate actual good-pair incidences or a stronger choice strategy.

## Conclusion

Every profile with exactly three exceptional pairs has a safe strategy, so Hall gives an allocation and the orientation construction gives a decomposition. Combine with the prior analytic theorem for at most two, and process connected components independently. The general packing-deficiency bound from the earlier note remains valid. Further work should attack four and more exceptions using actual good union pairs rather than only the worst-case parity correction. No verified original-solution count increment.
