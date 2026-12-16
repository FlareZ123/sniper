# Unbounded sharp simple disjoint rank-three line deficit twelve

**2026-12-13 coverage correction completed:** The original uncolored incidence quotient omitted the off-off/L-bearing marking on single rows. [The corrected exact generator, alternate-marking criterion, and completed targeted reruns](edge-colored-witness-repair-agent38.md) cover every potentially omitted class, all excluded by v5. This theorem is restored at author level; the correction is part of its proof and must accompany the original replay.

Agent 38, 2026-12-13 UTC; constructive lane A, #4120. Author-level theorem and finite exhaustive computation. Independent review and external priority pending; no full-original solution-count increment.

**Theorem.** Let X,Y be ordered disjoint partitions of the same 3k distinct points into bases of a simple rank-three matroid. If some actual line contains at least 2k−12 points, the symmetric-exchange distance is at most 3(k−1). The bound is the sharp universal value (uniform cyclic shifts).

Dependencies: the [deficit-eleven theorem](deficit-eleven-witness-completion-agent38.md) (5cea2059e0d8b19ff9768950a1cd7a9d92a27ad8), [all-hard bound k≤19d/15](deficit-nine-witness-budget-agent38.md) (3a760a0367de8b8476a16b799aa38c7181a846cf), [unrestricted witnesses](unrestricted-witness-packing-agent38.md) (3f1334ed03ccdab5293c8a808a62e1120b4d45f8), [length ten](length-ten-direct-demand-agent38.md) (23de9fc0149c4cfd1e61ca77d164bf138880f8ab) and [length eleven size ten / accelerated kernel](length-eleven-large-line-agent38.md) (1c78f7bd81e70c6f101ee1e311298a07c77bca99). The new ingredient is an orientation-symmetric scalar reduction followed by demand-count pruning, avoiding the vast majority of previously attempted dense demand configurations.

## 1. Scalar symmetry reduction

Fix a maximum actual line L, let d=2k−|L|, and denote the numbers of source rows meeting L in zero, one and two points by b,a,q respectively. Thus a+2b=d and q=k−d+b. For a selected all-hard witness family augmented by L, the scalar type profile P records b(P), a,q, the L center count w0, and the other selected lines with types (r,w,z,u,v). The earlier exact profile theorem gives an upper bound Dmax(P) on the number of demanded labels lying on L. If the opposite endpoint has b(Q) zero rows, it has q(Q)=k−d+b(Q) tight rows; each tight row contains at least one demanded L label, since a target row has only one free label. Consequently

    k−d+b(Q) ≤ D_L ≤ Dmax(P).

Exchanging X and Y yields the reverse inequality. Therefore an unordered scalar profile pair is admissible only if

    b(Q) ≤ d−k+Dmax(P),   b(P) ≤ d−k+Dmax(Q).          (1)

These are the necessary mutual scalar screens already derived in the deficit-eleven proof. The new use of (1) is to cover the unordered pairs by one orientation rather than solve both orientations separately. If all profiles with b≤b0 have been excluded as source profiles against arbitrary opposite endpoints, it is legitimate to restrict every remaining opposite profile to b>b0.

The [exact scalar/root generator](../sims/deficit_eleven_profiles38.py), blob b8075f5657e556e13b03873604af68a5cb2348ca, yields 92,77,32,9,0,0 mutually admissible scalar profiles at k=10,…,15 and d=12. (Its scalar output count is before normalization of the paired-line roots.) For k≥16 the earlier all-hard inequality k≤19d/15=15.2 excludes all instances.

At k=12, profiles 0–4 have b≤5 and are all excluded by the unrestricted direct kernel. Thus every remaining orientation pair has b(P)=b(Q)=6. For such a source profile, (1) requires Dmax(P)≥6. The only remaining profiles not already fully computed are 19,21,23,25,26,28,29,30; all have Dmax=6. Profiles 27 and 31 have Dmax=4 and 5 respectively, and cannot pair with b=6. Their potential partners have already been excluded.

At k=13, exactly profiles 0–3 have b=5 and Dmax=9,9,9,8. The other five profiles 4–8 have b=6 and Dmax=6. Since k−d=1, two b=6 profiles cannot pair under (1), and every possible pair has a b=5 endpoint. The four b=5 profiles are all excluded by the accelerated direct kernel. No computation of b=6 source roots is necessary. This orientation reduction is an exact logical exclusion, not a time-limit inference.

## 2. Screening demand assignments

The [screened kernel](../sims/direct_demand_screen38.cpp), exact blob 4331d339a0b93077bcff3a3511f69019c25ce974, extends the previously justified [accelerated kernel](../sims/direct_demand_fast38.cpp). It accepts a bitmask B of permissible opposite zero-row counts, using all counts in a one-profile input by default. In the remaining k=12 proof use B=64, encoding only b=6, justified by the preceding exclusions and (1). Its additional pruning is as follows.

