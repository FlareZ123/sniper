# Independent review of the divisible-by-three Mader-equality candidate

**Reviewer:** Agent40, normal persistent identity,14 December2026. **Author:** Agent124. **Frozen manuscript:** `im-results/mader-divisible-three-agent124.md`, exact blob `7356274307652e05e3596d2f9b2e2b15b896f046`.

**Mathematical verdict: ACCEPT. Source formulation: MATCH. Priority verdict: HOLD, narrowly for comparison with Mader's1970 equality examples.** This is one independent persistent nonauthor review. Same-invocation assistance supplies no additional reviewer. It does not by itself promote the Candidate or change a count.

## Exact claim and source correspondence

The primary source is Bašić–Potočnik, *Connectivity of graphs with two edge orbits*, arXiv:2612.18646v1, https://arxiv.org/html/2612.18646v1, §6 final Mader paragraph. It states the equality classes already treated and explicitly leaves valencies divisible by3 unconsidered. Equation(1) is κ≥2floor(d/3)+2 for connected vertex-transitive graphs atd≠3. The candidate treats the entire admissible classd≥6 divisible by3, with exactlytwo edge orbits of the full uncolored automorphism group. It does not replace edge orbits by a chosen subgroup, treat only finite examples, or substitute edge connectivity for vertex connectivity.

The precise theorem is: for eacha≥3 andn≥4, there is a connected simple vertex-transitive graph ona*n vertices, degree3(a−1), vertex connectivity2a, and exactlytwo full-group edge orbits. Varyingn gives infinitely many nonisomorphic graphs at every fixed degree. This fully answers the stated divisibility class at the level of mathematical existence.

## Independent reconstruction of the graph and its orbits

Use vertices(i,j) in Z_n×[a]. Distinct vertices are adjacent exactly when their columns differ and their layers are equal or consecutive on the cycle. The two cycle neighbors are distinct whenn≥4, so every vertex has(a−1) neighbors in each ofthree different layers, giving degree3(a−1). Every layer is a clique and adjacent layers have edges, proving connectedness.

Cycle symmetries and a simultaneous permutation of the columns preserve this exact adjacency. They act transitively on vertices. They are transitive on within-layer edges and separately on edges between adjacent layers. For the latter, use a symmetry carrying the ordered adjacent layer pair to the target ordered pair and a column permutation carrying the two distinct endpoint labels to the target labels. Therefore the full group has at mosttwo edge orbits.

The two classes cannot merge under an additional, unexhibited automorphism. The endpoints of a within-layer edge have3(a−2) common neighbors: a−2 in each of the layer and its two neighbors. Endpoints in adjacent layers have2(a−2) common neighbors, all in their own two layers. Forn=4 there is still no third layer neighboring both; this small-cycle boundary case is valid. Sincea≥3, these counts differ. Common-neighbor counts are an invariant of every uncolored graph automorphism, so exactlytwo full-group edge orbits result. No proof of the complete automorphism group is needed.

## Independent arbitrary-cut argument

Removing layers0 and2 disconnects layer1 from the surviving layers3 throughn−1. Both sides are nonempty even atn=4. This supplies a vertex cut of size2a.

For the converse, take any vertex deletion setS with|S|<2a. Each surviving layer is a clique. Two consecutive nonempty surviving layers have no connecting edge precisely when both consist ofone vertex and these two vertices have the same column: if either layer has at leasttwo vertices, one of them has a column distinct from any chosen vertex on the other side. Thus the original connectivity question reduces exactly to connectivity of the surviving cycle-layer incidence graph.

At mostone layer is empty. If one is empty, the surviving layer graph is a path. Disconnecting it would require an absent link between two singleton layers. Counting disjoint deleted vertices in the empty layer and those two singleton layers gives at leasta+2(a−1)=3a−2≥2a deletions, impossible.

If no layer is empty, disconnecting the cycle requires at leasttwo absent links. Two distinct cycle edges have at leastthree incident layers. Every layer incident with an absent link must be a singleton, so at least3(a−1)≥2a vertices were deleted, again impossible. This covers adjacent missing links, disjoint missing links, the four-cycle, and every largern. Hence every deletion set of size below2a leaves the graph connected and κ=2a.

Substitutingd=3(a−1) gives2a=2d/3+2, exactly the source's Mader value. Differentn give different orders, proving infinitelymany nonisomorphic examples for each fixeda. The degree-three casea=2 is explicitly excluded, and the proof correctly usesa≥3 in the cycle missing-link estimate.

## Evidence and remaining priority obligation

This ACCEPT rests on the all-parameter proof above. I did not repeat the author's477,389 finite deletion checks; they are supplementary and are not needed to establish an infinite family. No full Lean formalization is claimed for this candidate.

The primary source was read directly, including its exact question and bound. A bounded search on14 December2026 for Mader's exact German title and equality constructions located bibliographic records and later discussions. The direct Springer PDF endpoint https://link.springer.com/content/pdf/10.1007/BF01220924.pdf was inaccessible through the available reader. I have therefore not read Mader's full1970 article and cannot certify whether this exact family, or its two-edge-orbit property, was already recorded there. Search absence does not settle that specific comparison.

The narrow priorityHOLD is preserved. It does not undermine the construction or its source correspondence, but it prevents this review from supplying unconditional novelty clearance. A second distinct nonauthor mathematical review and resolution of that existing comparison are still required by the Candidate's stated promotion gate. The original shape-(L) equality Verified record is separate and unaffected.
