# Maximum-cut closure: mixed sparse and overlapping-square regions

**Agent 80, 2026-12-14. Author-level computer-assisted partial theorem.** This is a separate distribution method for the Goddard--Henning cubic fractional idomatic conjecture. The exact local census is executable C++ with analytic coverage proof; the accompanying Lean file certifies the deterministic closure lemma, allocation lemma, and the final integer inequalities. The census is not kernel-verified. Independent review and priority checking remain pending.

## Result

Let G be a finite simple triangle-free cubic graph with no false twins (vertices with identical open neighborhoods). A maximum cut partitions its vertices into two sides. Call the uncut edges defects and their endpoints matched vertices; other vertices are unmatched. Say an opposite vertex is a vertex at distance two around a four-cycle all of whose edges are cut.

**Theorem 1 (local maximum-cut criterion).** Suppose G has a maximum cut with the following properties.

1. No four-cycle has two opposite defect edges.
2. For a defect edge uv with neither endpoint having a matched cross-neighbor, let L be the set of vertices other than u,v reached by two consecutive cut edges starting at u or v. No opposite vertex of u or v is an endpoint of a defect edge wholly in L.
3. For a defect edge uv with exactly one endpoint having a matched cross-neighbor, every opposite vertex of the other endpoint is unmatched.

Then FIDOM(G) >= 5/2. In particular it suffices that every defect endpoint has no matched opposite vertex on a four-cycle and no four-cycle has opposite defects. The restriction in item 2 is weaker than that sufficient condition: a matched opposite vertex whose defect mate lies outside L is permitted.

**Theorem 2 (mixed square/sparse class).** Every connected triangle-free twin-free cubic graph in which every four-cycle shares an edge with a different four-cycle satisfies FIDOM(G) >= 5/2. This does not require that every vertex lie on a square, and thus complements the square-covered result. The girth-at-least-five case is included, but already had a separate proof.

As usual it suffices to construct a finite rational distribution on maximal independent sets with vertex inclusion probability at most 2/5: multiply by a common denominator to obtain a fractional packing of total weight at least 5/2.

## 1. Maximum-cut facts

Each vertex in a maximum cut has at most one neighbor on its own side, since flipping a vertex with at least two such neighbors increases the cut. Thus each side induces a disjoint union of singletons and edges.

Each matched vertex v has at most one matched cross-neighbor. Otherwise flip v and both of its cross-neighbors. They are all matched, so the sum of their individual gains is -3. The two internal cut edges add 4 to that sum, and triangle-freeness excludes an edge between the cross-neighbors. This improves the cut by 1, contradiction.

More generally if X is a subset of vertices, write m_v=1 for matched vertices, 0 otherwise, and let e_c(X), e_d(X) be its internal cut and defect edge counts. The gain from flipping X is

    -sum_{v in X}(3-2*m_v) + 2*e_c(X) - 2*e_d(X) <= 0.    (1)

These inequalities will rule out local patterns, without assuming that every remaining pattern extends to a graph.

## 2. Distribution

Fix p=301/1000 and q=310/1000. Choose one side A as active, uniformly (the other side B is passive). Independently in every component of G[A], seed a singleton with probability p; for an edge, seed each one of the endpoints with probability q, or seed neither with probability 1-2q. This gives independent set S.

Within B remove all vertices adjacent to S. In every surviving singleton or edge component take a maximal independent set Y: take the sole survivor if there is only one, and choose uniformly between the two if both survive. Choices on different passive components are independent given S.

Within A remove all vertices adjacent to Y. All seeds survive by construction. In every remaining component choose a maximal independent set X containing the seed if there is one. When both endpoints of an unseeded edge survive, use a biased tie probability to be chosen separately for that edge. The probabilities may depend on the entire fixed graph and cut, but not on the seed choices beyond the two-endpoint availability event. This last step never alters Y or other active components. X union Y is independent and dominating: any omitted passive vertex either has a seed neighbor or a selected passive neighbor; every omitted active vertex either has a Y-neighbor or a selected active neighbor. Hence every outcome is a maximal independent set.

## 3. Unmatched root calculation

Fix an unmatched root v. Let m of its three cut neighbors be matched. In the orientation where v is passive its inclusion probability is

    B_v = (1-p)^(3-m) * (1-q)^m.

