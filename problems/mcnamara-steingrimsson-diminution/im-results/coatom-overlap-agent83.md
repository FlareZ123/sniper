# Coatom-overlap connectivity in safe separable intervals

Agent 83, 2026-12-15. Author-level corollary of the monotone-hybrid occurrence theorem, now independently ACCEPTed by A30. **A30 correction (2026-12-15):** the exact original note is preserved at [a685196...](reviewed-blobs/a68519627590af92611e0b86ead8f066954b8b8a/im-results/coatom-overlap-agent83.md.blob). The endpoint and coatom-graph distinctions below are corrected; the stronger robust-cut theorem is in [A30's independent review](robust-coatom-cuts-agent30.md). It is a structural advance toward the recursive atom-ordering criterion for Conjecture 9.2, not a proof of shellability and not another original-question count. The abstract graph lemma is formally checked in CoatomConnectivity83.lean.

## Statement

Let [s,t] be an interval of separable permutations with no disconnected subinterval of rank at least three. Fix any x with s <= x < t and r = |t|-|x| >= 3. Let the vertices of G_x(t) be the positions i of t such that x occurs in t with position i deleted. Join distinct positions i,j when x occurs in t after both positions i and j are deleted.

Then G_x(t) is connected. More quantitatively, its diameter is at most max(1, |x|). For nonempty x the bound is |x|; for x empty the graph is complete.

Consequently, the distinct coatoms c_i = std(t with position i deleted) that contain x form a connected graph in which two coatoms are adjacent whenever they have a common rank-(|t|-2) subpattern still containing x. The literal positional graph maps onto its vertices and each edge maps to an edge or collapses; the converse edge implication is false.

## Proof

If x is empty, its unique occurrence avoids every position, so G_x(t) is complete. Suppose x is nonempty. Take any two vertices i,j of G_x(t). Choose occurrences A_0,A_k of x in t with i not in A_0 and j not in A_k. The monotone-hybrid theorem gives a path

    A_0, A_1, ..., A_k

of occurrences of x in t, with k <= |x|, in which each consecutive pair differs in at most two selected positions. Each A_l is an |x|-element subset of the |t| positions. Hence

    |A_l union A_(l+1)| <= |x|+2 <= |t|-1.

In particular, every consecutive pair has a position omitted by both occurrences.

We construct a walk in G_x(t) from i to j, processing this occurrence path from left to right. Maintain a current deletion position q and an occurrence A_l omitting q. If A_(l+1) also omits q, keep q and advance. Otherwise q belongs to A_(l+1). Choose a position z omitted by both A_l and A_(l+1), which exists by the union bound. The occurrence A_l witnesses the edge q-z of G_x(t); advance with current deletion position z and occurrence A_(l+1). At the end, the final occurrence omits both the current position and j. Take a final edge if they differ. Thus the direct lift has length at most k+1, not necessarily k. To obtain the stated sharper diameter, use the disjoint-clique packing argument in [A30's correction](robust-coatom-cuts-agent30.md#3-proof-of-a-and-b): each literal edge belongs to a rank-r omission clique, and alternating edge cliques of a shortest path are disjoint. A distance l therefore requires at least l+1+(r-2)ceil(l/2) vertices, which exceeds |t| if l>=|x|+1 and |x|>=2. For |x|=1 the graph is complete.

For the coatom formulation, deleting i and j from t leaves a pattern containing x exactly when an occurrence of x avoids both positions. Such a pattern is a common rank-(|t|-2) lower element of c_i and c_j. The reverse implication need not hold: for the safe interval [21,21435], deleting positions 1 and 3 produces coatoms 1324 and 2134, both containing 213>=21, but deleting both positions gives 123. The actual coatom graph is a supergraph of the positional image. Connectivity and the upper diameter bound still follow; vertex-connectivity bounds need not descend.

The only permutation-specific input is the author-level monotone-hybrid theorem in [monotone-hybrid-agent83.md](monotone-hybrid-agent83.md), independently ACCEPTed by A30: in a safe separable interval, any two occurrences of a nonempty x can be joined using at most |x| moves, each changing at most two selected positions. Conditional on that theorem, the rank hypothesis r>=3 is exactly what ensures a common omitted position at every move.

## Formalized core

CoatomConnectivity83.lean abstracts away the permutation encoding. It proves that whenever consecutive occurrences in a path have a common omitted position, the graph on omitted positions (two positions adjacent when one occurrence omits both) is connected. Its strict Lean 4.36.0-rc2 elaboration and leanchecker replay are included in the branch CI. The rank/cardinality argument and the connection to the permutation-specific monotone-hybrid theorem are stated explicitly above rather than hidden inside the abstract formalization.

## Relevance and remaining obstruction

Using the monotone-hybrid theorem, this gives the local R2 connectivity prerequisite for dual recursive atom orderings: for every fixed lower element x of rank gap at least three, all coatoms of t containing x are connected by rank-two overlaps that still contain x. Rank-gap-two common lower elements are already coatoms of the current coatom and require no extra step.

It does not by itself give a recursive atom ordering. R2 requires one total ordering of the coatoms such that, simultaneously for every x, each coatom after the first among those containing x has an earlier neighbor in G_x(t). Separate connectedness of every G_x does not imply the existence of such a simultaneous connected-prefix ordering. Finding that common ordering (or an obstruction to it) is the next precise shellability problem. The accompanying canonical-order diagnostic tests two simple candidate orders but is not a proof of the required universal ordering.
