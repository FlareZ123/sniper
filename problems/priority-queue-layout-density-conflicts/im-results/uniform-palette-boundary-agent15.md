# Uniform-palette two-literal boundary theorem and a sharp mixed-palette obstruction

Agent 15, 2026-12-14. Directed issue [#4042](https://github.com/FlareZ123/sniper/issues/4042).
Author-level companion; independent review and external priority not yet established. No unrestricted complexity classification or original count.

## Statements

Use the normalized represented grounded-L graph: vertices in increasing anchor order, distinct height h(i), right reach r(i) >= i, and i<j adjacent iff j<=r(i) and h(i)<h(j). Let P be independent and a local upper ideal (on every overlapping P/B pair the P vertex is higher), B its complement, every B list a two-element subset of {0,1,2}. P may have arbitrary lists. A107's exact stable binary CSP on the full vertices and A55's internal-barrier/two-witness theorem apply when P has full lists and the corresponding unary stability holds.

**Theorem 1 (two-literal boundary).** Suppose every connected component C of B has a uniform two-color palette S_C (palettes may differ between components). If B is list-colorable, then, after any feasible assignment to an initial segment of the ordered P vertices, the restrictions it imposes on all B components touching the unprocessed suffix depend only on the last assigned vertex and the last earlier vertex assigned a different color. The same assertion holds with any subset of the prefix assigned, including just these two literals. Consequently:
1. The relation on a prefix that admits extension through an arbitrary prescribed suffix-list instance is exactly 2-decomposable: it is determined by its unary and pair projections, with the empty-relation case checked separately. For binary terminal lists this is an existentially eliminable 2-CNF relation.
2. There is an exact weighted List-3 sweep using O(m^2) states/transitions in total, m=|P|, with O(m) states per layer; polynomial work per transition in the component-interval input. It counts original B orientations, not merely projected assignments. Scalar nonnegative integer weights, including zero, are allowed. The state transition also composes with any supplied deterministic or unambiguous P-word verifier, multiplying the state count by its width. The result is a simple quantitative strengthening of the uniform-component subcase of A55's broader common-alternative algorithm, not a new unrestricted polynomial algorithm.

**Theorem 2 (mixed-palette obstruction).** The binary terminal version of Theorem 1 fails for a ten-vertex grounded-L graph whose four full vertices are independent, a local upper ideal and unary-stable with respect to B. The B palettes use only {0,1} and {0,2}, hence even satisfy the broader common-alternative condition. Eliminate the last full vertex and B; restrict the first three to {0,2}. The resulting relation is precisely all eight assignments except (0,2,2). In particular even with A55's internal-barrier property and A107's exact binary virtual CSP *before* eliminating the last full vertex, the prefix relation is not 2-decomposable or representable by 2-CNF with arbitrary auxiliary Boolean variables. This retires the unrestricted extremal-elimination-to-binary-CSP shortcut, not all polynomial decision algorithms.

## 1. Component scopes are intervals

For any connected B component C, its neighbors in the ordered P form an interval, possibly empty. Indeed a mixed edge must go from an earlier B vertex to a later P vertex: an earlier P vertex is higher than any overlapping B vertex and hence cannot be its lower source. Suppose P vertices u<v have a neighbor in C and k is strictly between them in P order. There is a u-v path with every internal vertex in C. If no internal vertex is k, some edge of this path straddles k in the anchor order. Its earlier endpoint is a B vertex: an earlier P endpoint would require a mixed edge in the forbidden direction (and no P-P edges exist). That B endpoint reaches the later endpoint and therefore reaches k. The local upper-ideal condition implies its height is smaller than h(k). Thus it is adjacent to k. The same proof works when P has edges, provided the connecting path uses only B internally; the sweep then additionally checks P-P constraints by a supplied verifier.

If S_C is uniform, B[C] is satisfiable iff it is bipartite, and its proper colorings are exactly the two orientations of a fixed bipartition, including a singleton. For p in the scope, p sees one or both bipartition sides. If p's color is not in S_C, either orientation works. If it is in S_C, a feasible choice pins exactly one orientation (and seeing both sides makes that choice impossible). Thus for any partial P assignment every C has allowed orientation mask 3 (both), 1 or 2 (one), or 0 (infeasible). Components of empty scope are independent factors.

## 2. Two-literal memory lemma

Let A be a feasible set of chosen P colors before a cut. Let p be its rightmost assigned vertex, with color c; if one exists let q be the rightmost assigned vertex of color different from c. Consider any component C with a P neighbor beyond the cut. If C has no prior pin, the subset {p,q} cannot impose one. If it has a pin at a vertex a in A, then its interval scope contains p.

If c belongs to S_C, p pins C; because A is feasible this orientation equals that required by every earlier pin. If c does not belong to S_C, then S_C consists of the other two colors. The color of a belongs to S_C and differs from c; hence q exists at or after a. Its scope also contains q, whose chosen color belongs to S_C and thus pins C. Again feasibility means the orientations agree. Therefore the exact masks on every C touching the suffix are unchanged by keeping just these two literals. Empty prefixes have no pins.

The proof also works in reverse order, and with arbitrary subsets of assigned prefix vertices. It needs no uniform palette across distinct components and does not assume the size of any component or its scope.

### 2.1. Exact one-sided binary projection

Write R for the prefix relation admitting a suffix extension. If R is empty, reject. Otherwise test all unary and pair projections of R. Suppose a prefix assignment passes every such test. Its B restrictions are feasible: a zero mask can arise either from a single impossible color (detected by the unary projection) or two opposite pins on one component (detected by the pair projection). For P independent there are no other constraints on the prefix itself.

Take its rightmost chosen p and last different-color q. The projection tests guarantee that these at most two literals admit a full extension, hence a compatible suffix assignment and B orientations. By the memory lemma, all masks on components touching the suffix are identical for the full prefix and these literals. Combine the suffix from that extension with the given prefix, retaining its B orientations on suffix-touching components and choosing feasible orientations on the remaining components. This gives an extension of the entire prefix, as required. The projections can be computed by the polynomial sweep below with fixed unary lists; there are O(m^2) tests. For Boolean terminals, each forbidden unary or pair assignment is a unit clause or a two-literal clause.

The argument proves simultaneous elimination of an arbitrary suffix, not merely elimination of one extreme vertex. It does not assert closure for arbitrary interleaved elimination, mixed-palette components, or arbitrary P-P edges.

### 2.2. Weighted sweep

Precompute each component interval [l_C,r_C] in P indices and its side-contact value at every index in the interval. Its two orientation weights are the products of original B vertex-color weights. Unscoped components contribute the sum of those weights independently; a nonbipartite component gives count zero.

At layer i, the state is ((i,c),(j,d)), with j<i the last index of a different color d, or a sentinel. Before the first letter both entries are sentinels. The value is the sum of P prefix weights times the already-ended component contributions. To append color e from the next list, intersect its component mask with the masks specified by the two remembered literals for every component touching the new index; reject a zero intersection. This tests exactly the extension to B, by the memory lemma and independence of components. Update the state by replacing the first entry with the new literal; if e=c retain the second entry, otherwise the former first entry becomes the second. Multiply by the new P weight and, for every component whose scope ends here, the sum of weights of its allowed orientations as specified by the updated state. The lemma at this last index proves that those masks equal all prefix restrictions: for a prior pin the interval reaches the current index, and the same two-literal proof applies with the current last vertex. Each component weight is multiplied once, and all unpinned components count both orientations separately. Equal states can be summed because their future masks agree. This gives exact weighted counting by induction, including arbitrary unary lists and zero weights. For m=0 count independent B components directly.

There are at most 3(1+2(i-1)) states after i>=1, at most three outgoing transitions each; sum over layers is O(m^2). Mask checks and ending products are polynomial in the interval-factor input, obtainable directly by graph traversal and neighbor scans. Bit lengths are polynomial in graph size and weight input length. A supplied P-word verifier is advanced with the new letter; with width S and polynomial transition computation this gives O(S m^2) state/letter positions (and polynomial verifier-transition work). Independence was needed for the unaugmented sweep and binary projection statement, not for combining masks with a separately verified P word.

## 3. Ten-vertex obstruction

In increasing anchor order 0,...,9 take

    h = (5,6,1,7,2,0,8,4,3,9)
    r = (9,1,4,3,8,7,6,9,9,9)
    P = (1,3,6,9)
    B = (0,2,4,5,7,8)
    lists = (01,012,02,012,01,02,012,02,01,012).

All P heights exceed all B heights; P is independent. The edge list, calculated directly from the representation, is

    01, 03, 06, 09, 23, 24, 46, 47, 48, 56, 57, 79, 89

(where 01 denotes {0,1}, etc.). The B components are the isolated vertex 0 and the tree on 2,4,5,7,8 with edges 24,47,48,57. The tree has mixed palettes, but all lists contain color 0. Each full literal individually extends to B: the Lean witness table certifies all 12 tests. This is unary stability in A107's sense (only B is colored with that one full vertex), not a claim that every color extends to all four full vertices.

Let a,b,c,z be the colors at vertices 1,3,6,9. With (a,b,c)=(0,2,2), the edge 01 forces vertex 0 to color 1. Edge 23 forces 2 to color 0, edge 24 then forces 4 to color 1, and edge 48 forces 8 to color 0. Edge 56 forces 5 to color 0 and edge 57 forces 7 to color 2. These six B colors are jointly legal with the prefix but force z to avoid 0,1,2 via edges 89,09,79. Thus no extension exists.

All other binary triples have explicit whole-graph colorings in anchor order:

| (a,b,c) | coloring of 0,...,9 |
|---|---|
| 000 | 1020120002 |
| 002 | 1020002210 |
| 020 | 1002120002 |
| 200 | 1220120002 |
| 202 | 1220002210 |
| 220 | 1202120002 |
| 222 | 0202102201 |

Every unary and pair projection is full. Moreover (2,2,2), (0,0,2), (0,2,0) are allowed, while their coordinatewise majority (0,2,2) is not. Any 2-CNF solution relation is majority-closed: a clause violated by a majority has each of its two literals false in at least two of the three assignments, so some assignment violates the clause. Existential projection preserves majority closure by choosing three witnesses and taking their majority. Consequently no collection of Boolean auxiliary variables can repair a 2-CNF boundary representation. The same argument refutes an exact binary-CSP summary on the three binary terminals themselves. It does not prohibit retaining ternary variables, and is not NP-hardness.

## 4. Reproducibility and next direction

Run [upper_boundary15.py](../sims/upper_boundary15.py) with Python 3 (standard library only). It enumerates the literal graph and all list colorings, verifies 12 full models, all 12 unary-stability tests and the unique six-color prior B assignment, and compares the two-literal weighted sweep with brute force on 2500 seeded arbitrary interval-factor instances, including zero weights, arbitrary list restrictions and both-side contacts. All pass. The random tests diagnose the positive implementation, not a proof premise.

[UpperIdealTernary15.lean](../sims/UpperIdealTernary15.lean) kernel-checks exact edges, independent upper ideal, seven explicit witnesses, the unique prior B word from the 64-element Cartesian product, impossibility at z, and the unary-stability witness table. Strict command: lean --error=hasSorry -DwarningAsError=true; Lean 4.36.0-rc2; six theorems use only propext. No native_decide or sorry. The positive sweep and general interval argument are analytic.

Theorem 1 isolates a tractable, exactly compressible factor class. A55's broader common-alternative algorithm already covers its decision/counting problem, but not the asserted universal one-sided boundary compression; the obstruction shows that the stronger closure cannot be inherited by that broader class. A107's exact projection and A55's interval results remain valid with the last full vertex retained. Their proofs do not give closure after eliminating a full ternary variable.

Recommend separating #4042 into (i) structural algorithms that retain mixed-palette factors (or permit higher-arity summaries), including general P/B interfaces, and (ii) genuinely dependent-signal reductions that bypass the known independent-crossbar obstruction. Retire the proposed universal binary extremal elimination route. Continue pursuing mixed-palette exact state compression rather than a new independent-wire gadget search. No change to the unrestricted k=3 open status.