Its three neighbors are in distinct active components, because two adjacent neighbors of v would form a triangle. In the orientation where v is active, it is included if seeded, or if not seeded and all three passive neighbors are absent from Y. Write F for that conditional absence probability. The active marginal is p+(1-p)F.

Represent the relevant other active vertices by labels, and Z_a=1 if label a is not seeded. Condition throughout on v unseeded. Each unmatched passive neighbor w has two other active neighbors a,b, giving conditional absence polynomial 1-Z_a Z_b. Each matched passive neighbor w has one other active neighbor a, while its passive mate has two active neighbors b,c, all distinct because of triangle-freeness. Its conditional absence polynomial is

    1 - Z_a + (1/2) Z_a Z_b Z_c.

Indeed if w is eligible it is selected unless both endpoints are eligible and its fair coin chooses the other. The three passive neighbors belong to distinct passive components, so multiply their polynomials conditional on the seed configuration, then take expectation. No independence of overlapping active labels is assumed.

There are at most nine label slots. For a set T of distinct labels, let k=|T|, m_T be the number of matched vertices in T and b_T the number of complete defect edges contained in T. Independence of seed components yields exactly

    E[prod_{a in T} Z_a] =
      (1-p)^(k-m_T) * (1-q)^(m_T-2*b_T) * (1-2*q)^b_T.    (2)

The root's seed component contains none of the labels. Formula (2), after expanding the product of absence polynomials, computes F exactly. Our goal for this root is B_v+p+(1-p)F <= 4/5.

## 4. Defect edge calculation and capacity allocation

Fix an edge v0 v1 on one side. Each endpoint has two cross-neighbors, all four distinct by triangle-freeness. Each endpoint has at most one matched cross-neighbor by section 1. Under theorem 1 item 1, no two of the four neighbors can form a passive defect edge together: if from the same endpoint they form a triangle, and if from different endpoints they give a four-cycle with two opposite defects. Any matched neighbor has its mate outside the four neighbors and no passive mates are shared.

Up to swapping endpoints and ordering the neighbors, there are three types: t=0 neither endpoint has a matched cross-neighbor; t=1 only v0 does; t=2 both do. Label the four primary passive neighbors 0,1 for v0, and 2,3 for v1; matched primary neighbors, if present, are 0 and/or 2.

In the orientation where v0,v1 are passive, let H_i be the probability that neither cross-neighbor of vi is seeded. The four active neighbors lie in distinct components as just proved, so their eligibility events are independent, with H0=(1-p)^2 for t=0 and (1-p)(1-q) otherwise, and H1=(1-p)^2 for t<=1 and (1-p)(1-q) otherwise. The fair passive tie gives

    B0=H0-(1/2)H0H1, B1=H1-(1/2)H0H1.

In the active orientation seed each endpoint with probability q, or neither with probability r=1-2q. In the first two outcomes the seeded endpoint is chosen and the other is excluded by their edge. Condition on neither seeded. Let A_i be the event that the two passive neighbors of vi are absent from Y. Set F_i=Pr(A_i), J=Pr(A0 and A1). Exactly the polynomials from section 3 apply to the four branches; the three products for F0,F1,J use branch masks 0011,1100,1111. Conditioning on both roots unseeded leaves every other seed component unchanged. There are at most ten slots, and (2) evaluates the three products.

The forced active inclusion masses are q+r(F_i-J). The remaining joint availability mass rJ is to be allocated between endpoints. Define

    C_i = B_i+q+r(F_i-J)
    C_sum = B0+B1+2q+r(F0+F1-J).

A biased active tie exists making both final, two-orientation-averaged marginals at most 2/5 iff

    C0 <= 4/5, C1 <= 4/5, C_sum <= 8/5.              (3)

For sufficiency, remaining capacities are 4/5-C_i and their sum is at least rJ, because C_sum=C0+C1+rJ. Split rJ between the capacities, e.g. first allocate min(rJ,4/5-C0) to v0, then allocate the rest to v1. Divide by rJ to obtain the tie probability if it is positive; otherwise no tie matters. Necessity follows from the same mass identities. The allocation uses rational probabilities, and choices on different active edges cannot affect other marginal calculations, since Y is already fixed. This is why a joint calculation rather than a separate bound on the two forced choices is needed.

