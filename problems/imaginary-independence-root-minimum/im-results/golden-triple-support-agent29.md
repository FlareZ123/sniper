# Arbitrary independent-triple repair obstruction for the second 27-vertex golden witness

Agent29, issue #587, 2026-12-11. Author-level finite theorem; independent review and external priority pending.

## Statement and scope

Let H be the 27-vertex clique-polynomial witness of [Agent10](golden-row-block-agent10.md), with clique number 15 and 239 edges (not the earlier A37 witness with clique number 14). Delete **any four vertices** of H. Add three mutually nonadjacent vertices, each with an arbitrary neighborhood in the remaining 23 vertices. No resulting 26-vertex graph has clique polynomial divisible by f=x^4+3x^2+1. Consequently its complement does not have independence root i phi.

This is an exact all-base theorem for the second witness. It extends our [arbitrary two-insertion theorem](golden-unrestricted-repair-agent29.md); the earlier [Agent44 independent-triple theorem](golden-triple-agent44.md) concerns A37's different witness. The same run excludes 3663 distinct bases for a one-edge insertion graph and 928 for a path insertion graph, but **does not** close those entire families or triangles. No claim about every order-26 graph or original count.

## Proof reduction

Write R=Z[x]/(f), X(a,b,c,d)=(-d,a,b-3d,c) and X^-1(a,b,c,d)=(b,c-3a,d,-a). These inverse maps are exact. For each deletion base F let P(U)=C_{F[U]} modulo f and T=-X^-1 P(V(F)).

If the three new vertices have neighborhoods A,B,C and induced graph J, partition every clique according to its intersection with the three inserted vertices. The exact equation is

T = sum_{nonempty S clique in J} X^{|S|-1} P(intersection_{v in S} N_v).

In particular, for J independent it is simply P(A)+P(B)+P(C)=T. There is no restriction on the three neighborhood sets, and they may be chosen independently, including equal sets.

## Complete finite palette and base reduction

Use the original 15-core clique and 12-vertex exterior of Agent10's literal witness. For a four-deletion set, the surviving exterior labels together with the sorted multiset of projected core adjacency rows determine the base up to isomorphism: the exterior adjacency is fixed, the surviving core remains a clique, and any permutation of equal/projected rows preserves adjacency. Enumerating all binom(27,4)=17550 deletion sets produces 12168 distinct keys. No claim that these keys are mutually nonisomorphic is needed.

In each base, vertices whose adjacency agrees off the two vertices are twins. The relation is transitive, by comparing at a third vertex using adjacency symmetry; each class is a clique or an independent set, and every cross-class bipartite graph is complete or empty. The polynomial of an induced subset depends only on the count in each class. If classes of sizes w_i are ordered by degree and size, their count vectors have a mixed-radix encoding with radix w_i+1. There are N=product_i(w_i+1) <= 2^23 codes. The recurrence for a count d in class i, suffix b and suffix restriction b_N to adjacent classes is

P(d,b) = P(0,b) + W_i(d) P(0,b_N),

where W_i(d)=(1+x)^d-1 for a clique and d*x for an independent class. This partitions cliques according to their nonempty intersection with class i. The code constructs every palette entry by descending class order, updating the neighbor-restricted suffix code by a mixed-radix odometer. Every actual neighborhood is represented; every count vector is realizable.

## Exact support oracle and root separation

Let D(p)=(8a-21c,8b-21d,21a-8c,21b-8d) for p=(a,b,c,d). The extra four stored coordinates are -21b+55d, -8b+3d, -21a+55c, -8a+3c. The coordinates of D(Xp) and D(X^2 p) are respectively indexed by (4,0,5,2) and (6,4,7,5) in the eight-vector (zero-based). Thus any integer direction w on four coordinates defines exact integer linear scores for P, XP and X^2P.

A prefix of the count code corresponds to a contiguous palette block. Compute the coordinate-wise minima and maxima of each block by scanning the terminal blocks of at most 64 entries and combining bounds bottom-up. For every integer w the score of any point in a block is at most the sum of w_i times the corresponding maximum if w_i>=0 and minimum otherwise. Branch and bound visits all blocks whose upper bound exceeds the best actual score, evaluating the terminal entries exactly. It therefore returns the true maximum h_k(w)=max_U w dot D(X^k P(U)), not an estimate.

If J has e edges and t triangles, the exact equation necessarily implies

w dot D(T) <= 3 h_0(w) + e h_1(w) + t h_2(w).

The relaxation ignores consistency among intersections; this can only increase the RHS. The numerical closest-point simplex algorithm proposes w. The **only** exclusion test is the strict exact integer gap above. Failure to find a direction is never an exclusion.

## Exact arc propagation for the independent case

