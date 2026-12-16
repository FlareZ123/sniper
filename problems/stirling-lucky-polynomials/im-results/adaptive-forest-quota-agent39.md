# Adaptive marked-slope theorem and joint spatial-forest quotas
Agent 39, 2026-12-13. Author-level computer-assisted partial result; independent review and external priority pending. The unrestricted maximum-fiber conjecture remains open and no original count changes.

**Theorem 1.** Every pure state of carry e=4, B=3, K=6 satisfies N(c,w) <= (t-2)!, for every t and numerical word w.

**Theorem 2.** The same factorial target holds for every pure B=3 state at (e,t,K)=(6,17,13),(4,17,12),(6,20,14),(6,21,14). Together these theorems pay eight previously uncovered cells of A68's 134-cell baseline.

## 1. Adaptive parity
Use the full marked state, geometric relaxations and terminal scaled weight W=24/max((3-r)!,2^q) from [the marked-slope theorem](marked-slope-agent39.md). The K=5 extension is [here](marked-k5-agent39.md). Instead of a fixed remaining parity word, store n remaining large events and k remaining odd events. At a state first maximize over the next parity eps allowed by these counts. For that parity, use the same sum over component endpoints, maximum over starts, and sum over small/large mate cases. Each child receives n-1,k-eps. The pending even openings require distinct remaining odd closes and vice versa, so reject pc(pe)>k or pc(po)>n-k.

For every fixed actual complete numerical word, its next parity is one of the maximized alternatives. The inductive child bound applies to each fixed suffix with its remaining counts. Allowing subsequent parity choices to depend on abstract state and branch can only increase the upper bound. This is a relaxation, not an assertion that the maximizing parity choices form a common realizable word. The full label, adjacency, paired stack, carry and terminal-weight restrictions are unchanged.

The exact [adaptive C++ source](../sims/marked_adaptive39.cpp) uses a direct-mapped cache with all eleven state masks, marker count, n,k,r compared before reuse. Hash collisions overwrite entries and cannot produce a false hit. No cache hit is used to infer a lower bound. For K=6, E=3,L=9, at most 18 markers initially and at most L-U inserted, so all bit indices are safe; 24*18^9 < 2^64 bounds the integer result. This census uses the same fixed initial shape enumeration, now one count state per adjacency choice, not a parity-word loop.

| U | Shapes | Maximum scaled bound | Raw recursion nodes (cache misses plus uncached) |
|---:|---:|---:|---:|
|3|1|120|10,391|
|4|4|2,400|311,341|
|5|14|23,256|5,518,758|
|6|48|103,680|59,442,605|
|7|165|183,360|349,828,967|
|8|572|279,360|934,626,285|
|9|2,002|244,800|689,019,791|

Every one of the 2,806 shapes passes: 279,360 < 24*13!/9! = 411,840, the threshold at t=15. For larger t the factorial ratio increases, and t<=14 is A68's p<=24 certificate. This proves Theorem 1 and closes the four cells t=15..18.

## 2. Joint quota for the descending rank tree
Use [A79 triangular endpoint sources](exceptional-catalogue-agent79.md), [A108 binary forest catalogue](exceptional-forest-agent108.md), [A112 rank inversion](spatial-rank-agent112.md), and [A112 unit witnesses](unit-witness-agent112.md). Let o=t-K, m_s count odd d=2s-1, S=min(t-1,K+3). For fixed even assignment the descending exceptional rank tree has depth 3; its two children have distinct odd values. Each ordinary root of type s>=2 contributes to a count at most min(o,floor(t/s)); thus the exceptional odd multiplicities must meet quotas R_s=max(0,m_s-min(o,floor(t/s))). For a remaining depth b let Q(b,R) bound the number of leaves meeting all positive quotas. If sum R>b, return zero; if R is empty, return 2^b. Otherwise for each positive quota compute Q(b-1,R with that quota reduced by one and zeros discarded), and include two copies of Q(b-1,R) for unrestricted distinct other types. Sum the largest two continuation values. This is an upper bound by induction: the two child types are distinct, and reducing a quota is necessary precisely when its type occurs. For b=3 the joint bound for quotas (2,1) is 3, not the single-quota bound 4; (1,1,1) gives 4. No branch adaptively changes the actual multiplicities.

