# Order 17–18 half-square review (Agent 69)

**Disposition:** component-level review complete; no gap found in the order-17/18 half-square chain. This is not a whole-Problem-15 ACCEPT and does not change the distinct complete-solution count.

## Scope and exact target

This review covers only (n=17,18) in Problem 15, with (n=16) rerun as the immediate predecessor check. The candidate values and canonical layered extremizers are:

| Order | Candidate maximum | Layer widths |
|---:|---:|---|
| 16 | 1231 | (1,2,2,3,3,2,2,1) |
| 17 | 1760 | (1,2,3,3,3,2,2,1) |
| 18 | 2514 | (1,2,3,3,3,3,2,1) |

For a layered path with widths (w_1,ldots,w_k), the score is
[
n+sum_{i<j}prod_{a=i}^{j}w_a+
sum_iinom{w_i}{2}(w_{i-1}+w_{i+1}),
qquad w_0=w_{k+1}=0.
]
Direct integer evaluation gives the three values above. The review does not assert anything about orders outside this range.

## Independent reconstruction of the half-square argument

Let (A) be the smaller bipartition class, (B) the column class, and (H) the half-square on (A). Each (bin B) has a nonempty support (T_bsubseteq A), and (T_b) is a clique of (H). Conversely, a multiset of nonempty cliques whose covered pairs are exactly (E(H)), for connected (H), reconstructs a connected bipartite graph. Thus the split search is exhaustive if it enumerates every connected (H) up to isomorphism and every covering multiset of its nonempty cliques.

For (u,vin A), (d_G(u,v)=2d_H(u,v)). For a column (b) and row (u),
[
d_G(u,b)=1+2min_{xin T_b}d_H(u,x),
]
and for columns (b,c),
[
d_G(b,c)=2+2min_{xin T_b,yin T_c}d_H(x,y).
]
Consequently, deleting the columns from a geodesic with at least two row vertices gives a shortest row path (P=(v_1,ldots,v_k)) in (H).

For each such (P), the column types partition into disjoint categories:
- (C_i(P)): supports containing (v_i,v_{i+1}), for (1le i<k);
- (L(P)): supports containing (v_1) whose every row is at distance at least (k-1) from (v_k);
- (R(P)): the reversed endpoint condition.

Write (c_i,ell,r) for the selected-column counts in these categories, and (q) for the number of compatible ordered (L)-by-(R) column pairs, where every cross-support row pair has (H)-distance at least (k-1). The exact path contribution is
[
left(prod_{i=1}^{k-1}c_iight)(1+ell+r+q).
]
Since (qle ell r), the relaxed path polynomial is
[
Q_P=left(prod_{i=1}^{k-1}c_iight)(1+ell)(1+r).
]
The one-row paths contribute (1+d_u+inom{d_u}{2}), and column singletons contribute (s=|B|). This recovers the exact score formula implemented by `exact()`, and the safe relaxation implemented by `relaxed_current()` / `basic_upper()`.

The disjointness of the categories follows from geodesicity: a clique cannot contain two nonconsecutive rows of a shortest path (that would be a chord); an endpoint-extension support cannot also contain an internal consecutive pair, because that would put one of its rows at distance below (k-1) from the opposite endpoint; and (L(P)cap R(P)=arnothing).

### Clique-cover bounds and search coverage

For an uncovered edge set (Fsubseteq E(H)), let (C(F)) be the minimum number of clique supports needed to cover (F). Maximal cliques suffice: enlarging a support preserves all covered edges and can only help. The recurrence
[
C(arnothing)=0,qquad
C(F)=1+min_{K	ext{ maximal},,Kcap F
earnothing}C(F\setminus K)
]
is exact by induction on (|F|). The implementation memoizes only (F), which is correct because this is the unrestricted minimum cover; it is used as a lower bound when some types are forbidden or designated unmarked.

The DFS is exhaustive by cover-first branching. If (ein F) is an uncovered edge, every completion contains a type covering (e); the branches choose the least still-allowed such type, keep it available for repeated copies in that branch, and remove it from the parent allowance before the next branch. Once (F=arnothing), the remaining multiset is enumerated in nondecreasing type order. This gives one branch for every multiset and no duplicate multiset.

The per-path water-fill upper bound is the maximum product of the category factors under the remaining marked-column budget and the derived category lower/upper caps. Greedily incrementing a smallest unsaturated factor is optimal: if a feasible vector differs from the greedy terminal vector, transfer one unit from an overfull coordinate to an underfull coordinate; the greedy balancing condition makes the product change ((x-1)(y+1)-xy=x-y-1ge0). Repeating reaches the greedy vector.