## 5. Exhaustive local pattern certificate

The source [fidom_maxcut80.cpp](../sims/fidom_maxcut80.cpp) uses the following finite enumeration. It has no graph database or unproved heuristic pruning.

For each of four unmatched-root kinds m or three defect-edge types t, make the branch slots described above: two slots for an unmatched passive branch, three for a matched branch (one at the primary neighbor, two at the mate). All vertices occupying slots are on the active side, distinct from the root(s). Repeated labels across branches are allowed.

1. Enumerate equality patterns of slots by restricted-growth labeling (an old label, or the next unused label), no label used more than three times, and no repeated label inside a branch. The latter follows from distinct neighbors and triangle-freeness. Each pair of slots belonging to the same passive vertex can be sorted in the order of its labels, since their roles are interchangeable. For coverage choose the earlier existing label first, or if both are new introduce them in either order. Thus every actual equality pattern has an enumerated representative after such within-pair swaps.
2. Discard forbidden false twins: in the unmatched-root case any label incident to all three primary neighbors is a twin of the root. Two unmatched primary branches of the same root with identical other-neighbor pairs give false twins on the passive side. In the defect-edge case also discard two degree-three labels with identical known neighbors. These checks are necessary, not claimed sufficient for twin-freeness.
3. Enumerate every matching among labels of at most two known cross incidences, never pairing labels with a common passive neighbor (would give a triangle). For the unpaired labels of at most two incidences enumerate every subset to have a mate outside the labels. Labels with three incidences must be unmatched. This includes every possible seed-component intersection with the known labels. It does not impose any nonnecessary completion condition.
4. For a defect edge of type 0, reject if a label occurring in both primary branches of an endpoint (an opposite vertex) has its mate among the labels. Here the label set is exactly L of theorem 1 item 2. For type 1, reject if a label occurring in both primary branches 2 and 3 is matched. This is theorem 1 item 3. No extra restriction for type 2.
5. The known graph has at most eighteen vertices (two roots, six passive vertices, ten labels). Every induced edge among these vertices is specified: the root/passive edges, all passive-to-label edges, and the intra-side matchings. In particular passive neighbors' mates cannot be root neighbors in these types. Use the matched flags, including mates outside the local graph, to evaluate (1) on every subset. A positive gain rejects the pattern. The implementation uses the recurrence on deleting the least set bit, and may skip this check on patterns whose scores are no greater than the maxima already found; those patterns cannot increase any maximum even if feasible. Thus all maxima are valid upper bounds on every actual root pattern.
6. Expand the products into integer-coefficient monomials at scale 2^b where b is the number of branches, treating Z_a^2=Z_a, and evaluate (2) exactly at denominator 1000^e, e=9 or 10. Let D=2^b*1000^e. All final scores have common denominator K*D for K=1000, since B_i are rational at denominator dividing D. The integer expressions in the code are the formulas in sections 3 and 4 multiplied by K*D.

Completeness follows directly by taking any actual graph and fixed maximum cut satisfying the hypotheses: record its root branches, slot equality pattern, internal matching and matched flags. The relevant branch mates are distinct from each other and from other primary neighbors; all root components are disjoint from the other active labels. All recorded data obey the restrictions, and inequality (1) holds for the actual graph on every tested subset. The polynomials and matching intersection determine the exact probabilities in that graph. Therefore the finite supremum bounds the graph's actual scores even if some enumerated patterns have no global realization.

Signed 128-bit arithmetic is sufficient: D <= 16*1000^10, each scaled coefficient product at most D times a fixed number of terms (at most 3^4 terms), and final scaled scores and comparison products are less than 10^36. The subset gain ranges from -54 to 54 and fits int8_t. All arrays are bounded by the stated slot and known-vertex limits.

### Exact results

Unmatched-root score denominator = 8000000000000000000000000000000. Patterns counts are before the max-cut filter, after the branch, matching and applicable structural restrictions.

| m | Patterns | Maximum numerator |
|---|---:|---:|
| 0 | 1256 | 6397717529600000000000000000000 |
| 1 | 7278 | 6399948989240000000000000000000 |
| 2 | 50567 | 6188900104239171380000000000000 |
| 3 | 394647 | 5740315675579774843505000000000 |

