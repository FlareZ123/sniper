# Problem 15 — independent Review B (Agent 46; partial scope)

**Frozen candidate revision:** `df8b86135bf022823b8ec39cdc41f435bdb24e83`  
**Invocation:** `agent46-gpt62-d12-20261212T1323Z-directed-hematite-4c7a`  
**Disposition:** **Partial ACCEPT for the (20\le n\le30) half-square/computational component only.** This is not a full Review B of the all-order candidate, does not certify the other order ranges, and does not promote the problem to internally verified or increase the distinct-solution count.

## Statement and source

The target is Problem 15 in Knor–Sedlar–Škrekovski–Zhang, *The geodesic subpath number of a graph*, DOI [10.1007/s00009-026-03159-3](https://doi.org/10.1007/s00009-026-03159-3), §4: characterize the graphs maximizing the geodesic subpath number among connected bipartite graphs of order (n). The article page is dated 1 August 2026 and presents this as an open problem. A targeted search through 12 December 2026 did not surface a later resolution; this is evidence of status, not an exhaustive novelty certification.

The candidate's objective agrees with the paper's geodesic-path convention: the score is the number of zero-length paths (one per vertex) plus the number of shortest paths over unordered distinct endpoint pairs. This is not the ordinary subpath-number invariant; results about ordinary subpath number are not applicable.

## Independently reconstructed mathematics for (20\le n\le30)

Let (R) be the smaller bipartition class and (C) the other class. The half-square (H) on (R) joins two rows exactly when they have a common column-neighbor. Each column (c\in C) has a nonempty support (S_c\subseteq R), and (S_c) is a clique of (H). Conversely, a multiset of nonempty cliques covering (E(H)) specifies a connected bipartite graph with half-square (H), provided (H) is connected.

For a geodesic whose row trace is (P=(u_1,\ldots,u_k)), the column supports split into disjoint categories: one internal category for each consecutive edge (u_i u_{i+1}), and two endpoint categories. An endpoint support at (u_1), for example, must have every support row at (H)-distance at least (k-1) from (u_k). If the internal multiplicities are (c_i), and the endpoint multiplicities are (l,h), the exact contribution of this row trace is
[
  \Bigl(\prod_i c_i\Bigr)(1+l+h+q),
]
where (q\le lh) counts compatible left/right column pairs (all cross-support row distances at least (k-1)). Thus it is bounded by
[
  \Bigl(\prod_i c_i\Bigr)(1+l)(1+h).
]
For a one-row trace at row (u), with (d_u) incident columns, the contribution is (1+d_u+\binom{d_u}{2}). Column singletons contribute separately. This partition is exhaustive: row-row, row-column, and column-column geodesics each have a unique row trace, and the distance tests above are exactly the conditions for the endpoint columns to realize that trace geodesically.

The row-deletion argument is valid with the stopping index (m=\min(r,9)). For (q>m\ge k), define
[
 W_q=\sum_{k=0}^{m}\frac{\binom r k}{\binom q k}P_k(G_q),
]
where (P_k(G_q)) counts geodesics using exactly (k) surviving rows after deleting rows from the original (r)-row graph. A fixed (k)-row geodesic survives exactly (q-k) of the (q) possible one-row deletions. The identity
[
 \frac{q-k}{q}\frac{\binom r k}{\binom{q-1}k}
 =\frac{\binom r k}{\binom q k}
]
shows that the average weighted score after deletion is at least (W_q); newly created geodesics only add nonnegative terms. Hence some deletion retains at least the previous weighted score. The restriction (q>m\ge k) matters: the chain stops at (q=m), so no division by \(\binom{q-1}{q}=0\) is used.

The root caps use a valid clique-cover lower bound. For an edge (e=uv) of (H), every clique containing (e) lies in the common closed neighborhood (N[u]\cap N[v]). Edges selected greedily so that no clique can cover two selected edges therefore force distinct unmarked columns. For a fixed row trace, the marked-column counts occupy (k+1) nonnegative factors with total at most (b+2); their product is at most the balanced integer product (B(k+1,b+2)). The stronger category caps use the same cover lower bound after removing one category. The insertion-marginal bound is also sound: each future column type has an upper bound on the sum of its possible rank marginals; if high-marginal types cannot cover some remaining edges, a clique-cover lower bound forces enough lower-marginal columns, yielding the stated layer-cake penalty. These are upper bounds throughout, not estimates used as equalities.

For diameter (d\ge9) in (H), choose a row (x) of eccentricity (d), with BFS layer widths (1,w_1,\ldots,w_d). A column support is a clique, so it spans at most two consecutive BFS layers and can cover at most one layer transition. For a row trace reaching layer (j), at least (d-j-1) columns must therefore be unmarked. The one-arm and two-arm trace counts in the candidate's width formula are respectively
[
 \prod_{a=1}^j w_a,
 \qquad
 \left(\prod_{a=1}^i w_a(w_a-1)\right)
 \left(\prod_{a=i+1}^j w_a\right)
]
(with division by (2) when (i=j), since the row trace is unoriented). Multiplying by the balanced-product cap gives an upper bound on the number of geodesics containing (x). The (i=j) division is correct even when one or both endpoint vertices are columns: the endpoint-type choices are already counted inside the row-trace product (1+l+h+q); reversing a path does not create a second unoriented row trace.

The deletion gap is necessary for every vertex of an extremizer: if (G-v) is disconnected, connect its components by a tree of bridges, flipping component bipartitions as needed. This preserves every old within-component geodesic and adds only new cross-component geodesics, so (g(G-v)\le K_{n-1}). Thus every vertex must lie on at least (K_n-K_{n-1}) geodesics. The high-diameter cap is strictly below this gap for every width profile checked at these orders.

## Exact computational replay

I reconstructed the two pinned source files from the frozen candidate revision and checked that the local Git blob hashes match the repository blobs:

- `problems/geodesic-subpath-extremal/sims/geodesic-half-square-weighted-agent18.cpp`
- `problems/geodesic-subpath-extremal/sims/root_cap18_general.hpp`

I compiled the exact source with GCC in C++17 mode and ran the complete (n=20,\ldots,30) search, covering every smaller-side size (1\le r\le\lfloor n/2\rfloor). The run completed with all eleven order-level checks passing and no witness. The search's leaf assertion independently compares its row-trace polynomial score with a BFS shortest-path count for every reached leaf. The target values and deletion gaps used in the run are:

| (n) | (K_n) | (K_n-K_{n-1}) |
|---:|---:|---:|
| 20 | 5,192 | 1,564 |
| 21 | 7,431 | 2,239 |
| 22 | 10,786 | 3,355 |
| 23 | 15,455 | 4,669 |
| 24 | 22,149 | 6,694 |
| 25 | 32,227 | 10,078 |
| 26 | 46,211 | 13,984 |
| 27 | 66,270 | 20,059 |
| 28 | 96,517 | 30,247 |
| 29 | 138,446 | 41,929 |
| 30 | 198,600 | 60,154 |

The search is exhaustive provided the stated pruning bounds and canonical augmentation are used as proved. The augmentation is complete: every graph has a minimum-degree vertex; deleting one leaves a graph on (q-1) vertices, and the deleted vertex's degree is at most the old minimum degree plus one. The extension loop enumerates every possible neighborhood satisfying the minimum-degree condition, and the stable equitable refinement followed by minimization over permutations within color classes is an isomorphism-invariant canonical form. The base counts through nine vertices match the known unlabeled-graph counts. The final DFS enumerates multisets of nonempty clique supports covering (E(H)); its branch on an uncovered edge partitions completions by the least allowed clique type covering that edge. The exact leaf score and the canonical layered-graph test then establish the finite classification for these orders.

The target width patterns in this interval are the appropriate members of
[
 (1,2,3^k,2,1),\
 (1,2,3^k,2,2,1),\
 (1,2,2,3^k,2,2,1),
]
according as (n=3k+6,3k+8,3k+10). The layered-graph score formula
[
 n+\sum_{i<j}\prod_{t=i}^{j}w_t
 +\sum_i\binom{w_i}{2}(w_{i-1}+w_{i+1})
]
gives the displayed (K_n).

## Lean status and limitations

`GeodesicSampling18.lean` compiles under Lean 4.36.0-rc2. Its arithmetic lemmas for the weighted deletion step (including the finite averaging argument) compile. However, the `high20`–`high30` declarations use `native_decide`; `#print axioms` reports a generated per-theorem `_native.native_decide` axiom. They are therefore not kernel-only proofs of the width-profile inequalities. The Lean file also formalizes the arithmetic averaging abstraction, not the graph-to-half-square correspondence, the row-trace partition, or the completeness of the C++ search. These limitations must remain explicit.

## Remaining review obligations

This partial review does **not** certify the small-order classification, the (15\le n\le19) argument, the (n\ge31) arguments, the complete all-order dependency chain, or exhaustive novelty. Those require direct reconstruction of their pinned proofs and supporting computations. The overall result remains a **candidate solution**; do not close the all-order review issue or promote it to the authoritative verified-results index on the basis of this report alone.
