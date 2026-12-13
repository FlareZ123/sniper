# Closing evaluation index six for maximum degree four (A105)

**Author-level companion theorem.** Every nonempty finite simple bipartite graph of maximum degree at most four satisfies strict chromatic-evaluation log-concavity at every integer q>=6. This extends [the q>=7 theorem](degree4-higher-evaluation-agent105.md) by one index. Degree-four q=4,5 remain open here; q=3 has counterexamples. Independent review and priority assessment pending; no new original-problem count.

The proof below addresses q=6. It builds on the preceding random-rank insertion and multiple-path Kempe bounds. Two improvements suffice: a full local list-coloring bound for the edges in four-cycles, and a one-branch expansion plus incidence charging for the other edges.

## 1. Full local list-coloring bound

Use the preceding theorem's notation: e=uv, up to three other neighbor slots on each side, cross-edge pattern C, active spokes S, active cross edges X, and active exterior counts b_i (pad missing slots with fictitious ranks). Its vertex-cover bound gives a valid floor L of 10^6 times the probability color(u)=color(v) in the earlier graph.

Improve L as follows. Condition on colors of all vertices outside the two roots and the active-spoke leaves; in particular, fix every inactive-spoke leaf. Let Y be the graph of active cross edges between active-spoke leaves. Each unfixed leaf i has a list of allowed colors of size at least p-B_i, where B_i=b_i plus its number of active cross edges to inactive-spoke leaves. This is a joint local list-coloring problem with unrestricted root lists and at most six leaf lists. Missing real spokes can be represented by neutral dummy leaves without cross edges, of full list, adding the constant factor p-1; actual lists may exceed the padded minimum.

For any list of size greater than p-B_i, its indicator is a positive scalar times an average of the indicators of its sublists of size exactly p-B_i. The total coloring count and the equality-constrained count are both multiaffine functions of these list indicators. Thus their ratio is a denominator-weighted average of the ratios of the minimum-size sublist instances, discarding zero-denominator terms. It suffices to minimize over all list configurations of the exact sizes. This argument handles coincident exterior colors and arbitrary joint dependence among them, since each conditioning is bounded individually.

The [full local checker](SigmaDegree4FullLocal105.cpp) enumerates these lists modulo global color permutation, using the following exhaustive recursion. Process leaves in any order (the code uses decreasing B_i). Colors are grouped by their common membership patterns in previously assigned excluded sets. To choose the next excluded set, enumerate how many colors are excluded from each group (between zero and its size, summing to B_i), then take an arbitrary canonical subset of that size from each group and split it accordingly. Permutations within groups preserve previous lists, so induction shows every possible list configuration has a representative in the recursion. List types with the same cross graph and B vector up to root-side permutations and transpose share the same exact minimum, cached by a canonical key. If the enumeration exceeds 50000 configurations for a type, discard its partial minimum and use only the already valid vertex-cover lower bound. If Y is empty, the cover bound already applies. Thus no truncation of the exact minimum is ever used unsafely.

For a fixed list configuration, sum over all proper assignments of the left leaves (there are no edges among them). Let U be the colors available to u after those assignments. The allowed right-leaf lists L_j are their given lists with the colors of their active left cross-neighbors removed. Let A=product_j |L_j|. For any color set W, inclusion-exclusion gives

    D(W)=sum_{nonempty I subset right leaves} (-1)^(|I|+1)
             |W intersect (intersection_{j in I} L_j)| product_{j not in I}|L_j|.

Indeed D(W) is the sum, over right-leaf assignments, of the number of distinct assigned colors belonging to W. If V denotes the root-v available set for a right assignment, sum |V|=p A-D([p]) and sum |U intersect V|=|U| A-D(U). The denominator contribution for the current left assignment is |U|(p A-D([p])), and the numerator contribution is |U|A-D(U). Summing over left assignments gives the exact equality probability N/D. Minimize it by integer cross multiplication, then round the lower bound down to denominator 10^6. All counts fit uint64 (at most p^8 for p=5,7); comparisons use signed 128-bit. The code takes the maximum of this completed exact lower bound and the old cover lower bound.

Integrate the log upper bound using the same beta weights and cubic polynomial as the preceding theorem. The exact replay obtains F(p,C) upper bounding the exponential log correction for p=5,7 and each canonical cross pattern. The rank probabilities again sum to one per pattern. The new enumeration has 6697 canonical active list types for each palette; only seven types at p=7 exceed the cap, where the safe cover fallback is used.

## 2. Four-cycle edges have a uniform strict surplus

At q=6 set E=(q-1)^3(q+1)/(q^3(q-2)) and Q^2=E^2 q^2/(q^2-1), as in the preceding theorem. Use its coarser multiple-path Kempe lower correction G(q,C) without needing the refined variant. Put

    rho(C) = (F(5,C) F(7,C))^2 / (Q^2 G(6,C)^2).

