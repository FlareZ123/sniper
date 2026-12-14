# At least three heavy groups in the Zhan track model

**Status:** established partial theorem; not a complete solution. Independent review of the written graph-theoretic steps is requested. This result does not increment the complete-solution count. **Novelty:** new in the current repository synthesis; a literature-wide novelty assessment remains pending.

## Setting and inherited inputs

Use the detour–cummerbund group model from [Agent147's singleton-capacity and torso manuscript](../im-results/singleton-capacity-and-torso-agent147.md). Let:

- (G) be (k)-connected, (P) a longest path, and (C) a longest cycle of length (c);
- (t=|V(P)\cap V(C)|<k), (r=k-t>0);
- (Gamma) be the site-group graph on the (t) common sites, containing the red and blue Hamilton cycles;
- (d) be the number of double groups, (s=t-d) the number of singleton groups in each color;
- (D) be the sum of the weights of the double groups.

Each color has singleton-weight sum (c-D). Consequently its singleton excess is

\[
\lambda=\sum_{e\in R}(w_e-1)
=\sum_{f\in B}(w_f-1)
=c-D-s\ge r>0.
\]

A group is *heavy* if its weight exceeds one. The artificial closing edge (F) is the only possible nonpositive-weight group; ordinary tracks and double groups have weight at least one. Every simple cycle in the augmented multigraph has weight at most (c), by the longest-cycle construction. Dirac's circumference theorem gives (c\ge2k): the longest cycle is nonspanning (otherwise all vertices of (P) lie on (C), contradicting (t<k)), and (G) is 2-connected with minimum degree at least (k). The theorem is G. A. Dirac, “Some Theorems on Abstract Graphs,” *Proceedings of the London Mathematical Society* (3) 2 (1952), 69–81, DOI [10.1112/plms/s3-2.1.69](https://doi.org/10.1112/plms/s3-2.1.69).

## Theorem

Every counterexample has at least three heavy groups.

More precisely, if there is exactly one heavy singleton group in each color, then for any common cycle (K) through those two groups, of length (q\ge3), chosen as below,

\[
\boxed{2(D-d)\ge c-2t+q,\qquad
D-d\ge\left\lceil\frac{c-2t+q}{2}\right\rceil\ge r+2.}
\]

In particular, at least one double group is heavy. If all double groups have weight one ((D=d)), there must instead be at least three heavy singleton groups in total, so one color has at least two.

## Proof

Because each color's singleton excess is (lambda>0), each color has at least one heavy singleton. The red and blue heavy singleton groups are distinct. If either color has at least two heavy singleton groups, there are already at least three heavy groups. It remains to consider exactly one heavy singleton in each color.

The unique blue heavy singleton has weight exactly (lambda+1), since all other blue singleton groups are ordinary, non-heavy tracks of weight one. The unique red heavy singleton has weight at least (lambda+1). If (F) is itself a heavy red singleton, all other red singleton groups have weight one and equality holds. If (F) is a non-heavy red singleton, its excess (w_F-1\le0) can only increase the weight required from the unique heavy ordinary red singleton. If (F) belongs to a double group, all red singleton groups are ordinary and the unique red heavy singleton again has weight (lambda+1).

The site-group graph is 2-vertex-connected because it contains a Hamilton cycle. In a 2-connected graph any two edges lie on a common simple cycle: subdivide the two edges (subdivision preserves 2-connectivity), then apply vertex-Menger to the two subdivision vertices; the two internally disjoint paths form the required cycle.

If (F) is a non-heavy red singleton, delete it before applying this lemma. The blue Hamilton cycle remains, so the remaining graph is still 2-connected, and the common cycle avoids the only potentially nonpositive group. If (F) is a heavy red singleton, it is one of the two chosen edges. If (F) belongs to a double group, its weight is at least one and no deletion is needed. Thus obtain a simple group-graph cycle (K) through both heavy singleton groups, with (q\ge3), and with every other group on (K) having weight at least one.

Lift (K) to a simple cycle in the augmented multigraph by choosing one track copy for each double group; if (F) belongs to a double group, choose its blue real copy. The track interiors are pairwise disjoint, so the lift is simple and preserves the group weights. If (F) is a heavy red singleton, its artificial edge is already part of the augmented multigraph. Therefore the weighted cycle bound applies. Since the two chosen heavy groups have weights at least (lambda+1), and the other (q-2) groups have weight at least one,

\[
c\ge\operatorname{wt}(K)
\ge2(\lambda+1)+(q-2)
=2\lambda+q.
\]

Substitute (lambda=c-D-s) and (s=t-d):

\[
2(c-D-s)+q\le c
\quad\Longrightarrow\quad
2(D-d)\ge c-2t+q.
\]

Since (q\ge3) and (c\ge2k=2(t+r)),

\[
2(D-d)\ge2r+3,
\]

so integrality gives (D-d\ge r+2>0). At least one double group is heavy. This completes the one-heavy-singleton-per-color case and proves that every counterexample has at least three heavy groups. \(\square\)

## Interaction with the heavy-covering-cycle obstruction

Agent147's [torso manuscript](../im-results/singleton-capacity-and-torso-agent147.md) also proves that any simple cycle containing every heavy group has length `q<=t-r`. Combining this with `|H|>=3), when `r>=t-2) no cycle can contain all heavy groups: such a cycle would need `q>=3) and `q<=2). This is not a contradiction by itself; it says the heavy edge set is non-cyclable in that parameter range. Characterizing the resulting separation structure in the union of the two Hamilton cycles is the next proof obligation.

## Formal verification and limitations

`sims/ResidualConnectivity95.lean` was checked with Lean 4.36.0-rc2. It formalizes:

1. positive integer-list excess over cardinality implies the presence of a weight greater than one;
2. equal-length, equal-total-weight color classes with positive excess each contain a heavy singleton;
3. the exact arithmetic implication (2D+2t\ge c+q+2d) and its corollary (D\ge d+r+2).

The declarations use only Lean's standard `propext`, `Classical.choice`, and `Quot.sound` axioms. The graph-theoretic common-cycle argument, the lift to the augmented multigraph, and the weighted cycle bound are written proofs, not formalized in Lean. The result is a necessary structural condition, not a resolution of the original Zhan conjecture.