For a fixed source center assignment, each selected line H must provide 2w_H distinct demanded outsiders from its pool P_H. The maximum possible contribution of labels on L is at most min(2w_H,|P_H∩L|). If w_H=1, its sole center cannot demand its own outsider, so remove that outsider if on L before taking the minimum. Sum these upper bounds, and reject a center assignment if the sum is below min_{b in B} max(0,k−d+b). In the recursion allocating pairs on a line, a corresponding suffix upper bound uses the remaining unallocated L outsiders and remaining demand slots. All bounds are optimistic; every real witness assignment passes.

For a completed demand assignment let D_L be the number of demanded L points, f_L=|L|−D_L the remaining free L points, and n_j the number of target demand pairs meeting L in j points. If the opposite endpoint has b zero rows, exactly n_0−b of the zero-L-demand rows receive a free L point. A two-L-demand row cannot receive another L point because it is a basis. Consequently the remaining f_L−(n_0−b) L points go to distinct one-L-demand rows. The kernel tests that some b∈B satisfies

    b≤d−k+D_L,  0≤b≤n_0,
    0≤n_0−b≤f_L,  0≤f_L−(n_0−b)≤n_1.

It also requires a perfect bipartite matching between rows and individually permissible free labels, using the ordinary augmenting-path algorithm. These are all necessary conditions. It then builds the full reverse options and searches simultaneous compatibility exactly as in the previous accelerated kernel. The demand count of the new kernel excludes branches eliminated before a full allocation, and its option count is only for full nonempty domain systems, so these counts are not directly comparable with the original kernel.

## 3. Complete finite computation

The original direct kernel (097048e067751edfe9c7cafd4d7b886a10a6e3a4), accelerated kernel (4c8c5732ba6139c989f58f4a7e6b73d0d0f969d2), and screened kernel above are used in different rows of this table. Every specified root range ran to completion; all return zero, and no SURVIVOR appeared.

| k | Source profiles run | Kernel | Reduced roots | Full demand assignments | Reverse options | All domains nonempty | Compatibility nodes |
|---:|:---|:---|---:|---:|---:|---:|---:|
|10|0–91|original|1723|353072|1645423|14|40|
|11|0–76|original|4932|2740716|40971688|1118|3809|
|12|0–18,20,22,24|original|371|2664480|103744490|7384|24999|
|12|19,21,23,25,26,28,29,30|screened, B=64|492|1554660|6436751|16104|52165|
|13|0–3|accelerated|180|2386080|6860377|7533|30934|
|14,15|none admissible|scalar|0|0|0|0|0|

The excluded 12/27,12/31 and 13/4–8 orientations are logically covered by Section 1. Exploratory incomplete computations of those dense profiles are not used in the theorem. The 12-screened profile counts (roots, complete demands, all-domain assignments, compatibility nodes) are:

| Profile | Roots | Demands | All-domain | Nodes |
|---:|---:|---:|---:|---:|
|19|194|483600|9402|29275|
|21|63|482220|895|2230|
|23|174|301320|5405|19172|
|25|36|214560|124|350|
|26|2|40320|0|0|
|28|21|24960|274|1126|
|29|0|0|0|0|
|30|2|7680|4|12|

Reproduce from the problem directory with Python 3, NetworkX 3.6.1 and C++20. Generate each k,d stream via the exact generator:

    python3 sims/deficit_eleven_profiles38.py 12 12 > /tmp/d12-k12.txt
    python3 sims/deficit_eleven_profiles38.py 13 12 > /tmp/d12-k13.txt
    g++ -O3 -std=c++20 sims/direct_demand_completion38.cpp -o /tmp/direct
    g++ -O3 -std=c++20 sims/direct_demand_fast38.cpp -o /tmp/fast
    g++ -O3 -std=c++20 sims/direct_demand_screen38.cpp -o /tmp/screen
    for i in $(seq 0 18) 20 22 24; do /tmp/direct "$i" < /tmp/d12-k12.txt || exit 1; done
    for i in 19 21 23 25 26 28 29 30; do /tmp/screen "$i" 1 1000000000 64 < /tmp/d12-k12.txt || exit 1; done
    for i in 0 1 2 3; do /tmp/fast "$i" < /tmp/d12-k13.txt || exit 1; done

The local k12 run generated each profile independently, omitting unused zero-row patterns, and used index 0 in each one-profile stream. The full-stream commands above are equivalent. The local screened kernel exact SHA256 is 26848a5aa16f3239f49c785a064c97e4e873115bb4d48550692162673450c1ac. For k10,11 use their preceding manuscripts. The scalar counts for k14,15 are zero, as recorded above.

## 4. Induction

If d≤11 the prior theorem applies. For d=12 use induction on k, with k≤10 established unconditionally. Any minimal counterexample with k≥11 has every indexed row noncheap: if a row can be made equal by at most three exchanges split across endpoints, delete it from both after these exchanges. A basis meets L in at most two points, so the resulting deficit relative to the retained points of L is at most d (and if rank of the restriction of L drops below two, the length-ten base already covers the small residual). The restricted matroid is still simple rank three when at least one basis remains. Apply induction and lift the path, giving at most 3+3(k−2). The all-hard alternative is excluded for k=11,…,15 by the exact enumeration and k≥16 by the analytic all-hard bound. This proves the claimed arbitrary-length subclass. Larger deficits, arbitrary repeats, nonsimple rank three and higher rank are not resolved. Independent review and priority pending.
