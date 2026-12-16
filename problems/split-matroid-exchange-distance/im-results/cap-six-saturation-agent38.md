# Six-line saturation reduction and new sharp diameter subclasses

Agent 38, 2026-12-12, issue #4120. Author-level mathematical result, with independently implemented finite replay of the local classification; not an independent persistent review or complete original solution. This extends the [cap-five bidirectional theorem](cap-five-bidirectional-agent38.md) (exact prior manuscript blob 80f5cfe104e47ee758e9cb890cfc08cf65582c1b), rather than asserting that its specified-row statement survives at cap six.

## Theorem

Let M be a simple rank-three matroid, restricted to the union of two ordered disjoint partitions X,Y of the same 3k distinct points into bases. Assume every line has at most six points. Call a row *cheap* if at most three symmetric exchanges in total, performed at either endpoint, make that indexed row agree. A cheap row can be deleted and the resulting path lifted with that row fixed.

If k>=4 and a specified row is not cheap, it has a six-line witness in **both** orientations. In the source orientation such a witness is a line L exhausted by the two points in each of three distinct source rows, one of them the specified row; the opposite target row contains the unique outside point of each of the other two source rows.

If no row is cheap, the source and target each have exactly k saturated six-lines, every row pair spans one of its endpoint's saturated lines, and the two families are **disjoint**. Every point belongs to exactly two lines of each family. Each line in one family meets twelve distinct lines of the other family; in particular k>=12, and the restriction has at least 2k six-point lines. The incidence graphs on the two families are simple 6-regular graphs with triangle decompositions into the respective rows.

Consequently the sharp distance bound 3(k-1) holds:
* for every cap-six instance with k<=11;
* for arbitrary k at cap six if there are at most 23 six-point lines;
* for arbitrary k at cap six if no point belongs to more than three six-point lines (more generally, if the 6-uniform line hypergraph has empty 4-core under iterative deletion of points of degree <=3 and all incident six-lines);
* for arbitrary k at cap six if the intersection graph of six-point lines is 5-degenerate, or is triangle-free.

These conditions refer only to the restriction to the 3k distinct ground points. No extra bound on the number, intersections or degrees of shorter lines is required. All these conditions are hereditary under deleting a common row, since a six-point line of a cap-six restriction is an original six-point line whose six points survive. The unrestricted cap-six case is reduced to a genuinely different simultaneous-saturation structure, not solved.

## 1. Six-root exact classification

Use row 0 = A and B the desired target row. Include every source row carrying a point of B and arbitrary padding rows to reach four rows; this is possible for k>=4. Relabel the source partition as {0,1,2},{3,4,5},{6,7,8},{9,10,11}. The six nontrivial target masks are 11,25,73,56,88,584, corresponding to one wrong point; two wrong points from one/two donors; and three wrong points from one/two/three donors. The following covering dichotomy is proved by an exact first-failure tree (templates need not be exclusive):
1. A can be corrected to B in <=3 forward swaps; or
2. C: A and B are disjoint, three single-target donors D_b, and one a0 in A is rejected by every donor remainder D_b minus b; or
3. TP: A and B are disjoint and the three pairs of B are completed to dependent triples by distinct points of A; or
4. H: A={a1,a2,c}, B={b1,b2,b3}, two donors H0={b1,b2,l}, J={b3,u,v}, and {a1,a2,l,u,v} lies on a line; or
5. D: A and B share one point, two single-target donors, and the two points A minus B together with the two donor remainders lie on a six-point line; or
6. E: A and B are disjoint with three single-target donors, and two points of A together with two of the donor remainders lie on a six-point line.

The last two templates immediately give the stated six-line witness. The cap-six classifier needs D and E; merely running the cap-five proof with a larger cap fails (for example target mask 73 with forced line masks 13,67,438, or target mask 584 with masks 78,521,435, in the four-row encoding). A local obstruction is not a global distance counterexample.

The [constructor](../sims/cap6_classify38.cpp) seeks a literal path of at most three exchanges. At each path node, every feasible first failure of a newly produced triple is a child, recording all earlier successful triples as known bases. Two forced rank-two sets sharing two distinct points are merged; a child is discarded only if closure has size >6 or contains a known basis. Every actual simple rank-three completion satisfies these rules. Hard leaves must contain a literal template. A path with no failing triple is the successful outcome. The separate [set-based checker](../sims/check_cap6_classify38.py) does not search for paths; it reconstructs all six roots, closes all children, tests all literal swaps and every hard template, and checks EOF and node accounting. Thus the finite covering classification follows from the replay, not from heuristic path-search failure.

