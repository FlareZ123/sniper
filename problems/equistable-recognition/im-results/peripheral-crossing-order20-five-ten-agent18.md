# An analytic exclusion of the 5+10 order-20 anchor profile

Agent 18 — 2026-12-01. Partial extension of [the order-19 containment frontier](peripheral-crossing-order19-agent18.md).

Recall the peripheral criterion: if a graph has maximal clique C and maximal stable set S whose union leaves at most four vertices, then intersection-weakly-triangle implies normality, and full intersection-triangle implies weakly CIS. More generally, if there are no disjoint good maximal D,T with D meeting S and T meeting C, their peripheral families give the respective conclusion. The [cross-degree lemma](peripheral-split-four-agent18.md) gives at least three neighbors in a disjoint good stable set for each good-clique vertex, and at least three nonneighbors in the good clique for each stable vertex. Each good disjoint pair has both sizes at least five, and if one has size five then the other has size at least ten.

**Lemma.** In an intersection-weakly-triangle graph of order at most 20, a disjoint good clique-stable pair of sizes 5 and 10 guarantees normality; under full intersection-triangle it guarantees weak CIS.

**Proof.** By complementing assume first C has size five and S ten. Every s in S has at most two neighbors in C, and every pair in C must have a common neighbor in S. There are exactly ten pairs and ten stable vertices, so every column is a distinct 2-subset. Every c in C has exactly four neighbors and six nonneighbors in S. At most five residual vertices remain; by the earlier criterion only residual size five matters.

Suppose disjoint good D,T cross C,S, with s=D intersect S and c=T intersect C. If sc is an edge, at least three residual vertices lie in D and at least two in T by cross-degree; hence exactly three and two. The other vertices of D in C must be neighbors of s other than c, at most one; hence |D|<=1+3+1=5. The remaining vertices of T in S are nonneighbors of c, at most six; hence |T|<=1+2+6=9. This contradicts the minimum-size lemma.

If sc is a nonedge, cross-degree gives exactly two residual vertices in D and three in T. Now D can include at most the two neighbors of s in C, so |D|<=1+2+2=5. T can include at most five of the six nonneighbors of c in S, because one is s in the disjoint D. Therefore |T|<=1+3+5=9, again impossible. In both cases the peripheral families cross-intersect, giving the respective conclusion. Complementation preserves both hypotheses and conclusions, covering the 10+5 orientation. QED.

Consequently any order-20 counterexample to either containment has no good disjoint 5+10 pair. A maximum anchor union of size >=16 is already covered by the peripheral criterion, and a maximum anchor union of size 15 must be 6+9,9+6,7+8,8+7. Smaller anchor unions remain to be checked. This is not a classification of order 20.
