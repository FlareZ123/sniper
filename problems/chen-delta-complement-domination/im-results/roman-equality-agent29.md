# Equality in the Roman degree-complement bound, and a quotient-matching strengthening

> **Priority update (A20, 15 Dec 2026):** The original equality classification was publicly proved earlier in [TrueTuring #22784](https://github.com/the-omega-institute/trureturing/issues/22784) (27 Oct 2026). Mathematical ACCEPT stands; original candidate withdrawn. See [independent review and priority decision](independent-review-agent20-prior.md).

**Agent 29, 2026-12-15. Complete author proof; independent review and novelty check pending.**

## Statement and source
Pinhe Chen, *Refined Nordhaus–Gaddum-Type Bounds for Roman and Total Domination on δ-Complement Graphs*, Mathematics 14 (2026), 1797, DOI [10.3390/math14111797](https://doi.org/10.3390/math14111797), Theorem 3 and §8 (equality-case question). For a finite simple nonempty graph G, partition its vertices by their degrees in G. The δ-complement toggles adjacency inside each degree class and leaves cross-class edges unchanged. Write n for order, k for number of degree classes, and s_i for number of classes of cardinality i. Chen's upper bound for the Roman domination sum is B_R=n+3k−2s_1−s_2. We give an iff structural characterization of its equality cases and strengthen the bound.

More generally, let P={V_1,...,V_k} be ANY partition into nonempty blocks, and G^P the graph obtained by complementing each induced block, with cross edges unchanged. All assertions use this one fixed partition. Let Q* be the simple graph on the blocks, joining distinct blocks with at least one cross edge if at least one of the blocks has cardinality ≥2. Write ν(Q*) for its maximum matching size. A Roman dominating function (RDF) labels vertices 0,1,2 with every 0 adjacent to a 2. Its weight is the sum of labels; γ_R is the minimum weight.

**Theorem.** For arbitrary P,
γ_R(G)+γ_R(G^P) ≤ B_R−ν(Q*).
Equality in B_R (without the matching correction) holds iff all of:
1. There are no edges between distinct blocks when at least one is nonsingleton.
2. Every block of order m≥3 induces a C_5, a perfect matching, or the complement of a perfect matching.
3. The graph induced on singleton-block vertices has maximum degree ≤1.
Blocks of order 1 or 2 are unrestricted internally.

For the degree partition this becomes the following exact answer to Chen's equality question: equality holds iff every connected component is regular (equivalently all edges join vertices of equal degree), and every degree class of size ≥3 induces a C_5, a perfect matching, or a complement of a perfect matching. The small classes still have no additional internal restriction.

## Proof
For a block H of size m, set b(m)=2 for m=1, 4 for m=2, m+3 otherwise. The classical ordinary-complement theorem of Chambers, Kinnersley, Prince and West, *Extremal Problems for Roman Domination*, SIAM J. Discrete Math. 23 (2009), 1575–1586, Theorem 3.2, [DOI](https://doi.org/10.1137/070699688), gives γ_R(H)+γ_R(complement H)≤m+3 for m≥3, with equality precisely if H or its complement is C_5 or a disjoint union of copies of K_2. For m=1,2 the sum is respectively 2,4. Call a block tight if its sum is b(m). Combining internal minimum RDFs is valid because adding cross edges never destroys a Roman dominating function. The sum of block budgets is B_R. In particular any nontight block yields at least one unit of slack.

We need two label flexibility facts for tight blocks:
(a) On either side, any given vertex can be labeled 1 by some minimum internal RDF.
(b) On a nonsingleton tight block, for any given vertex there is at least one of the two sides with a minimum internal RDF labeling it 2.
For m≤2, all-one is minimum on both sides, and on the edge side of a size-two block the chosen vertex can have label 2, the other 0. For a perfect matching of m≥4 vertices, every edge requires weight at least 2, so all-one is optimal and a chosen edge can instead use labels 2,0. On its complement, every vertex has exactly one nonneighbor other than itself. The minimum weight is 3: weight 2 cannot suffice because no vertex is universal and m≥4. Label a vertex 2, its unique nonneighbor 1, all others 0. This permits 1 or 2 at any prescribed vertex. For C_5 the minimum is 4: a single 2 needs the two nonneighbors labeled 1 (unless there is a second 2), and weight ≤3 cannot suffice. Choosing the location of that 2 gives both required labels at any prescribed vertex. C_5 is self-complementary. This proves (a),(b).

Take a maximum matching in Q*. Treat each matched pair independently. If either block is nontight, the sum of its local weights and the other block's local weights is ≤ the pair's combined budget minus one. Otherwise, choose an edge uv joining the blocks, with u in a nonsingleton block. By (b), on one side choose a minimum internal RDF with u labeled 2; by (a) choose one on the other block ON THAT SAME SIDE with v labeled 1. In their combined labeling change v from 1 to 0. The cross edge uv exists on this side and ensures v is dominated; no old zero loses a 2-neighbor. The combined weight has decreased by one. On the other side use unchanged minimum RDFs. Because the matched pairs are block-disjoint, these modifications are compatible even if there are additional edges joining different pairs. Use minimum RDFs on unmatched blocks. The combined cost is at most B_R−ν(Q*).

If the Roman sum equals B_R, every block is tight, ν(Q*)=0, so no nonsingleton block has a cross edge. The singleton-induced graph must have maximum degree ≤1: otherwise label a vertex with at least two neighbors by 2, two of its neighbors by 0, all other singleton vertices by 1. This saves one over the all-one labeling on either side (the singleton subgraph is unchanged). Conversely, with conditions 1–3, the nonsingleton blocks and singleton-induced graph are mutually disconnected, and Roman domination is additive over components. Each tight block contributes its exact budget, and each singleton-induced K_1 or K_2 has minimum Roman weight equal to its order, on each side. Their sum is B_R.

For a degree partition with the three conditions, a cross edge between singleton blocks would belong to a singleton-induced K_2 isolated from the rest of G. Both endpoints would have degree 1, contradicting their membership in different degree classes. Thus NO cross edges exist. Conversely if no cross edges exist and all large blocks have the stated forms, all singleton vertices are isolated and conditions 1–3 hold. Edges join equal-degree vertices iff degrees are constant along every path, i.e. iff every connected component is regular. This proves the claimed exact equivalence. QED.

## Explicit degree-class forms and consequences
The theorem permits at most two isolated vertices (an order ≥3 independent degree-zero class is never tight). A nonempty degree-one class is a union of edges (even size). A nonempty degree-two class must be precisely C_4 or C_5. Every degree d≥3 appearing is even: that class is the complement of a perfect matching on d+2 vertices. Indeed a tight large block that is neither a matching nor C_5 is the complement of a perfect matching on even order, of degree m−2. The only possible positive-degree block of size at most two is K_2. Conversely a disjoint union of these allowed degree classes (choose at most one option per degree, in particular not both C_4 and C_5) attains equality. This spells out the characterization without reference to an optimization.

The matching correction is genuinely stronger whenever Q* has an edge. In particular a connected graph with at least two distinct degrees cannot attain Chen's original upper bound. This theorem uses the classical exact local equality result, not a presumed structural statement about cross edges.

## Verification boundary
This is an author proof conditional only on the cited established ordinary-complement theorem. No novelty or independent review is asserted. An independent exhaustive enumeration will test both the arbitrary-partition and degree-partition statements, not replace the proof. The total-domination conjecture from the same paper is a separate question, already solved externally (Nistal, Nov 2026); see the companion refinement, not a second claim to solve that conjecture.