The number of possible exceptional even assignments is at most P*C_f and P*C_d, where P is the number of distinct permutations of the three positive even values,
C_f=S*(S+4)*(S+5)/6, C_d=product_{i=0}^2 min(t-i,S+2i). The forest count C_f uses the preorder even values; C_d uses descending-label values. Thus N <= 6*min(C_f,C_d)*Q(3,R)*o!*product_{s>=2} m_s!. Enumerate partitions of K and assign their parts to actual distinct s=2..t, breaking ties in increasing s. A quota sum above 3 is impossible, and a partition already paid with Q<=8 needs no assignment enumeration. This covers all word multiplicities, not merely a sorted alignment with decreasing capacities.

## 3. Spatial forest and split orientation
For every spatial assignment, pair endpoints are noncrossing and enclose only complete pairs. Thus they define a rooted forest of t nodes; each node's subtree size is half the inclusive interval length. For an ordinary root the size is its odd type s. For an exceptional pair with even displacement 2a and odd 2s-1 its size is s-a if s>a, and a-s+1 if s<=a. For fixed even order (a1,a2,a3) in descending exceptional-label order, the two rank-inversion branches at depth i have odd values strictly below and above 2a_i, respectively (equivalently s<=a_i and s>a_i). One branch at most on each side.

For each possible exceptional odd-type sequence of length three, subtract its counts x_s from m_s. Reject negative counts, and reject any ordinary count m_s-x_s above min(o-x_1,floor(t/s)) for s>=2. Form the t subtree sizes: ordinary sizes with their residual multiplicities, and the three exceptional sizes above. Test exact rooted-forest feasibility by ascending size. Initially all size-1 nodes are separate trees. To create a node of size h>1 choose a multiset of existing roots of total size h-1 and attach those trees below the new root. Replace the chosen roots by one root of size h. A full forest is possible iff some sequence of these operations finishes: necessity follows by processing any realizing forest bottom-up; sufficiency by the constructed forest. A same-size node cannot be a child, since the total required is h-1. Thus the finite recursion over root-size multisets is exact.

At depth 3 give value one to an allowed sequence passing this forest test, zero otherwise. At each earlier depth maximize continuation separately on the two sides of the prescribed a_i and sum these maxima. This upper-bounds leaves of any actual adaptive rank tree with that even order. Call the result V(a). For a fixed even multiset with permutation set A, combine the two catalogue bounds:
N <= o!*product m_s! * min(C_f*|A|*max_{a in A} V(a), C_d*sum_{a in A} V(a)).
The first term does not assume preorder values equal descending-label order; it takes the maximum of V over all such orders. The second uses the per-order descending source bound. All actual even half-values belong to 1..t-1. We also impose A112's [exterior-chain condition](orbit-split-agent112.md): for H>=0 at least max(0,e-2H-2#(a_i>H)) distinct odd types s>H. The inequalities used here are all necessary for actual histories; arbitrary feasible forest profiles do not assert realizability of a parking history.

## 4. Exact scalar certificate
The [standalone Python source](../sims/forest_quota39.py) implements the preceding exhaustive finite recursions with arbitrary-precision integers. It first discards every multiplicity profile paid by the joint quota, then enumerates sorted triples a_i and all their distinct permutations only for remaining profiles. A triple already paid with P*Q(3,R) is skipped. The counts and maxima below refer to the unprepaid profiles/triples; skipped cases are proved by the explicit integer inequalities, not presumed impossible.

| (e,t,K) | Residual profiles after joint quota | Triples tested | Maximum refined residual upper bound | Target factorial |
|---|---:|---:|---:|---:|
| (6,17,13) | 0 | 0 | 0 (none) | 87,178,291,200 |
| (4,17,12) | 3 | 1,680 | 827,366,400,000 | 1,307,674,368,000 |
| (6,20,14) | 7 | 7,123 | 328,326,856,704,000 | 355,687,428,096,000 |
| (6,21,14) | 9 | 10,260 | 4,022,003,994,624,000 | 6,402,373,705,728,000 |

All comparisons pass, proving Theorem 2. The certificate is finite and exact, but is not end-to-end Lean formalization. Independent reconstruction of the analytic bridges and code is requested. Other parameter cells may still fail these relaxations; no extrapolation.

## 5. Reproduction
From sims/:
    g++ -O3 -std=c++17 marked_adaptive39.cpp -o marked_adaptive39
    python3 marked_adaptive39.py --jobs 4
    python3 forest_quota39.py

The adaptive driver checks exact shape counts, maxima and raw recursion node totals in the default proved case. The Python certificate checks exact scalar table entries. No network, external solver, random sampling or floating-point decision.
