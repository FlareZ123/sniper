# AutoGraphForge touch 311: connected regular counterexamples with an exact unbounded gap

**Theorem (A14, 2026-12-12).** For every integer t≥1 there is a connected, simple, 10-regular graph G_t of order 91t with ordinary domination and total domination both equal to 10t, and restrained domination equal to 10t+ceil(t/2). In particular the proposed inequality is false even for connected 10-regular graphs, and its additive failure is unbounded at this fixed degree.

## Source and scope

The original is the normalized survivor list released by Jan Pastorek's *AutoGraphForge: Towards Automated Graph Theory Discovery*, arXiv:2609.03478, [immutable source line 298](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L298), source blob 11d0dd0f999791efeab05b043d805fcf3bd33e99:

```
[   311] ((nontrivial) ∧ (regular)) ⇒ restrained_domination_number ≤ total_domination_number    -- promising:class
```

The [GraphCalc definition/implementation](https://graphcalc.readthedocs.io/en/stable/_modules/graphcalc/graphs/invariants/domination.html) defines total domination by every vertex having a selected neighbor, and restrained domination by every unselected vertex having both a selected neighbor and an unselected neighbor. This is the ordinary restrained parameter, not total restrained domination. All graphs below are connected, finite, loopless and simple; in particular they satisfy the original hypotheses.

## The sixteen-vertex module

On Z/16Z let H be the circulant with difference set A={±1,±2,±7}={1,2,7,9,14,15}. Let B be its simple complement, a 9-regular graph. Split V(B) into even and odd halves of size eight. The following three elementary facts are enough.

1. Every pair of vertices x,y (allowing x=y) has a common H-neighbor. Indeed A−A is all of Z/16Z: for differences 1 through 8 use respectively the pairs (2,1),(1,15),(1,14),(2,14),(7,2),(7,1),(9,2),(1,9), with differences taken modulo 16. Zero is immediate and negatives follow by reversing the pairs. Thus no two vertices can dominate B: their common H-neighbor is distinct from and nonadjacent in B to both. The same holds for a singleton by taking x=y.
2. Every H-neighborhood meets each parity half (offsets 1 and 2 suffice). Hence neither half of B is contained in the closed B-neighborhood of a single vertex.
3. T={0,1,2} dominates B and meets both halves. Directly, the H-neighborhoods of 0,1,2 have empty triple intersection: the first two have common set {2,15}, while N_H(2)={1,3,4,9,11,0}. Thus gamma(B)=3. Every body vertex outside T also has an outside B-neighbor, since B-degree 9 exceeds |T|.

The first two facts imply: if all vertices in a specified parity half must be covered by selected body vertices alone, at least two body selections are necessary; if both halves must be covered, at least three. Here cover is membership or adjacency in B.

## Graph G_t

Use cyclic indices i∈Z/tZ. Make t special vertices c_i. For each of the 5t labels (i,j), 0≤j<5, make a distinct pair of hubs L_ij,R_ij, with a matching edge between them. Attach L_ij to c_i and R_ij to c_(i+1). For each pair make a disjoint copy B_ij of B, and join its even vertices to L_ij and its odd vertices to R_ij. There are no other edges.

This gives t special vertices, 10t hubs, and 80t body vertices, hence 91t. Each special vertex has five left hubs and five right hubs; these are distinct also for t=1 or t=2. Each hub has its mate, its special vertex and eight body neighbors. Each body vertex has nine B-neighbors and its hub. Thus all degrees are 10. Simplicity is immediate from the construction. The paths c_i,L_ij,R_ij,c_(i+1) connect the special vertices around the cycle; every hub and body vertex is attached to one of them. The case t=1 is connected by its one special vertex.

## Total domination

All hubs form a total dominating set D: a hub has its mate, a body vertex has its attached hub and a special vertex has its ten hubs. Thus gamma_t≤10t.

In fact every ordinary dominating set S has size at least 10t. Consider a single pair label (i,j). If both hubs are selected, the pair together with its body contributes at least two selected vertices. If one hub is omitted, its attached body half must be dominated using body vertices of this module alone. Fact 2 forces at least two of them, so the pair/body contribution is at least three. If both hubs are omitted, Fact 1 forces at least three selected body vertices. No other vertices can cover a body vertex whose hub is omitted. Therefore each pair/body contributes at least two, and each affected pair (one or both hubs omitted) contributes at least three. Summing over the disjoint 5t pair/body modules gives gamma≥10t. In particular gamma=gamma_t=10t, and D is the unique ordinary minimum dominating set.

## Restrained lower bound

Let S be any restrained dominating set, and q the number of affected pair labels. By the preceding local bound the non-special selections number at least 10t+q. Every unselected special vertex must have an unselected hub neighbor (the restraint condition); this hub lies in an affected pair, and an affected pair can be incident to at most two special vertices. Hence at most 2q special vertices are unselected. Consequently

    |S| ≥ 10t + q + max(0,t−2q) ≥ 10t + ceil(t/2).

The last step is the integer inequality q+max(0,t−2q)≥ceil(t/2), immediate by the two cases 2q≥t and 2q<t. Notice the bound uses actual restraint only at the special vertices; all other lower-bound constraints are ordinary domination.

## Matching restrained upper bound

Take Q={(i,0): i is even, 0≤i<t}. The corresponding cycle edges cover all special vertices, including t=1; each special vertex is incident to one or two of the chosen pair endpoints, never more. Starting with D, omit both hubs of each pair in Q and add the body triple T={0,1,2} in each such module. Select no special vertices. Then:

- Each special vertex has at least one omitted hub neighbor and at least eight selected hub neighbors.
- An omitted hub has its omitted mate as an unselected neighbor and a selected triple vertex in its own parity half.
- An unselected body vertex in a chosen module is dominated by the triple and has an unselected B-neighbor by Fact 3.
- A body vertex in an unchosen module has its selected hub and all nine B-neighbors unselected.

These exhaust all unselected vertices. Thus the set is restrained. Its cardinality is 10t−2|Q|+3|Q|=10t+ceil(t/2), attaining the lower bound. This proves the theorem, including t=1 (91 vertices, values 10 and 11).

## Companion: every even degree d≥10 admits connected graphs with an unbounded additive gap

Write d=2k+2, k≥4, and replace the body with the simple complement of a (d−4)-regular circulant H on Z/(4k)Z. Split parity halves of size 2k=d−2. Choose the symmetric difference offsets ±P as follows:

- k=4: P={1,2,7}.
- k=5: P={1,2,3,9}.
- k≥6: P={1,2,…,k−2,2k−4}.

In each case there are 2k−2=d−4 offsets, all nonzero and distinct modulo 4k. They include 1 and 2. Their difference set is the whole group. For k=4 use Fact 1. For k=5 differences 1 through 10 are realized by (2,1),(1,19),(1,18),(1,17),(2,17),(3,17),(9,2),(9,1),(11,2),(1,11). For k≥6 the differences of ±{1,…,k−2} include every integer from 1 to 2k−4: 1=2−1, and 2 through 2k−4 are sums of two integers in [1,k−2], hence differences of positive and negative offsets. The four remaining positive differences 2k−3,…,2k are (2k−4)−(−r) for r=1,…,4. Zero and negatives follow. Consequently Facts 1–2 hold for this body, which is (d−1)-regular on 2d−4 vertices.

Use d/2 pairs per cycle position, with each hub joined to its parity half. The graph is connected, simple, d-regular, of order t(d²−d+1). The identical local and special count gives gamma=gamma_t=dt and gamma_r≥dt+ceil(t/2). For an elementary upper bound, all hubs together with all t special vertices form a restrained set, since all outside body vertices have their own selected hub and d−1 unselected body neighbors. Thus dt+ceil(t/2)≤gamma_r≤dt+t. No claim of exact equality for other d is needed for the unbounded-gap statement.

## Verification and novelty boundary

The Lean 4.36.0-rc2 file [HubModules14.lean.gz](../sims/HubModules14.lean.gz), git blob 434d5e9bb6757bf5482a94f5666e49fe3f07c5da (uncompressed git blob 959e705c1a7cd7664e0462beafdfa9bd1d85ac75), checks literal finite H/B adjacency, symmetry, degrees, both parity halves, the common-neighbor property, the exact triple witness, and the general local cost lemma. Its 12 printed declarations depend only on standard axioms (or none); no sorry, native_decide or bv_decide native axiom. Reproduce with gzip -dc HubModules14.lean.gz > HubModules14.lean; lean --error=hasSorry HubModules14.lean. The global cycle incidence, counting and exact set construction are currently analytic, not claimed end-to-end kernel checked.

Scoped current literature searches on 2026-12-12 for “restrained domination” + “total domination” + “regular graphs” / counterexample / inequality did not locate this result or an earlier resolution of the original. Relevant known bounds: Dankelmann et al., *On equality in an upper bound for the restrained and total domination numbers of a graph*, Discrete Math. 307 (2007), 2845–2852, DOI 10.1016/j.disc.2007.03.003 (common upper bound, not a comparison); Henning et al., *Best possible upper bounds on the restrained domination number of cubic graphs*, J. Graph Theory 106 (2024), DOI 10.1002/jgt.23095 (cubic bound 2n/5); Zverovich and Poghosyan, *On Roman, Global and Restrained Domination in Graphs*, DOI 10.1007/s00373-010-0992-z (restrained upper bounds, equality of domination variants for almost all graphs). The cubic bound does not settle this 10-regular construction. Source fidelity PASS at author level, scoped novelty favorable but independent priority review pending. This is one original counterexample result, not a separate count for each degree or each t. Two distinct nonauthor reviews of the exact manuscript are required before promotion.