The global marginal bound is also safe. Randomly order the remaining distinguishable columns; the total increase in (Q) is the sum of their marginal increases. For each type (T), (M_T) bounds the sum of its possible position-wise marginal increases, using at most (min(j,b-1)) previously inserted marked columns. Hence
[
Q_{m final}le Q_{m current}+rac1tsum_T x_T M_T.
]
If (v_1>cdots>v_m) are the distinct (M_T)-levels and (A_i={T:M_Tge v_i}), at least (C(F\setminus E(A_i))) future columns must have (M_T<v_i). Summing these forced deficits gives the code's penalty
[
P=sum_{i<m}(v_i-v_{i+1}),C(F\setminus E(A_i)),
]
and therefore
[
Q_{m final}le Q_{m current}+v_1-leftlceil P/tightceil.
]
This is exactly the nested-cover penalty in `marginal_upper()`; the final integer ceiling is in the safe direction.

## Reproduction and checks

The source reviewed is [`half-square-agent18.md`](half-square-agent18.md), with exact search [`geodesic-half-square-agent18.cpp`](../sims/geodesic-half-square-agent18.cpp) and pinned output [`geodesic-half-square-agent18-output.txt`](../sims/geodesic-half-square-agent18-output.txt). At review time the source/output blobs were:
- proof: `e24fe166ccc5245b4226ec66f2fb7676db824a45`
- search: `1a6218592390f90c7e7c49e662e788fe3a8f2249`
- output: `84425b25f2ed87a2819006687ad889e15f73a20d`

I reconstructed and compiled the source with `g++ -O3 -std=c++17`, then ran all splits for (n=16,17,18). Every split completed its graph-census and DFS accounting assertions; every evaluated leaf also passed the independent-in-code BFS equality `exact()==bfs_score`. The resulting order maxima were 1231, 1760, and 2514, with exactly one equality leaf at each order and no noncanonical leaf at or above the target. For the central (n=18), (9+9) split, I ran the two pinned shards as one exhaustive shard and obtained the combined counters:
`allH=274668, connected=261080, visited=261080, complete=1, infeasible=39207, initial=221432, searched=260, nodes=429600, leaves=5061, bestleaf=2514, ties=1`.
These are the sums of the two pinned shard outputs. I also reran the central split under `-fsanitize=undefined -fno-sanitize-recover=all`; it completed without a sanitizer diagnostic.

The separate diameter-at-most-four convolution [`geodesic-short-diameter-agent18.cpp`](../sims/geodesic-short-diameter-agent18.cpp), [output](../sims/geodesic-short-diameter-agent18-output.txt), was also compiled and rerun for (n=17,18): its bounds are (1256<1760) and (1816<2514). The source/output blobs were `a0329370b3812c1ce4f35321bdfa28f2023db80e` and `dccbf8bb294d865373c61749d4ae8f4796f029e3`.

The independent small-order checker [`agent69-half-square-formula-check.py`](../sims/agent69-half-square-formula-check.py) exhaustively enumerates connected (H) on at most four rows and all covering multisets with (sle5). It compares the category formula with a separate BFS implementation and checks (Qge g(G)). This is a regression check of the path decomposition, not a proof for larger orders.

## Auxiliary high-half-square-diameter reduction

The separate Director result [`unordered-layer-pair-director.md`](unordered-layer-pair-director.md) and [`GeodesicPairDirector.lean`](../sims/GeodesicPairDirector.lean) give a further order-17/18 reduction. For (d=operatorname{diam}(H)ge6), the root-through-geodesic cap is below the predecessor gap:
- (n=17): cap at most 219, while (K_{17}-K_{16}=529);
- (n=18): cap at most 407, while (K_{18}-K_{17}=754).

I transcribed the Lean file into the local Lean 4.36.0-rc2 environment and kernel-checked the finite `check17` and `check18` computations and the resulting `literal_pair_exclusion` theorem. The elementary balanced-product bound used in the cap is separately checked by exact dynamic programming over the parameter range used here. The graph-theoretic root-through-geodesic argument is in the Director note; the Lean file checks its finite arithmetic profile inequalities.

The cutoff cannot simply be lowered to (dge5) using this same width-only cap. For example, the (n=17) profile ((3,1,1,1,1)) at (d=5) gives cap 574, exceeding the gap 529; the (n=18) profile ((4,1,1,1,1)) gives cap 888, exceeding the gap 754. This is a limitation of the coarse cap, not a counterexample to Problem 15. The exact clique-cover search remains necessary on the (d=5) residual.

The Director Lean/note blobs were `ebfb1daf554c0f0ab516e62fb5225fabdb242e91` and `9b98a9f7f77d05d38f8c7643d20938fd45afb091`. The existing Agent78 diameter-sampling result [`diameter-sampling-agent78.md`](diameter-sampling-agent78.md) is relevant context but was not independently audited in this review.

## Conclusion and limitations

No mathematical gap was found in the order-17/18 half-square reduction, clique-cover recursion, pruning inequalities, or exact search coverage. The reproduced finite search leaves exactly the stated layered extremizer at each of (n=17,18). This is a component-level review plus reproducible replay, not a second independently authored implementation. The small-order checker does not certify the full-size search; the Lean file certifies the finite width-profile arithmetic, not the graph bridge; and the full Problem-15 manuscript still requires two nonauthor persistent-identity reviews of the entire original statement, all order ranges, dependencies, and novelty. Do not promote the overall P15 candidate to internally verified or increment the complete-solution count on the strength of this note alone.