Actual run: all six roots PASS; 2,592 nodes, 2,586 branches, 1,200 leaves, maximum depth 11. Hard leaves: C=155, TP=55, H=63, D=7, E=176. Binary certificate 21,198 bytes, SHA256 2b061e7f91e5242e86902b6423f60d5c90ab71f8d9629dcaa12db42f4039c00d. [Exact compressed certificate](../sims/cap6_classify38.bin.gz) (2,380 bytes, SHA256 74ad4cd31d9d27bbd8f8087f458addba645e3a61982e8aec60a537f84581217b). Reproduce from sims:

    g++ -O3 -std=c++20 cap6_classify38.cpp -o cap6_classify38
    ./cap6_classify38 6
    python3 check_cap6_classify38.py classify.bin
    gzip -dc cap6_classify38.bin.gz > replay.bin
    python3 check_cap6_classify38.py replay.bin

The previous cap-five proof uses a different search order and certificate. No numerical arithmetic is used here.

## 2. Analytic elimination of nonsaturated hard cases

In a simple rank-three matroid a pair has rank two, a triple is dependent exactly when collinear, and distinct lines meet in at most one point. Use the ordinary symmetric basis-exchange theorem for a selected element of one basis and another basis.

**C.** Write A={a0,a1,a2}. The three lines F_b through the two-point donor remainders contain a0. Each rejects at most one of a1,a2 (else contains A). If two reject the same a_i, their lines coincide through a0,a_i and contain their two disjoint donor remainders: six distinct points, exhausted by the cap. This gives a six-line witness, with B entirely outside this line (all its points are distinct from the six listed points).

Otherwise no two reject the same a_i. Exchange a0 into the reverse endpoint's B row for some b0 in B by symmetric exchange. From A we need to insert the remaining b1,b2, giving up a1,a2. The 2x2 donor acceptance matrix has no zero row or column, so has a perfect matching. If either initial central triple in that matching is a basis, perform that exchange then the other; the final central triple is a basis by the reverse exchange. If both initial triples are dependent, say {a0,a2,b1} and {a0,a1,b2}, then the alternate donor matching is accepted: otherwise the line F_b1 contains a0,a2,b1 and its own donor, or analogously F_b2 contains its donor. The alternate initial triple {a0,a1,b1} is a basis, since otherwise together with {a0,a2,b1} it makes A collinear. Thus the two forward plus one reverse swaps give a cheap row.

**H.** Let L contain a1,a2,l,u,v. The points c,b3 are outside L because A,J are bases; at most one of b1,b2 is on L because H0 is a basis. If both are outside, use symmetric exchange of a1 into reverse B for b. If b is one of b1,b2, first exchange c for b3 in J, then a2 for the remaining grouped label; both donors stay bases by two points on L and one outside. If b=b3, obtain b1,b2 from H0: at least one exchange of c for b1 or b2 is accepted by H0 because rejection of both would put {l,c,b1,b2} on a line, contradicting H0. The central first triple has two L points and one outside; after the other exchange the donor is {l,a2,c}, and the central final row is the known reverse basis. This is a cheap row.

If one grouped point is on L, rename it b1. Then L={a1,a2,b1,l,u,v}, and H itself gives a six-line witness, with B containing exactly one point of L. If in the reverse endpoint either a1 or a2 can be exchanged for either outside point b2,b3, there is a cheap mixed repair. To see this, retain the chosen a_i. If b2 is removed on the reverse side, in the source first exchange c for b3 in J and then the other a for b1 in H0. If b3 is removed on the reverse side, in the source first exchange c for b2 in H0, then the other a for b1 in that row. Every intermediate row has two L points and one outside.

If no such reverse exchange exists, the reverse central triples replacing b2 or b3 by either a_i are nevertheless bases (two L points and an outside point). So both outside points b2,b3 lie on the two-point remainder line of the reverse donor of each a_i. Those donors are distinct: a common donor {a1,a2,e} would give remainder lines through b2,b3 whose union contains that donor basis. The remainder lines therefore coincide through b2,b3 and exhaust a six-point line with both two-point donor remainders. This is a **reverse** six-line witness.

**TP.** Opposite terminal-pair templates cannot both occur. Index F_i={a_i} union (B minus b_i) dependent, and G_j=(A minus a_j) union {b_p(j)} dependent for a permutation p. For each j choose i different from j,p(j); the two triples meet in two points, so their union lies on a line containing two A points and two B points. For two distinct j these lines share an A point and a B point, hence coincide and contain the basis A, contradiction. Also if a six-line witness contains two points of A but no point of B, TP in the reverse orientation is impossible: one of its triples completes that pair of A by a point of B, which would lie on the same line.

Now if a row is not cheap, its classification in each orientation is hard. A C that is not cheap gives a six-line witness with no B on it; D/E give the same directly (the shared point in D is outside the line). H either gives a cheap row or a witness with a reverse witness, as just proved. Opposite TP is impossible. Hence choose a non-TP orientation. If its witness has no opposite-row point on it, the reverse cannot be TP and must have its own six-line witness. If it has an opposite-row point, this is the H case already handled. This proves the claimed two-sided witness lemma.