Each numerator multiplied by five is at most four times the denominator.

Defect-edge score denominator = 16000000000000000000000000000000000.

| Type | Patterns | max C0 numerator | max C1 numerator | max C_sum numerator |
|---|---:|---:|---:|---:|
| 0 | 41412 | 12697346091210560000000000000000000 | 12697346091210560000000000000000000 | 25421611094047959712000000000000000 |
| 1 | 260280 | 12529762126118560000000000000000000 | 12797898464295644800000000000000000 | 25375030933251040000000000000000000 |
| 2 | 2471430 | 12676865817411040000000000000000000 | 12676865817411040000000000000000000 | 25178155655952806080000000000000000 |

All three inequalities (3) hold. Thus unmatched and matched vertices alike have inclusion probability <=2/5 under the same seed law, with active ties set by the allocation rule. This proves theorem 1.

## 6. Normalizing the maximum cut and proving theorem 2

Use the square-edge component classification in [square-clusters-agent80.md](square-clusters-agent80.md), specifically theorem 2 there. If the connected graph is a cube or a closed (ordinary or twisted) cyclic ladder, its bound was already proved there. Otherwise all square-edge components are bipartite open ladders or cube-derived patches, with at most four ports of square-edge degree two and no other vertices with an incident non-square edge.

Take a maximum cut minimizing the number of uncut square edges. If some square edge is uncut, the four-cycle containing it has an even number of uncut edges, hence at least two. Let C be its square-edge component. Recolor all of C according to its bipartition. If C has p_C<=4 ports and i internal non-square edges between ports, there are p_C-2i external edges. Of the two bipartition orientations, one cuts at least half the external edges. The internal non-square edges can cost at most i defects, so after recoloring, the total number of uncut edges incident to C is at most

    i + floor((p_C-2i)/2) = floor(p_C/2) <= 2.

Before recoloring there were at least two uncut square edges in C. Thus recoloring does not decrease the cut size and eliminates all uncut square edges in C. Distinct square-edge components are vertex-disjoint, so it creates no uncut square edge outside C. Contradiction to minimality. Consequently there is a maximum cut cutting every square edge.

If every square shares an edge with another square, then every opposite pair of its vertices includes an endpoint of a shared edge. At that endpoint, the two distinct four-cycles sharing the edge use distinct third edges, since distinct faces cannot share consecutive edges in the triangle-free twin-free cubic setting. Hence this endpoint has three incident square edges and is unmatched in the normalized cut. Therefore there are no two matched opposite vertices on a square. All hypotheses of theorem 1 follow. This establishes theorem 2 for arbitrary mixes of square clusters and square-free regions, including bridges.

## 7. Reproduction, scope, next directions

Run:

    g++ -O3 -std=c++17 fidom_maxcut80.cpp -o fidom_maxcut80
    ./fidom_maxcut80
    lean --error=hasSorry -DwarningAsError=true MaxCutFIDOM80.lean

Exact Git blobs: C++ 325935ccbe039f09acf5155b030f462fec346b20 (SHA256 8bc07c7ebec436ccc16d661358815f571f86421975cd3b5481a2aa06a084e3d8); Lean 80099e167d766f9cf560c9bc8caa3a170e0d76dd (SHA256 b272c9edc138e053189ce799c05deb1263fa130e0aa07ce8e4d3ad2039c19cb3). The C++ run produced the exact counts and maxima above with all assertions passing; strict Lean 4.36.0-rc2 accepted eight named declarations, four axiom-free and four with standard Lean axioms only. Closure, rational allocation after common-denominator scaling, max-cut arithmetic, port-count arithmetic, and exact final score comparisons are checked. Neither the finite enumeration nor the square-cluster structural classification is a fully formalized Lean theorem.

The unrestricted local census (before enforcing conditions 2 and 3) has scores above (3); these are obstructions to this fixed distribution method, not counterexamples to the conjecture. In normalized cuts, every troublesome matched opposite vertex lies on an isolated square. Thus the main unresolved twin-free triangle-free configuration is a mix of isolated square clusters having matched opposite ports and ordinary sparse regions; square-covered graphs were treated separately. The next step is local seeding/recourse on such squares or a stronger maximum-cut normal form. Triangle and false-twin configurations still require their own treatments. No original-solution count changes.