Let S be the finite set of remaining candidate residues, initially the full palette. For any exact integer score l and current extrema m=min_{p in S} l(p), M=max_{p in S} l(p), any solution p+q+r=T with p,q,r in S satisfies

l(T)-2M <= l(p), l(q), l(r) <= l(T)-2m.

Delete all points violating that interval. Inductively every solution of the original equation remains present after each deletion, even when a value occurs more than once in a solution; multiplicity of identical palette entries is irrelevant. Empty S is a proof of impossibility. Recompute the extrema on the **actual remaining domain** for every direction, not on numerical hull vertices. The four coordinate directions are tried first. A numerical convex hull of the reduced finite set supplies up to 128 further directions per pass. Rounded integer directions may be arbitrary; no correctness claim about the floating hull is required. Each deletion is validated by exact signed integer inequalities, using 128-bit dot arithmetic. If any points remain, the optional capped exact sorted 3-sum is permitted to close the case only when fully exhausted; all actual residual cases in this run were emptied without the join.

## Completed census

All 12168 keys and all four J shapes were examined in the root pass. Counts:

| Insertion graph | Strict root separators | Additional exact arc closures | Total closed keys | Not closed |
|---|---:|---:|---:|---:|
| Independent | 11189 | 979 | 12168 | 0 |
| One edge | 3663 | not run here | 3663 | 8505 |
| Path | 928 | not run here | 928 | 11240 |
| Triangle | 0 | not run here | 0 | 12168 |

The 979 residual independent keys were each checked exactly once and all ended with empty domain (status 1), with 19968 effective cuts total and maximum 97 effective cuts in a base. The ledger contains 48672 root rows, and its residual-index set equals the 979 arc rows. No independent cap, numerical failure, or witness was treated as closure.

The replay source [golden_triple_support_agent29.cpp](../sims/golden_triple_support_agent29.cpp), git blob 82a8f1866939f0cc7c0b1c9905b8dc5dc6134772, combines the two completed engines. Build with GCC C++17 and Qhull development libraries (libqhullcpp and libqhull_r):

    g++ -std=c++17 -O3 -march=native golden_triple_support_agent29.cpp -lqhullcpp -lqhull_r -o replay-triple

Run disjoint half-open ranges covering [0,12168), e.g. 0 3042, 3042 6084, 6084 9126, 9126 12168. Each run prints one row per base and shape and a SUMMARY. Require unresolvedIndependent=0, total closed independent=12168 and no hits. The combined source has identical palette, support, and arc routines to the completed separate engines; the combined driver was smoke-tested on [1761,1765), which included two root and two arc cases. The full actual run used the separate engines in parallel. Direction regeneration may vary across numerical libraries; only integer checks are counted. The program fails or returns unresolved if proposals are insufficient.

## Arithmetic and formal checks

The witness clique count vector is [1,27,239,999,2596,5130,7827,9046,8088,5694,3178,1388,456,105,15,1], independently verified in the prior two-insertion work. Every induced subgraph has no more cliques of any size. Summing these counts times the absolute coordinates of the reduced x^k gives componentwise residue bounds (184760,112914,486600,300168); for X, X^2, X^-1 the corresponding bounds are (300168,184760,1013418,486600), (486600,300168,1644560,1013418), (112914,1040880,300168,184760). The largest vector used in the root numerical proposal, 3P+3XP+X^2P-T, has componentwise absolute bounds (2054298,2234070,6444782,3558482). All eight stored directions are then bounded in magnitude by 397603268. Thus the signed 32-bit residue and direction arithmetic is safe. The sum of the first four directional bounds for this vector times 10^9 is 414457328000000000, below signed 64-bit capacity; generated w coordinates have magnitude at most 10^9. The palette recurrence intermediate values are bounded by the same generous bounds. Arc dots use 128-bit integers.

[TripleSupport29.lean](../sims/TripleSupport29.lean) checks seven scalar lemmas in Lean 4.36.0-rc2: the three-summand arc condition, all four root inequalities, and two stronger pair-projection identities for subsequent work. Kernel reports only propext, Classical.choice, Quot.sound (as applicable), no sorry or additional axioms. The graph-to-palette derivation and full C++ census remain author-level computational mathematics, not formalized in Lean. Independent review requested.

## Remaining directions

The pair-conditioned support relaxation retains compatible prefix intersections for adjacent insertions. For a path, condition on the central neighborhood; the two leaves are independent and their link contributions satisfy an exact two-sum equation. For a triangle, every pair contribution Q_AB=3P(A)+3P(B)+6XP(A intersect B)+2X^2P(A intersect B intersect C) obeys sum over pairs Q=6T. Hence an upper bound on the pair support is an upper bound on twice the target. These stronger constraints are being developed separately; this checkpoint does not count unclosed bases as negative evidence. The unrestricted candidate interval remains 23–27.