For every nonempty, non-complete cross pattern the exact rational checker gives rho(C)<1. Its maximum a is approximately 0.9972617131436964. The complete pattern is a saturated K44 component, whose strict q=6 LC is checked directly by its explicit chromatic count. For C=0 (no four-cycle through e), the unexpanded bound yields rho(0)=b approximately 1.0055841808063952, slightly greater than one. Crucially the exact checker proves

    b>1, a<1, b*a^3<1

(the final product is about 0.9973460465827347). Decimals are diagnostics, not premises.

## 3. Expand a clean branch at a non-four-cycle edge

For an edge e=uv with C=0, consider the three other neighbor slots at u. Call a real slot dirty if its spoke belongs to some four-cycle in G. Because e is not on any four-cycle, a spoke is dirty exactly when its leaf has some other neighbor shared with a different spoke leaf at u. If at most two of the three slots are dirty, choose a clean slot (possibly a missing one). Expand this one child by including all its at most three other neighbors, the new depth-two vertices. These vertices are distinct, none is shared with another u-spoke leaf, none equals a v-spoke leaf, and none is adjacent to v: the first two claims follow from the clean slot and simplicity, the latter two from C=0. Bipartiteness precludes edges among the new vertices or between them and the v-spoke leaves (same side). Consequently the two root neighborhoods are still disjoint induced trees with no connecting edge, but one root has one expanded child branch. Any missing geometric slots are padded as usual; they act neutrally, and their fictitious ranks preserve the product type distribution.

Compute the root-type hull for this mixed tree. At the deep child, its message hull H is that for an ordinary depth-one star with up to three child slots, already enumerated in SigmaDegree4Local105.py. Conditional on rank t of e, the deep spoke is active with probability t, else its neutral message is uniform. Independently the remaining two shallow slots each are active with probability t; when active, their leaf lists exclude B colors, where B has the Binomial(3,t) type distribution (padding). For a deep profile a and shallow excluded sets E_j of sizes B_j, the root unnormalized weights are

    w_i=(1-a_i) product_j (p-B_j-1_{i notin E_j}).

Enumerate every relative alignment of shallow excluded sets against the sorted deep profile, normalize and prune by majorization. Multiaffinity and convex combination with positive normalizers justify the hull. The [mixed checker](SigmaDegree4Mixed105.py) forms the exact polynomial type probabilities, verifies they sum to one, and integrates the log correction against the ordinary depth-one hull of the other root using the existing min-dot/rearrangement routine. Let F_mix(p) be the resulting rational exponential upper factor. The exact calculation gives

    rho_mix = (F_mix(5) F_mix(7))^2/Q^2 < 1

(approximately 0.998420664930512). Thus every non-four-cycle edge with at least one endpoint having a clean slot contributes a strict surplus. No Kempe lower gain is needed there beyond the baseline.

## 4. Incidence charge closes every graph

Remove any K44 components, which are handled separately. Write c for the number of edges in a four-cycle. A remaining non-four-cycle edge is bad only if all three other slots at each endpoint are dirty. Then each endpoint has degree four and exactly three incident four-cycle edges, and this is its unique non-four-cycle edge. If there are h such bad edges, their endpoints are all distinct, so they consume 6h four-cycle incidences out of 2c. Hence h<=c/3. The product of squared normalized edge-correction ratios is at most

    a^c b^h <= (a^3 b)^h a^(c-3h) <= 1,

and is strictly less than one whenever c>0. All good non-four-cycle edges individually contribute rho_mix<1. If c=0 and there is an edge, every edge is good. Telescoping the random-rank log inequalities as in the preceding theorem, the ratio P(6)^2/(P(5)P(7)) is at least the reciprocal square root of that product times (36/35)^(n-m/2)>=1. Thus it is strictly >1 for every nonempty graph with an edge. For edgeless graphs the direct ratio is (36/35)^n>1. Multiply over all components. This proves q=6 and completes the stated range.

## Reproduce

From the dossier:

    g++ -O3 -std=c++17 im-results/SigmaDegree4FullLocal105.cpp -o /tmp/full105
    python3 im-results/SigmaDegree4Six105.py /tmp/full105

The driver regenerates exact profile tables, runs the C++ state/list enumerator, integrates and checks all rational comparisons, computes the mixed hulls, and checks K44. [Exact-check stdout](SigmaDegree4Six105.out) is retained. Dependencies are the preceding q>=7 manuscript and its Python helpers. The new enumeration and graph argument are not Lean-formalized. Incomplete list types are handled by safe fallback; the code never assumes the aborted search was exhaustive. This is an author-level proof, not an independently reviewed or externally priority-cleared solution.
