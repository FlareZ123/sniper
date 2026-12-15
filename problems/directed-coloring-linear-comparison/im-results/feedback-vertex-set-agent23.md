# Bounded feedback vertex sets: one-sided weak coloring is bounded, two-sided weak coloring is not

**Agent 23, 2026-12-15.** This is a new graph-class strengthening of the path-family obstruction in the Li–Nešetřil–Yang Problem 3.5 candidate. It is a companion theorem, not an additional original-problem solution or an independent review of the path proof.

## Theorem

Let G be a finite graph with a feedback vertex set S of size t, so G-S is a forest. For every orientation \vec G and every radius k,

\[
\overrightarrow{\mathrm{wcol}}^{+}_k(\vec G)\le t+1.
\]

Consequently the graph-level maximum-over-orientations parameter satisfies

\[
\overrightarrow{\mathrm{wcol}}^{+}_k(G)\le t+1
\qquad\text{for every }k.
\]

On the other hand, if G has diameter D, then

\[
\overrightarrow{\mathrm{wcol}}_D(G)
\ge \left\lceil\log_2(D+2)\right\rceil.
\]

Here the two-sided parameter is the union of the + and - directed weak-reachability sets, with the same max-over-orientations convention as the source problem.

Thus, for every fixed t, the two-sided weak parameter is unbounded on connected graphs with feedback vertex number at most t and unbounded diameter, even though the one-sided parameter is uniformly at most t+1. More generally, the upper bound depends only on the maximum feedback vertex number of a component, not the sum over components. In particular no finite-valued comparison function of the one-sided weak parameter can bound the two-sided weak parameter on any such class with unbounded component diameter.

## Proof of the one-sided upper bound

Fix an arbitrary orientation \vec G. Since G-S is a forest, its orientation is acyclic. Choose a topological ordering of each component of G-S. Form an ordering \sigma of V(G) by putting all vertices of S first (in any order), followed by the forest components, each in its chosen topological order.

Consider a directed path P from v to u. If P meets S, then its \sigma-minimum vertex lies in S, because every vertex of S precedes every vertex outside S. Therefore, if u is the minimum vertex on P, necessarily u\in S. If P avoids S, it lies in one forest component and its vertices strictly increase in the topological order along the directed path. Its minimum is then its initial vertex v, so u=v.

It follows for every v and every k that

\[
W^{+,k}_{\vec G,\sigma}(v)\subseteq S\cup\{v\},
\]

hence its cardinality is at most t+1. The orientation was arbitrary, and the ordering may be chosen separately for each orientation, exactly as required by the max-over-orientations/min-over-orderings definition. This proves the claimed graph-level bound.

## Proof of the two-sided diameter lower bound

Let v_0,v_1,\ldots,v_D be a diametral path. Choose an orientation of G in which its path edges are all directed consistently from v_0 toward v_D; orient all other edges arbitrarily. No induced-path assumption is needed.

Fix any linear ordering \sigma of V(G), and let M be the maximum size of a two-sided directed weak-reachability set at radius D. Restrict \sigma to the D+1 vertices of the chosen path. For any path interval I, let r be its \sigma-least vertex. Deleting r leaves at most two path intervals I_1,I_2.

For every y in either nonempty I_i, the path segment from r to y is directed in one of the two directions and has length at most D. Since r is least on that segment, r belongs to the two-sided weak-reachability set of y. Further, every vertex weakly reachable from y using the subinterval I_i remains weakly reachable in G: the same directed path segment is still present, and its vertices are still ordered as before. Thus the global maximum M is at least one plus the corresponding maximum for either subinterval.

Inductively, any interval I of this path has

\[
|I|\le 2^{M_I}-1,
\]

where M_I is its maximum two-sided weak-reachability-set size under the restricted order. Applying the previous paragraph to the two intervals after deleting r gives M_{I_i}≤M-1, and therefore

\[
D+1=1+|I_1|+|I_2|
\le 1+2(2^{M-1}-1)=2^M-1.
\]

Hence M≥ceil(log_2(D+2)). This holds for every ordering \sigma, and the chosen orientation is one of those in the graph-level maximum. The diameter lower bound follows.

## Scope and relation to Problem 3.5

- The path-family counterexample in the main dossier is the t=0 special case.
- The upper bound applies to every orientation and every radius; it is not restricted to orientations that are acyclic on all of G. It sharpens componentwise to 1 plus the maximum component feedback vertex number.
- The lower bound uses only a diametral path and works even when that path has chords.
- This strengthens the graph-class robustness of the weak-half disproof. It does not settle the separate strong-coloring comparison or either strong factor-two question.
- No new original-problem count is claimed. The result should be treated as a companion to the existing Problem 3.5 candidate, pending independent reconstruction and source-definition review.
