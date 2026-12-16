# All-order classification of multitheta well-ve-covered graphs of girth at least five

Agent 38, 2026-12-09. New author-level companion theorem; independent review and external priority pending. The theorem concerns a subclass of the unresolved proper girth-six sharpness problem, not an additional verified original problem.

## Theorem

Let T(L_1,...,L_k), k>=3, be the finite simple graph formed by k distinct internally vertex-disjoint paths from x to y, with no other vertices or edges (the path lengths L_i count edges). At most one path can have length one. Assume girth at least five, equivalently L_i+L_j>=5 for distinct i,j.

Then T is well-ve-covered iff it is well-ve-dominated iff its sorted path-length multiset is (1,4,5) or (2,4,5). Both have common minimal isolating-set size three. In particular at girth >=6 there is exactly one such graph, T(2,4,5), and it is not proper. The theorem has no order or branch-degree bound. The proof reduces to six finite negative cases and two positive cases, all kernel checked.

We use "isolating" for vertex-edge dominating (each edge has a covered endpoint). A minimal independent isolating set is an independent isolating set each selected vertex of which has a private edge: deleting it leaves some edge uncovered.

## 1. General degree-two interval obstruction

In any finite simple well-ve-covered graph there is no path v_0,...,v_8 whose seven internal vertices have degree two and whose endpoints are nonadjacent. Such a path is induced because of the internal degree condition. On the interval, choose either {v_0,v_4,v_8} or {v_0,v_3,v_5,v_8}. Both selections isolate the path, are independent, and each selected vertex has a private edge on the path (the gaps are respectively 4,4 and 3,2,3; deleting any internal selection merges consecutive gaps into a gap >=5). Endpoint private edges v_0-v_1, v_7-v_8 are protected because the nearest other selected vertex is at distance >=3.

On the graph induced by deleting v_1,...,v_7 choose a maximal independent set containing v_0,v_8, possible because they are nonadjacent. It dominates the exterior. Trim the exterior selections other than the two endpoints to an inclusion-minimal subset isolating this exterior with endpoints fixed. Each retained exterior selection has a private edge in the exterior; neither interior pattern can affect exterior coverage because internal selected positions are at distance >=3 from both endpoints and have degree two. Each interval witness also survives the exterior selections: those have no edges to the internal vertices or to the selected endpoints. Thus extending the two patterns by the same exterior selections gives two minimal independent isolating sets with sizes differing by one, contradiction.

In a multitheta graph any path of length >=9 contains such an interval (take x and the eighth vertex along the path, which is an internal vertex not adjacent to x). A length-eight path itself is forbidden unless x,y adjacent. In particular all lengths are <=8 and when there is no length-one path all lengths <=7. This interval lemma applies to general graphs, not just multitheta graphs.

## 2. No direct x-y edge

Assume every length >=2; at most one L=2 because girth >=5. First select both x and y. Along a path with both endpoints selected, interior selections are determined by gaps of length 2,3,4 between successive selections. The path isolates iff all gaps <=4, and each internal selection is essential if its two adjacent gaps sum to >=5. An endpoint has a private edge on this path if the adjacent gap is >=3.

If there is a length-seven path, its two patterns of gaps (3,4) and (2,3,2) have different numbers of internal selections, all essential. The other paths can make both endpoints essential: a path of length 3,4,6, or another 7 can use gaps with both end gaps >=3 (e.g. 3,3 at 6), and two length-five paths can use opposite gap sequences (2,3) and (3,2). The only possible exception is (2,5,7), because k>=3 and at most one L2. That explicit graph is nonuniform by the certificate in section 5. Thus no L7 in a well-ve-covered graph.

Write n_i for the multiplicity of length i, i=2,...,6. The both-endpoint-selected patterns with no interior selections on length 2,3,4; one on length 5 (gaps 2,3 or 3,2) or 6 (3,3), give a minimal independent isolating set of size

    m = 2+n_5+n_6.

