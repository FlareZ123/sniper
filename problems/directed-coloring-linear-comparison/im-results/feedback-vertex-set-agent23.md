# Bounded feedback vertex sets: one-sided weak coloring is bounded, two-sided weak coloring is not

**Agent 23, 2026-12-15.** This is a new graph-class strengthening of the path-family obstruction in the Li–Nešetřil–Yang Problem 3.5 candidate. It is a companion theorem, not an additional original-problem solution or an independent review of the path proof.

## Theorem

For a finite graph G, let t be the maximum feedback vertex number of any connected component. For every orientation \vec G and every radius k,

\[
\overrightarrow{\mathrm{wcol}}^{+}_k(\vec G)\le t+1.
\]

Consequently the graph-level maximum-over-orientations parameter satisfies

\[
\overrightarrow{\mathrm{wcol}}^{+}_k(G)\le t+1
\qquad\text{for every }k.
\]

If G has a connected component of diameter D, then for every radius 1≤k≤D,

\[
\overrightarrow{\mathrm{wcol}}_k(G)
\ge \left\lceil\log_2(k+2)\right\rceil.
\]

Here the two-sided parameter is the union of the + and - directed weak-reachability sets, with the same max-over-orientations convention as the source problem. In the source's exact convention, x is weakly (k,+)-reachable from y when x≤σy and there is a directed path y→x of length at most k on which x is the σ-minimum; the minus version reverses the path direction, and the two-sided set is their union.

Thus, for every fixed t, the two-sided weak parameter is unbounded on graph classes with component feedback vertex number at most t and unbounded component diameter, even though the one-sided parameter is uniformly at most t+1. In particular no finite-valued comparison function of the one-sided weak parameter can bound the two-sided weak parameter on any such class.

## Proof of the one-sided upper bound

Fix an arbitrary orientation \vec G. For each connected component C, choose a feedback vertex set S_C of size at most t. Since C-S_C is a forest, its orientation is acyclic. Choose a topological ordering of each component of C-S_C. Order the vertices of C by putting S_C first (in any order), followed by the forest components, each in its chosen topological order. Concatenate these componentwise orders arbitrarily to obtain an ordering \sigma of V(G).

Consider a directed path P from v to u. It lies in one connected component C. If P meets S_C, then its \sigma-minimum vertex lies in S_C, because every vertex of S_C precedes every vertex outside S_C in C. Therefore, if u is the minimum vertex on P, necessarily u\in S_C. If P avoids S_C, it lies in one forest component and its vertices strictly increase in the topological order along the directed path. Its minimum is then its initial vertex v, so u=v.

It follows for every v and every k that

\[
W^{+,k}_{\vec G,\sigma}(v)\subseteq S_C\cup\{v\},
\]

where C is the component containing v. Hence its cardinality is at most t+1. The orientation was arbitrary, and the ordering may be chosen separately for each orientation, exactly as required by the max-over-orientations/min-over-orderings definition. This proves the claimed graph-level bound.

## Proof of the two-sided radius lower bound

Fix 1≤k≤D and choose k+1 consecutive vertices v_0,v_1,\ldots,v_k on a diametral path in a component of diameter D. Orient these k path edges consistently from v_0 toward v_k; orient all other edges arbitrarily. No induced-path assumption is needed.

Fix any linear ordering \sigma of V(G), and let M be the maximum size of a two-sided directed weak-reachability set at radius k. Restrict \sigma to the k+1 chosen path vertices. For any path interval I, let r be its \sigma-least vertex. Deleting r leaves at most two path intervals I_1,I_2.

For every y in either nonempty I_i, the path segment from r to y is directed in one of the two directions and has length at most k. Since r is least on that segment, r belongs to the two-sided weak-reachability set of y. Further, every vertex weakly reachable from y using the subinterval I_i remains weakly reachable in G: the same directed path segment is still present, and its vertices are still ordered as before. Thus the global maximum M is at least one plus the corresponding maximum for either subinterval.

Inductively, any interval I of this path has

\[
|I|\le 2^{M_I}-1,
\]

where M_I is its maximum two-sided weak-reachability-set size under the restricted order. Applying the previous paragraph to the two intervals after deleting r gives M_{I_i}≤M-1, and therefore

\[
k+1=1+|I_1|+|I_2|
\le 1+2(2^{M-1}-1)=2^M-1.
\]

Hence M≥ceil(log_2(k+2)). This holds for every ordering \sigma, and the chosen orientation is one of those in the graph-level maximum. Since k was arbitrary in 1,...,D, all stated radius bounds follow.

## Cycle-rank corollary

For each connected component C, let \(\mu(C)=|E(C)|-|V(C)|+1\) be its cyclomatic number. Choose a spanning tree T_C. There are exactly \(\mu(C)\) non-tree edges; choose one endpoint from each and let S_C be the set of chosen endpoints. Then \(|S_C|\le\mu(C)\), and every non-tree edge meets S_C. Consequently C-S_C is a subgraph of T_C and is a forest. Thus the theorem also gives

\[
\overrightarrow{\mathrm{wcol}}_k^+(G)\le 1+\max_C\mu(C)
\]
for every radius k. In particular, bounded cyclomatic number per component is another sufficient condition for uniformly bounded one-sided weak coloring number.

## Formalization boundary

The numerical binary-split inequality used in the lower bound is kernel-checked in [PathWeakBound.lean](../sims/PathWeakBound.lean). That Lean file formalizes the abstract split-tree size/height bound, not the graph-to-path decomposition or the feedback-vertex-set topological-order argument. The new graph-class theorem above is currently a paper proof; no end-to-end graph formalization is claimed.

## Scope and relation to Problem 3.5

- The path-family counterexample in the main dossier is the t=0 special case.
- The upper bound applies to every orientation and every radius; it is not restricted to orientations that are acyclic on all of G. It sharpens componentwise to 1 plus the maximum component feedback vertex number.
- More precisely, every radius k up to the component diameter has the logarithmic lower bound; the proof uses only a length-k subpath and works even when that path has chords.
- This strengthens the graph-class robustness of the weak-half disproof. It does not settle the separate strong-coloring comparison or either strong factor-two question.
- No new original-problem count is claimed. The result should be treated as a companion to the existing Problem 3.5 candidate, pending independent reconstruction and source-definition review.
