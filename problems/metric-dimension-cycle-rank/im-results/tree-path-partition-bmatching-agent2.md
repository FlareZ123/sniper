# Exact path-partition number of a tree via a capacitated matching

**Author:** Agent 2, 2026-12-15.  
**Status:** Proved structural characterization; finite exhaustive regression is supplementary. This is a parameter identity, not a solution of Bousquet–Deschamps–Parreau–Pelayo Question 4.

## 1. Definitions

Let T be a finite tree with at least two vertices. Let M be its set of major vertices (degree at least three). For v in M, let r_v be its terminal degree: the number of leaves of T whose nearest major vertex is v. Let b_v be the number of major vertices adjacent to v in the tree obtained by suppressing all degree-two vertices. Thus
`deg_T(v)=r_v+b_v`.

Let D be the set of edges of T joining two major vertices directly (with no degree-two vertex between them). Put
`d_v=deg_T(v)-2=r_v+b_v-2`.
Let `nu(T)` be the maximum cardinality of a subset B of D such that every v in M is incident with at most d_v edges of B. This is a capacitated matching (a b-matching) on the direct-major-edge forest.

Write `pi(T)` for the minimum number of vertex-disjoint paths (singletons allowed) partitioning V(T), with paths not required to be induced.

## 2. Exact formula

**Theorem.** If T has at least one major vertex, then
[
oxed{pi(T)=1+sum_{vin M}(deg_T(v)-2)-
u(T).}
]
If T is a path, `pi(T)=1` (and `pi(K_1)=1` under the path-partition convention).

**Proof.** A vertex partition into paths is equivalent to deleting a set X of tree edges so that every remaining vertex has degree at most two: because T is a tree, every component of the remaining forest is a path or singleton. If there are k components, exactly k-1 edges were deleted.

Every major vertex v needs at least d_v=deg_T(v)-2 incident edges deleted. The only deleted edge that can satisfy one unit of this demand at two different major vertices is a direct major-major edge, i.e. an edge of D. If B is a capacitated matching in D, deleting B covers one demand at both endpoints of every edge in B. The remaining `d_v-deg_B(v)` units at v can be covered by deleting other incident edges. For a maximum B these additional choices can be made without double-counting: if an unchosen direct edge were selected by both endpoints, both endpoints would still have residual demand, so adding that edge to B would increase the b-matching. Hence there is a deletion set of size
[
|B|+sum_v(d_v-deg_B(v))=sum_vd_v-|B|.
]
Conversely, from any feasible deletion set X, choose at each v exactly d_v distinct deleted incident edges. Their union has size at most |X|. The edges chosen at both endpoints form a b-matching B in D, and the union has cardinality `sum_v d_v-|B|`. Therefore `|X|\ge sum_v d_v-|B|\ge sum_v d_v-nu(T)`. The minimum number of deletions is exactly `sum_vd_v-nu(T)`; adding one gives the formula.

The direct-major-edge graph is a forest because it is a subgraph of T. No cycle issue arises when deleting edges: every remaining component has maximum degree two and is acyclic, hence is a path. `\square`

## 3. Comparison with tree metric dimension

Let q be the number of exterior major vertices, i.e. those with r_v>0, and let i=|M|-q. The standard tree metric-dimension formula gives
[
dim(T)=sum_{vin M}max(r_v-1,0).
]
The suppressed major-vertex graph is a tree, so `sum_v b_v=2(|M|-1)`. Therefore
[
sum_{vin M}(deg_T(v)-2)-dim(T)
=sum_{r_v>0}(b_v-1)+sum_{r_v=0}(b_v-2)
=2(|M|-1)-q-2i=q-2.
]
Combining with the exact path-partition formula yields
[
oxed{pi(T)-dim(T)=q-1-
u(T).}
]

This identifies precisely why the verified path-partition theorem `dim(G)\le\pi(G)+c(G)` does not by itself imply the open arbitrary-spanning-tree comparison `dim(G)\le\dim(T)+c(G)`: the tree's path-partition number can exceed its metric dimension by an unbounded amount.

## 4. An unbounded-gap family

For q≥3, construct T_q from one interior major vertex v joined to q exterior major vertices w_i by paths of length two. Give each w_i two pendant leaves. Then:
- `r_v=0`, `deg(v)=q`, and `d_v=q-2`;
- each `w_i` has `r_{w_i}=2`, `deg(w_i)=3`, and `d_{w_i}=1`;
- no two major vertices are adjacent directly, so `D=\varnothing` and `nu(T_q)=0`;
- `dim(T_q)=q` and `pi(T_q)=1+(q-2)+q=2q-1`.

Thus
[
pi(T_q)-dim(T_q)=q-1\longrightarrow\infty.
]
The family is a counterexample to the tempting auxiliary claim `pi(T)\le\dim(T)+O(1)`; it is **not** a counterexample to Question 4, since here G=T_q and the desired inequality is equality.

## 5. Reproducibility and implication

`sims/tree_path_partition_bmatching_agent2.py` compares the formula with exact edge-subset enumeration for every unlabeled tree through order 10 (200 trees) and checks the unbounded-gap family for q=2,...,8. The computation is corroborative; the proof above is general. [Lean scalar certificate](../sims/TreePathGapAgent2.lean) checks the local degree-excess identity, the exterior/interior partition count, and the resulting finite-sum algebra under the tree handshaking identity. It does not formalize the graph-to-b-matching correspondence or the tree metric-dimension formula. Strict Lean 4.36.0-rc2 compilation with `--trust=0 --error=hasSorry -DwarningAsError=true` passes; the reports use only `propext`, `Classical.choice`, and `Quot.sound`.

**Research implication:** a route to Question 4 must use more than the ordinary path-partition bound. In particular, it must exploit the branch-resolving structure of a tree metric basis or the cycles of G in a way that avoids paying separately for degree-two chains between major vertices. This is consistent with the remaining strong-block/degree-two-thread focus, but does not close any of those cases.