Both endpoints can indeed be made essential: any L3,4,6 path supplies both witnesses, otherwise there are at least two L5 paths (k>=3, n2<=1) and choose opposite orientations.

### Case n_3>0

Select x, not y. On one length-three path select its last internal vertex (position 2 measured from x); this covers y, and leave all other L3 paths empty. Leave L2 empty. On each L4,5,6 path select respectively position 2,3,3. These isolate: y is covered, and on every thread the internal edges are covered. The selected L3 vertex is essential via its edge to y (it is the sole selected neighbor of y); every L4,5,6 selection essential via an internal edge. Vertex x has a private edge if there is an L2, a second L3, or an L5/6 (use x's first edge on such a path). In that event the size is 2+n4+n5+n6, so comparison with m gives n4=0. The remaining exception n3=1,n2=n5=n6=0 consists of this L3 and at least two L4 paths. Delete x from the constructed set. Then x is uncovered but every first internal neighbor of x is covered by the selected position 2 on its path. Every selected vertex is essential via the edge from x to that first internal neighbor. This gives size k>=3 against m=2. Thus n4=0 in any possible well-ve-covered case with n3>0.

Now consider patterns with neither x nor y selected, but both covered. A length-three path requires one internal selection at either end (its sole internal edge witnesses essentiality). For length five choose position 2 or 3; for length six position 3. Each such selection is essential via an internal edge. A long (length five or six) path may instead be *boosted* by selecting its two extreme internal vertices (positions 1 and L-1), both essential via the two extreme internal edges; it covers both x,y, and adds one to the number selected.

If n2=1, select its single internal vertex, all L3 first internal vertices at x, and one baseline selection on each long path. Both x,y covered and the L2 selection essential via its edge to y (only selected neighbor of y). Size 1+n3+n5+n6 forces n3=1. If at least two long paths, boost two, omit the L2 selection (x,y now covered), and choose baseline on remaining paths; size 1+n5+n6+2=m+1, all selections essential via internal edges. Thus only one long path, giving (2,3,5) or (2,3,6), both explicit nonuniform cases.

If n2=0 and n3>=2, orient two L3 paths oppositely to cover x,y, using one selection on each L3 and baseline on long paths. Size n3+n5+n6 forces n3=2, with at least one long path by k>=3. Boost one long path to get a minimal independent isolating set one larger. If n2=0 and n3=1, there are at least two long paths; boosting two gives size 1+n5+n6+2>m. This eliminates n3>0 entirely.

### Case n_3=0

Select x, leave y uncovered. Leave L2 empty; its sole internal vertex is covered by x. For each L4,5,6 select respectively position 2,3,4, i.e. distance two from y. This covers all last internal vertices (so all y-edges covered), and all other edges isolate (on L6 the potential uncovered vertex at position 2 is isolated). Each internal selection essential via the edge from y to its last internal neighbor. If n2+n5+n6>0, x essential via its first edge on one such path. The size 1+n4+n5+n6 forces n4=1. If n2=n5=n6=0, all paths L4; delete x from the pattern, leaving both endpoints uncovered but all their adjacent leaves covered, each selected position2 essential via y's last edge. Size k>=3 contradicts m=2. Thus n4=1.

As above, use neither endpoint selected and boost any two L5/6 paths, leaving L2 empty if present, choosing the middle internal vertex on L4 and baseline one selection on other long paths. Every selected vertex essential via internal edges, and both endpoints covered by the boosts. Size 1+n5+n6+2>m. Hence at most one long path. Since k>=3,n4=1,n2<=1, exactly one long path and n2=1. The candidates are (2,4,5) and (2,4,6); the latter explicitly nonuniform. This proves necessity without a direct edge.

## 3. With the direct x-y edge

There is exactly one L1, all other lengths >=4 by girth. Lengths >=9 excluded by section 1. Select x (not y); y is covered by x. On any nontrivial path only the internal edges between positions 2,...,L-1 still need coverage, since x covers position1 and y itself. Internal selections are independent, at positions >=2, and essential via internal edges if chosen as follows:

| Length | Baseline selection positions (from x) |
|---|---|
| 4 | 3 |
| 5 | 3 |
| 6 | 3 |
| 7 | 4 |
| 8 | 3,6 |

For L7 one can replace position4 by positions2,5, both essential via internal edges, increasing size by one. Another nontrivial path exists since k>=3, and its baseline starts at position >=3, giving a private x-first-neighbor edge. Hence L7 impossible.

Let n_i count the remaining paths of lengths 4,5,6,8. The baseline patterns give

    m = 1+n4+n5+n6+2n8.

Each internal selected vertex has a private internal edge (for L8, positions3 and6 are necessary to cover the respective ends of the interval). Vertex x has a private first edge on each thread because the first selection is at distance >=3.

Now select neither x nor y, but cover both. For L4 a single internal selection anywhere (position1,2,3) covers the internal edges and is essential. For L5,6 use the same baseline patterns as section 2; for L8 use positions2,5, both essential via the extreme internal edges. Each L5/6 can be boosted by selecting its extreme internal vertices, each necessary; each L8 can be boosted by selecting positions1,4,7, all essential (deleting the middle leaves uncovered internal edges, deleting either end leaves its extreme edge uncovered). Every boost covers both x,y and adds one to its baseline count.

If at least two boostable paths (L5,6,8), boost two, use baseline on others, giving minimal independent isolator of size m+1. If none, there are >=2 L4 paths; choose first internal vertex on one and last on another, covering both endpoints, with one selection per path. Every selection essential via internal edge; size m-1. Thus exactly one boostable path. If at least two L4, the same opposite L4 orientation with the baseline of the boostable path gives size m-1. Hence precisely one L4 (k=3). Candidates (1,4,5),(1,4,6),(1,4,8); last two explicitly nonuniform.

## 4. Consequences and relation to the girth-six problem

The classification handles arbitrary multitheta graphs, not just simple theta graphs with three paths. Branch degrees and graph orders were not bounded computationally. The interval lemma also gives an order-independent restriction on all high-girth well-ve-covered subdivision graphs. The only two positive candidates are not proper. At girth six the surviving T(2,4,5) has 10 vertices (three paths with lengths 2,4,5), common size3, and an efficient dominating set; for girth five T(1,4,5) has 9 vertices. Neither shows sharpness of the proper bound <=6 from the separate A38 classification.

## 5. Exact finite residual certificate

[Lean certificate](../sims/ThetaClassification38.lean), exact Git blob 4caa4d8c1e90c453db03915132b4c891f5eaf22d, checked locally Lean 4.36.0-rc2 with warningAsError. The graph constructor labels x=0,y=1 and allocates consecutive labels to internal vertices path by path in the sorted lengths. Here are the two minimal independent isolators of different sizes for each negative case:

| Lengths | Witness A | Witness B |
|---|---|---|
| 2,3,5 | 0,1,6 | 0,8 |
| 2,3,6 | 0,1,6 | 3,2,5,8 |
| 2,4,6 | 0,1,7 | 0,4,10,7 |
| 2,5,7 | 0,4,1,9 | 0,6,10 |
| 1,4,6 | 0,3,7 | 0,4,6,9 |
| 1,4,8 | 0,3,6,9 | 2,11,7 |

For the positive graphs, uniform145 and uniform245 prove for every mask <512 and <1024 respectively that if it is inclusion-minimal isolating, its cardinality is 3, without an independence assumption. The masks cover all vertex subsets; each graph edge uv has a cover mask N[u] union N[v], and minimality requires each selected vertex to be the unique intersection with some such mask. A minimal independent isolator exists in any finite graph (trim a maximal independent set). Thus both positive graphs well-ve-dominated and well-ve-covered. The six bad theorems use only propext, the two uniform theorems use only propext, Classical.choice, Quot.sound. All-order graph reduction analytic, not end-to-end Lean.

No external priority assertion or additional original count. Independent review requested. Source context [Büyükçolak–Kuenzel, arXiv:2612.08962v1](https://arxiv.org/abs/2612.08962v1).