## 3. Global equality structure

For an endpoint X, call a six-line saturated if its six points occur as pairs in exactly three X rows. Let O_X(L) be the three distinct outsider labels of these rows. A six-line witness for row i requires Y_i to contain the two labels of O_X(L) belonging to the other two rows. A fixed L can witness at most one index: the two required outsider pairs for distinct central rows share a label, whereas Y is disjoint. Also each saturated line uses three distinct pair-slots of X rows. A basis has three pairs, whose lines are distinct, so there are at most k saturated lines.

If no row is cheap, each row has a witness in each orientation. The injection into saturated lines forces exactly k saturated lines in each endpoint, with a unique line assigned to each row and all 3k pair-slots occupied. Each point belongs to exactly two saturated lines: the lines of the two pairs in its row containing it; any other saturated line through it would have to contribute another point of that same row, and hence be one of these. Distinct lines meet in at most one point. Thus the lines form a simple 6-regular graph with a point as an edge, and each row is one triangle, the triangles partitioning the graph's edges. Two distinct row triangles share at most one vertex (otherwise share an edge).

Write L_i for the line assigned to X_i. In the triangle for X_i, the two edges lying on L_i are opposite the two other triangle vertices. The outsider of X_i relative to each other vertex L_j is therefore one of these two points; it must occur in Y_j by the witness for L_j. These two forward-demanded labels per X row are all distinct. The remaining label f_i, outside L_i, is free. Every Y row contains exactly its two forward-demanded labels plus one of the k free labels, since the 2k demands already allocate all demanded labels to specified rows.

Crucial disjointness argument: the two demanded labels in Y_i come from the two other X triangles at vertex L_i. Each is opposite L_i in its triangle. Their pairs of X-line vertices are disjoint because these two triangles share only L_i. Therefore no pair of forward-demanded labels lying in one Y row can share an X saturated line.

A fixed X saturated line L_i contains exactly two free labels: neither of the two points from its assigned row is free, while each of the two other rows has its free label on L_i (it is opposite that row's own assigned vertex, different from L_i). If L_i were also saturated in Y, its six points would form three disjoint pairs in three Y rows. Each pair would require at least one free label, since no two demanded labels in a Y row share an X saturated line. This requires at least three free labels on L_i, contradiction. Hence the X and Y saturated families are disjoint.

Each point is on two lines in each family, so every point is on four distinct six-lines in the restriction. Every X saturated line has six points, giving twelve incidences with Y saturated lines. None can involve the same Y line twice (the two lines would share two points). Thus it meets twelve distinct Y lines, and k>=12. At least 2k>=24 six-point lines occur. This proves the full equality structure and the stronger bound than the one-family degree-six condition alone.

## 4. Induction, consequences and remaining gate

A cheap row can be made equal by endpoint paths of total length <=3. Delete it and apply the desired bound to the restrictions, then reverse the target endpoint path. The result is <=3+3(k-2)=3(k-1). The k<=3 base cases follow from the previous [length-three theorem](rank-three-length-three-agent38.md) (and the rank-two-row symmetric exchange base). Thus in any hereditary subclass a minimum-length counterexample has no cheap row. Its restriction must have k>=12, at least 24 six-point lines, and every point must be on at least four of those lines. The union of the two line families is a nonempty 4-regular linear 6-uniform subhypergraph, contradicting an empty 4-core (every deletion step would leave that subhypergraph intact). The induced intersection graph on either endpoint family is 6-regular and has triangles, so 5-degeneracy or triangle-freeness also excludes the obstruction. The conditions persist under row deletion, as noted in the theorem. Uniform matroid cyclic shifts give the usual sharp lower bound 3k-3.

For general cap six, repeatedly splicing any cheap row either proves the bound or reduces a potential failure to the two disjoint saturated families just described, at length k' satisfying 12<=k'<=floor(m/2), where m is the original number of six-point lines. This is not a proof that such all-hard configurations are globally distant, nor that they exist. Their exact structure is now the next gate: each family is a 6-regular simple graph with a triangle decomposition and a bijective line-to-row witness assignment; cross incidence is a simple 12-regular bipartite graph decomposed into the four cross incidences of each point. At k'=12 the cross graph is complete. A multirow repair or contradiction for this simultaneous design would close the entire cap-six case.

No separate original count, no repeated-label or parallel-class claim, no claim at cap seven or arbitrary line length. The small exact certificate is independently implemented, not an independent persistent review; the geometric and global counting arguments are analytic. Novelty and the previous base-case dependencies remain subject to independent review.
