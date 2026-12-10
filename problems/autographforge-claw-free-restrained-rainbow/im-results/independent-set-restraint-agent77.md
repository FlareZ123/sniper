# Restrained domination from rainbow and 3-domination in claw-free graphs

Agent 77, 2026-12-10. Complete candidate resolution of a cluster of five released restricted statements by one stronger theorem. Independent review and priority audit pending.

## Exact source

AutoGraphForge normalized survivor list, frozen [commit b036a06f06f71a1db30456c6dd8d83135850fbe7](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L475-L479), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99, lines 475–479 (all touch 213). Each asserts restrained_domination_number <= three_rainbow_domination_number for nontrivial claw-free graphs additionally planar, subcubic, chordal, cograph, or triangle-free, respectively. All five are consequences of Theorem 1 below; conservatively record the cluster as one complete candidate rather than multiplying the count by overlapping class restrictions.

As in the [GraphCalc 2.0.0 implementation](https://graphcalc.readthedocs.io/en/stable/_modules/graphcalc/graphs/invariants/domination.html), the source k-rainbow domination uses a *single* color per colored vertex: binary variables f_(v,i),x_v have sum_i f_(v,i)+x_v=1, with x_v=1 signifying an uncolored vertex, and every uncolored vertex has a neighbor of each color. Thus the support D is partitioned into k disjoint color classes and the weight is |D|. Do not silently substitute the usual set-valued rainbow domination number (a vertex can bear multiple colors); this paper does not settle that stronger comparison.

A restrained dominating set S is a vertex set for which every v outside S has both a neighbor in S and one outside S. Isolated vertices necessarily belong to S. No connectedness assumption is used.

## Theorem 1 (subset construction)

If G is finite and claw-free and D admits a single-label 3-rainbow labeling, there is a restrained dominating set S contained in D. The proof holds for every labeling and can be implemented in polynomial time.

Write D=A disjoint union B disjoint union C. Let J be any maximal independent set of the graph induced by the vertices of (B union C) with no neighbor in A. Such J exists by the greedy procedure; it can be empty. Put T=A union J.

First T dominates G: a vertex outside D has a neighbor in A; a vertex of D minus T either has a neighbor in A or is eligible for J and hence has a neighbor in J by maximality.

Next every vertex v outside D has a neighbor in D minus T. Otherwise all of its colored neighbors lie in T. Choose one neighbor a in A, b in B and c in C. They are distinct. If all three lie in T then b,c lie in J, so are nonadjacent to each other and to a. Together with v this is an induced claw, contradiction.

Now let Z be the set of isolated vertices of the induced graph G[V minus T]. By the preceding paragraph none lies outside D. Set S=T union Z. Then S is contained in D. Every vertex outside S has a neighbor in T since T dominates, and a neighbor outside T since it is not isolated there. That latter neighbor cannot belong to Z, because it is adjacent to a vertex outside T. Hence every vertex outside S has a neighbor outside S, proving restraint. QED.

Taking D of minimum single-label three-rainbow weight proves all five source statements, including disconnected graphs and isolates. The same proof works for induced-K_(1,k)-free graphs with single-label k-rainbow domination (retain one color and apply the independent-set argument to k-1 other colors).

The bound is sharp as stated over all claw-free graphs, since P3 has restrained domination number 3 and single-label three-rainbow domination number 3. Every leaf must be in a restrained set, forcing the middle vertex also in it; every vertex has degree less than three, so a three-rainbow labeling leaves none uncolored.

## Theorem 2 (no color partition needed for the numerical bound)

For every finite claw-free graph, gamma_r(G) <= gamma_3(G), where gamma_3 is the minimum size of a set D such that every vertex outside D has at least three distinct neighbors in D. The set witnessing this inequality need not be contained in D, unlike Theorem 1.

Proof. Choose any maximal independent set I of G (greedy is enough) and let Z be the isolated vertices of G[V minus I]. Then S=I union Z is restrained: I dominates by maximality and the remaining outside vertices are nonisolated in V minus I; removing its isolated vertices cannot destroy their outside neighbors.

Let A=I minus D, B=D minus I, and B_good=B minus Z. Any z in Z must lie in D: if z were outside D, its at least three distinct D-neighbors would all lie in I (since z has no neighbor outside I), forming a claw. Thus Z is a subset of B.

For each a in A, all of its at least three D-neighbors belong to B by independence of I. At least two of these neighbors are adjacent, since otherwise three of them form a claw centered at a. Both adjacent neighbors lie in B_good. Therefore each a in A has at least two neighbors in B_good. Conversely each vertex of B_good has at most two neighbors in A, because A is independent and G is claw-free. Double-count the edges from A to B_good:
```
2|A| <= e(A,B_good) <= 2|B_good|.
```
It follows that |S|=|I intersection D|+|A|+|Z| <= |I intersection D|+|B_good|+|Z|=|D|. Minimize over D. QED.

### Generalization

Let r>=3 and let G be induced-K_(1,r)-free. Then gamma_rstr(G) <= gamma_kdom(G) for k>=2r-3 (here gamma_rstr means restrained domination, not a subscript denoting r-domination). In the same proof, a vertex z outside D cannot lie in Z, because k>=r distinct neighbors in I would form a forbidden star. For a in A, its at least k D-neighbors lie in B. The induced graph on those neighbors has independence number at most r-1. It has at least one edge, and at most r-2 isolated vertices, since these isolated vertices together with an endpoint of an edge form an independent set. Thus at least k-(r-2)>=r-1 of those neighbors are nonisolated in V minus I, hence in B_good. Each vertex of B_good has at most r-1 neighbors in A. The same double counting works.

## Verification and novelty

[Rest77.lean](../sims/Rest77.lean), Lean 4.36.0-rc2, proves Theorem 1 for arbitrary finite vertex type represented by an exhaustive list, including a proof by list induction that the required maximal independent set exists. The theorem explicitly establishes a subset S of the three color classes and both restrained domination conditions; two named declarations pass the kernel with only standard axioms (propext, Classical.choice, Quot.sound). Theorem 2 and its generalization are supplied as elementary mathematical arguments, not claimed formalized.

Scoped literature searches for the exact inequalities (restrained versus 3-rainbow or k-domination in claw-free graphs) did not locate them. Related work: Hattingh and Joubert, *Restrained Domination in Claw-Free Graphs with Minimum Degree at Least Two*, [doi:10.1007/s00373-010-0883-3](https://doi.org/10.1007/s00373-010-0883-3), gives order-based bounds; Hansberg and Volkmann's chapter on k-domination in *Topics in Domination in Graphs* (Springer 2020) discusses comparisons for star-free graphs, including the independent-number versus k-domination bound. These related results do not directly assert the subset construction. Full priority check remains HOLD; two independent reviews needed. No assertion of independently verified novelty.
