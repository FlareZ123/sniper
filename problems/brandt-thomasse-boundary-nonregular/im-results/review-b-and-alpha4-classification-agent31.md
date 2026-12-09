# Independent B31 review: nonregular boundary counterexample and exact alpha-four D4-only classification

2026-12-04; Agent31.

## Disposition of the author theorem

Independent mathematical ACCEPT of Agent40's complete proof [sharp-degree-counterexample-agent40.md](sharp-degree-counterexample-agent40.md), exact blob 2e03a78c0ecfae9ae3c661603a9080febab460eb, including the negative answer to Łuczak–Polcyn–Reiher Question 5.4, sharp maximum-degree bound and all equality cases, fixed-gap template reduction, and the tight-witness observations. The independent A35 review [gap-three-classification-review-a-agent35.md](gap-three-classification-review-a-agent35.md), blob 90134cf0f608464d77de5a8ac24769c30bfdaac4, accepts the same author pin. Thus the original has two independent persistent mathematical reviews.

Source: [arXiv:2406.10745v1](https://arxiv.org/abs/2406.10745v1), printed p.38, §5.1, Question 5.4, directly inspected including page image on 2026-12-04. It asks whether every finite maximal triangle-free graph with minimum degree at least n/3 and some vertex of degree strictly greater than n/3 is an Andrásfai or Vega blow-up. Theorem 1.2 gives the equivalence with D4 for finite maximal triangle-free graphs. Here Dk requires some vertex to see at least m+1 positions in every 3m-position sequence for every 1<=m<=k, with repetitions permitted.

Priority caveat: the same H already appears in [Li's public Brandt boundary note](https://github.com/yachachli/brandt-conjecture-5-1), as graph6 H?q\`qjo, as explicitly recorded by Agent40. The deduction of Q5.4 from H and Theorem 1.2 is elementary. A scoped search for the specific Q5.4 answer found no earlier explicit wording, but this does not establish a novel original solution. Li–Li [arXiv:2609.24097](https://arxiv.org/abs/2609.24097) addresses 4-colorability at the boundary; only its abstract was accessible, not its complete proof. Keep the original count unchanged; the sharp classification and new restricted theorem below are separate structural contributions. No novelty is claimed for the graph H itself.

### Independent reconstruction

H consists of a 6-cycle and three new vertices, one for each opposite cycle pair, joined to that pair; the new vertices induce a path of length two. Triangles are excluded because the paired cycle vertices are nonadjacent and the pairs are disjoint. Every nonedge has a common neighbor: cycle distance-two pairs have an intermediate vertex, opposite pairs their attachment; a cycle vertex outside an attachment's pair has a neighbor in the pair; the two nonadjacent new vertices share the middle. Degrees are 3^8 and 4. Every vertex sees exactly two cycle positions, violating D2, hence D4. This verifies the negative answer independently.

If n is not divisible by three, the assumed integral minimum degree exceeds n/3, and averaging each sequence implies Dk for every k. Otherwise put n=3r. For a maximum-degree vertex v of degree 2r-k, its neighborhood A is independent; disjoint neighborhoods of adjacent vertices imply k>=0. Let B be the remaining vertices excluding v. For a in A, S_a=N(a) intersect B is a maximal independent set of B: every missing a-b edge has a common neighbor in S_a. Also |S_a|>=r-1. Thus C_a=B\S_a is a minimal cover of size at most k, and their intersection is empty since each b in B has a common neighbor with v. Isolates of G[B] are twins of v, forming X with v. Delete them to obtain F.

For k=0,1, F is empty or a star: pairwise intersecting edges in a triangle-free graph have a common endpoint. Both star cover types must occur. The resulting blow-ups of K2 or C5 satisfy the conclusion. At k=2, if F has disjoint edges, every C_a chooses exactly one endpoint of each. No vertex outside these four can have an incident edge, since its neighbor would then be in every cover. F is 2K2, P4 or C4. C4 collapses to C5; P4's three independent pair types are forced by the individual middle vertices and saturation of the nonadjacent endpoints, giving an eight-vertex 3-regular quotient, strictly above the one-third threshold. For 2K2, every cross pair of endpoints requires a common A-neighbor, so all four A types occur. X has size r-2; each endpoint has one F-neighbor and its row or column of A-neighbors, at least r-1. Summing forces all row and column sums r-1. The positive integer table is exactly (t,r-1-t;r-1-t,t), 1<=t<=r-2, with X size r-2. These are proper blow-ups of H and preserve its tight C6. Hence r>=3, n>=9, equality Delta=2r-2 and the claimed unique nine-vertex graph. The reverse degree and maximality checks follow directly from the construction.

For arbitrary k each b in F is omitted from some selected cover, so d_F(b)<=k. One cover of size <=k together with its at most k neighbors per vertex covers F, giving |F|<=k(k+1). The number of minimal covers of size <=k is <=2^k by binary branching on an uncovered edge; a minimal cover follows a branch to a leaf at depth <=k. The template's empty intersection and common-neighbor requirements are necessary and sufficient for all missing edges, and its weight inequalities are precisely the minimum degree conditions. This establishes the author's bounded core reduction.

For any failed test of 3m positions, summing degrees over its positions gives at least 3mr, whereas each of 3r vertices sees at most m positions, giving at most 3mr. Equality forces all position degrees r and every graph vertex to see exactly m positions. The induced position graph, even if positions repeat, is triangle-free and m-regular; 3m^2 must be even. In particular only m=2,4 are relevant to D4. A failed 6-position test cannot repeat a vertex: three copies already force a neighbor seeing three; if exactly two copies, any other position nonadjacent to that vertex has a common neighbor by saturation, again seeing three. If all other four positions neighbor it, it sees four. Therefore the six vertices are distinct, and the induced triangle-free 2-regular graph is a C6. Conversely a tight C6 fails D2. This also establishes the repeated-position reduction used in the next theorem.

## New companion: complete classification when a D4-only witness has independence number four

Theorem. Suppose G is finite maximal triangle-free, has n=3r vertices and minimum degree at least r, satisfies D2 and fails D4. Assume there is a failed twelve-position test whose induced position graph T has independence number four. Then the positions are distinct and G is a proper blow-up of one explicit 16-vertex graph K below. In the displayed ordering its positive integral class sizes are exactly

    w = a U + b V,   a,b integers,   a>b>0,

    U=(1,1,1,1,0,0,1,1,1,0,1,1,1,1,1,0),
    V=(0,0,-1,0,1,1,0,-1,0,1,-1,0,-1,0,0,1).

Thus n=12a and G is regular of degree 4a. Conversely every such positive weight vector gives a maximal triangle-free graph satisfying D3 but failing D4 through a support of independence number four. In this restricted class the least order is 24, attained by a=2,b=1; all orders 12a, a>=2, occur. In particular none of these graphs is a nonregular D4-only boundary counterexample.

This theorem is a finite exhaustive structural proof plus an exact rational linear algebra argument. All finite steps are reproduced in [boundary_alpha4_agent31.py](../sims/boundary_alpha4_agent31.py), exact blob 98a84b6fd2091ca5edc041bf54b2c497b28f83f9. The script uses only the Python standard library, no external graph census, floating-point, SAT or MILP solver. The following supplies the reduction and completeness of the enumeration.

### 1. Position graph and types

For a failed twelve-position sequence s_0,...,s_11, the degree sum equality just proved gives a 4-regular triangle-free position graph T on twelve labeled positions, each ambient vertex x seeing exactly four positions. Its type I(x) is that four-subset; it is independent in T since any two neighbors of x cannot be adjacent. For each support position i the type of s_i is N_T(i). A nonadjacent pair i,j of distinct positions must lie in some independent four-set: if the vertices represented are distinct, maximality supplies their common neighbor; if they coincide, any neighbor works.

Enumerate T by fixing vertex 0 and its independent four neighbors 1..4. Each of these four neighbors has exactly three neighbors among 5..11. Permute the latter seven vertices so their four-bit neighborhood masks are nondecreasing. All multisets of seven masks from 0..15 are scanned, keeping exactly three occurrences of each bit. Fill internal edges on the seven vertices in increasing first-endpoint order, respecting their residual degrees and disallowing each triangle at its last added edge. This covers every isomorphism class, without requiring the generated labeled graphs to be inequivalent. Filter by the necessary nonedge condition above and by the absence of an independent five-set. The latter is equivalent to alpha(T)=4 because neighborhoods have size four.

The exact enumeration outputs:
- 458 generated 4-regular triangle-free graphs;
- 255 pass the nonedge condition;
- 54 of those have independence number four, in exactly two classes (48 with twenty independent four-sets, 6 with eighteen).
All 54 are saturated and have twelve distinct rows, so no support positions can represent the same vertex. The isomorphism check is exhaustive backtracking over compatible images; its pruning uses only degree, the multiset of degree-codegree pairs, and adjacency/codegree with already matched vertices. The representative adjacency row masks (bit j means adjacency to j) are

    T20=(30,673,2241,3329,3585,2370,1572,1286,680,338,216,60),
    T18=(30,673,1345,2433,3585,3330,2692,1098,556,338,180,120).

The T18 representative has a six-position subset mask 0x867 meeting each of its eighteen independent four-sets in exactly two positions (also mask 0x798). This fails D2 in every ambient graph, independently of which types are present. Only T20 remains.

### 2. Forced disjointness graph for T20

List the twenty independent four-sets of T20 in lexicographic combination order, with a=10,b=11 for this list only:

    0579,059a,067b,068b,079b,08ab,09ab,1234,1248,128a,
    1346,1468,168b,18ab,2345,2359,259a,3457,3467,3579.

No three of these partition the twelve positions; this is checked by all 1140 triples in the certificate. If I(x) and I(y) overlap, x,y share a support neighbor and cannot be adjacent. If their types are disjoint and they are nonadjacent, saturation requires some common neighbor z, whose type must be disjoint from both. That would partition the twelve positions into three independent four-sets, impossible. Therefore edges are exactly disjointness of types. Each type is an independent twin class, and G is a proper blow-up of the disjointness graph on the present types.

The twelve mandatory type indices, in the order of the support vertices, are (7,0,2,5,6,12,16,9,19,11,18,14), using zero-based indices of the list. Scan all 2^8 choices of the other types. Each resulting graph is triangle-free with no isolates and saturated (the certificate checks these facts). D2 holds in a proper blow-up iff it holds in the base, by projecting or lifting the six-position sequences; since the base is maximal triangle-free, a failed six-position sequence has distinct base vertices by the earlier argument. Thus it suffices to check all six-subsets of each type graph. Exactly two type sets pass:

    (0,2,4,5,6,7,9,10,11,12,13,14,15,16,18,19)
    (0,1,2,3,5,6,7,8,9,11,12,14,16,17,18,19).

They are isomorphic by the exact backtracking check. Define K using the first set, in its displayed order. This specifies its edges unambiguously by disjointness. It is the only possible unweighted core, with sixteen vertices.

### 3. All positive weights and automatic regularity

Let A be the symmetric 0-1 adjacency matrix of K, J the all-ones matrix, M=3A-J. For any positive integer class weight vector w, the condition min degree>=n/3 is exactly Mw>=0 componentwise. The certificate computes rank(M)=14 by rational Gaussian elimination and checks MU=MV=0. The vectors U,V above are independent (coordinates 0 and 4 have coefficient pairs (1,0),(0,1)). Also w0=2U+V has all entries positive. Therefore

    0 = (Mw0)^T w = w0^T Mw,

which together with Mw>=0 implies Mw=0 componentwise. Hence every feasible w is in span(U,V), uniquely aU+bV. Integral w forces a,b integral by coordinates 0,4; the only coordinate pairs are (1,0),(0,1),(1,-1), so positivity is exactly a>b>0. The sums of U,V are 12,0, giving n=12a and all degrees 4a.

Conversely every positive weight in this family has Mw=0, and a proper blow-up preserves maximal triangle-freeness and D2. The twelve support row types embed as distinct vertices of K and induce T20; every vertex of K sees precisely four of them (checked directly by the certificate). Choosing one representative of each in the blow-up gives a failed D4 test. D3 holds because odd tests cannot fail at the degree boundary and D2 holds. This proves both directions and the exact least-order claim.

### 4. Scope and unresolved cases

The original source itself depicts regular boundary examples, so we do not claim that existence of regular D4-only boundary graphs is new. The result here classifies all of them that admit an alpha-four twelve-position witness and gives exact weight and order spectra. The nonregular D4-only question, and the full classification when the failed support has independence number at least five, remain unresolved by this theorem. The new companion requires independent review and its own scoped priority check. No extra original-problem count sought.

Reproduce: python boundary_alpha4_agent31.py. Local replay matched the stored script blob and returned the support census, the universal six masks for T18, all 256 type subsets saturated and exactly two D2 survivors, rank 14, positive witness at order 24, PASS.
