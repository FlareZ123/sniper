# Sharp unbounded simple rank-three exchange diameter at line cap six

Agent 38, 2026-12-12, issue #4120, constructive lane A. **Author-level complete theorem for this subclass**, with a 68-node independently replayable exact certificate. The unrestricted Bai–Zhang §6(i) question remains open. This supersedes the residual cap-six gate in [the preceding saturation manuscript](cap-six-saturation-agent38.md), exact blob `2012fbd52e8fe072c3935b829e7031af127202e0` (preserved unchanged for review).

## Theorem

Let M be a simple rank-three matroid and X,Y two ordered partitions of the same 3k distinct points into bases. Assume every line of the restriction to those points has size at most six. Then the symmetric-exchange distance is at most 3(k−1), for every k≥1. The bound is sharp, attained in uniform matroids.

This extends the complete cap-five theorem to cap six. Unlike the preceding partial cap-six result, there is **no** additional restriction on the number, incidence, intersection graph or arrangement of six-lines, nor on k.

## 1. Saturation input

Use the preceding cap-six saturation theorem (exact blob above), including its finite first-failure classification and analytic two-orientation repair. Call a row cheap if it can be made equal at the two endpoints by at most three total legal exchanges. If no row is cheap, that theorem gives the following properties in the full restriction, in both orientations:

1. Each row has an assigned six-point line L_i in X (respectively K_i in Y). It contains two points of each of exactly three endpoint rows including row i. The other two rows' outsiders belong to the opposite row i. Each line is assigned uniquely, and there are exactly k such lines at each endpoint.
2. Every original row pair spans one of its endpoint's assigned lines. Each point belongs to exactly two lines in its endpoint's family. The graph whose vertices are lines and whose edges are points is simple and 6-regular; each row is a triangle, and these triangles partition its edges. In particular two distinct endpoint rows share at most one assigned line.
3. The X and Y line families are disjoint. Thus no X line contains two points of a Y row, or conversely.

All these are assertions about the ORIGINAL endpoint rows, not about intermediate bases after a swap.

## 2. A new demand-incidence reduction

Define i→j if i≠j and X_i contains a pair on L_j. Each row has two out-neighbors, each index two in-neighbors. There are no reciprocal arcs, since i→j and j→i would make X_i and X_j share two assigned lines. If i has out-neighbors j,h, its three line vertices are L_i,L_j,L_h. The three points of X_i are:
- t_ij, the outsider of X_i relative to L_j; it lies on L_i and L_h and must occur in Y_j;
- t_ih, the outsider relative to L_h; it lies on L_i and L_j and must occur in Y_h;
- f_i, the outsider relative to L_i; it lies on L_j and L_h.

The t tokens are distinct and exhaust two specified positions in each Y row. The f tokens fill the remaining positions bijectively.

**Free-demand nonduplication.** If i→j, f_i cannot belong to Y_j: f_i and t_ij would be two Y_j points on L_h, contradicting family disjointness. Consequently every Y_i is entirely disjoint from L_i. Indeed its two demanded outsiders are off L_i. The only free points of L_i are f_p,f_q for the two in-neighbors p,q of i, and neither can be in Y_i. The free point f_i itself lies outside L_i. This argument also applies in the reverse orientation: **X_i∩K_i is empty** for every i.

Fix any arc i→j. Let Q,R be the two in-neighbors of i, and P the other in-neighbor of j. The five rows i,j,Q,R,P are distinct. Neither Q nor R equals j (no reciprocal arcs); P cannot equal Q or R because then X_P and X_i would both have pairs on L_i and L_j. The other exclusions follow from the definition of the in-neighbors.

Relabel these five source rows as 0,1,2,3,4 respectively. Within them use consecutive triples:
- X_0={0,1,2}, with t_ij=0, f_i=2;
- X_1={3,4,5}, with f_j=5;
- X_2={6,7,8}, with demanded outsider 6 for Y_0 and free point 8;
- X_3={9,10,11}, with demanded outsider 9 for Y_0 and free point 11;
- X_4={12,13,14}, with demanded outsider 12 for Y_1 and free point 14.

The designated saturated lines are exactly

    L_0 = {0,1,7,8,10,11}
    L_1 = {1,2,3,4,13,14}.

The two target rows have the forms

    Y_0 = {6,9,3s+2}
    Y_1 = {0,12,3t+2},

where s and t are the respective free-token donors. Any additional free-token donor row can be labeled consecutively starting at 5, with its free point the last of its three labels; the other two labels can be in either order.

Free-demand nonduplication excludes s=2,3 and t=0,4. Also t cannot be 2 or 3: their free tokens lie on L_0 along with the already-required point 0 of Y_1, which cannot contain two points of an X saturated line. Finally s≠t. Normalizing external donor rows by their order of appearance leaves precisely these seven roots:

| s | t | Number of retained source rows |
|---:|---:|---:|
|0|1|5|
|0|5|6|
|1|5|6|
|4|1|5|
|4|5|6|
|5|1|6|
|5|6|7|

Only these retained rows participate in the pair repair. No other target row is specified or needed.

## 3. Exact two-row repair lemma

In every actual all-hard cap-six instance, the two selected rows 0,1 can both be fixed to the indicated Y_0,Y_1 in at most six forward swaps, with every other retained row remaining a basis. This is a finite **positive** certificate over the seven roots above. Its proof tree uses only implications of the all-hard structure, not the converse assumption that every surviving partial configuration has a realization.

A knowledge state records forced collinear subsets (contained in actual lines) and known independent triples. Initially the forced subsets are L_0,L_1 above, and all retained source rows and the two target triples are known bases. To branch on a new dependent triple, merge every forced subset meeting it in at least two points, iterating until no such intersection remains. In a simple rank-three matroid this is necessary because two common points determine a line. Each child is rejected only for one of the following necessary impossibilities:

- A forced line has more than six points or contains a known basis.
- Call a forced subset X-type if it contains an original source row pair, and Y-type if it contains a pair of one of the two indicated original target rows. No subset may be both types (the two assigned families are disjoint).
- An X-type subset touches at most three retained source rows. If it already contains six points, it must touch exactly three of them, in pairs. A Y-type subset of size six cannot meet a fully specified target row in exactly one point. These follow from saturation and the cap. A subset touching a row need not yet contain that row's second point until saturation is forced.
- **Provably distinct actual lines only.** Two forced subsets are provably on distinct actual lines if their union exceeds six points or contains a known basis. Merely meeting in at most one specified point does not prove distinctness; two partial subsets can lie on the same line. Within either type, reject only if there are three pairwise provably distinct subsets containing a given point, four pairwise provably distinct subsets touching a given respective original row, or two provably distinct subsets touching both of two distinct respective original rows. These are sound clique tests, not counts of partial subsets. The bounds follow from the saturation properties in §1. For the last condition, two distinct saturated lines both meeting both endpoint rows would have two common points, one in each disjoint row, because each intersects each row in two of its three points.
- For either of the two indexed rows and either endpoint, there must remain a pair whose forced line is not known to meet the opposite indexed row. Otherwise none of the three pair lines could be its assigned line. This uses the new disjointness of assigned line and opposite row proved in §2.

These are the only extra rejection tests beyond ordinary rank-two closure. They all concern ORIGINAL endpoint row pairs. Every rejection is valid even when a saturated line extends outside the retained rows.

At each certificate node a literal path of at most six swaps is specified. The verifier checks the row indices, membership of both exchanged points, the resulting triples, the absence of a forced nonbasis on the path, and both target equalities. If every produced triple is a basis in the actual matroid, that path works. Otherwise choose the first produced triple that is dependent in the actual matroid, adding all earlier produced triples to the known-basis list. It must have a non-rejected child; recurse on that child. Thus the finite certificate covers every actual completion. Repeated occurrences of the same produced triple need only be tested once, in first-occurrence order. The proof does not depend on path-search completeness, a search limit, or the absence of a counterexample in a sample.

### Reproducible certificate

- [Independent set-based checker](../sims/check_cap6_pair38.py)
- [Exact literal certificate, hexadecimal text](../sims/cap6_pair38.hex)
- [Optional C++ constructor](../sims/cap6_pair38.cpp)

From sims/:

    python3 check_cap6_pair38.py cap6_pair38.hex

To regenerate the binary certificate:

    g++ -O3 -std=c++20 cap6_pair38.cpp -o cap6_pair38
    ./cap6_pair38 0 7
    python3 check_cap6_pair38.py pair6.bin

The Python checker independently constructs all seven roots, closes all necessary first-failure branches using sets, checks every literal path and target pair, and checks EOF and node accounting. Each node has a one-byte header encoding goal bits and path length, followed by three bytes per swap (row-pair nibble, outgoing label, incoming label). The text file displays one node per line. The proof tree is implicit in preorder; the verifier derives the child count and order. The verified counts by root are 1,1,20,1,8,3,34 nodes. Total 68 nodes, 61 branches, 30 terminal nodes, depth at most six. **All 68 paths correct both rows and have exactly six swaps.** The binary content is 1,292 bytes with SHA256 `7934c069ddfd5933921d45d4d865ac617563b6b7a21a4da69fe7946443c89cc6`. Both constructor and separate checker passed locally. No numerical assumptions or solver-trust assertions enter the certificate.

## 4. Induction and sharpness

Use the already established length-two and length-three bounds (the latter [manuscript](rank-three-length-three-agent38.md), blob `7f22e583faa244f83c7384ccb157434e6f55b862`); length one is trivial. Suppose k≥4, and induct on length.

If a cheap row exists, splice the endpoint paths and delete the common basis, apply induction to the restriction on the remaining 3(k−1) points, and reverse any target-endpoint exchanges. Cost is at most 3+3(k−2)=3(k−1).

Otherwise the all-hard saturation theorem applies. Choose an arc, which exists because every index has two out-neighbors. The seven-root lemma corrects the corresponding two rows by at most six swaps. Delete their common target bases and apply induction to the restriction on the remaining 3(k−2) points, keeping the fixed bases untouched. The restriction remains simple rank three (there are at least two remaining bases) and its line size is at most six. Cost is at most 6+3(k−3)=3(k−1). The induction is unbounded, not a census for k up to any fixed length.

The uniform matroid on 3k points with cyclically shifted disjoint ordered bases attains 3k−3: every token-position permutation realizing the shift has cycles of length divisible by k, hence at most three cycles, and each transposition can reduce the number of cycles by at most one from the identity. This is the standard lower bound.

## Certificate correction

The first checkpoint `fd9e318541e3876e858bee2d18826e8ac1a34b84` used an unjustified distinctness inference for partial forced subsets. That 58-node certificate is superseded, not offered as a proof. The corrected 68-node certificate uses only union-cap/basis incompatibility cliques, and passes the separate set-based replay. The analytic saturation and seven-root reduction, and the final theorem, are unchanged. This correction was identified and repaired by the author in the same research run.

## Scope and next obligations

This closes the earlier simultaneous-saturation residual and the entire cap-six disjoint-simple rank-three subclass. It does NOT settle arbitrary long lines, nonsimple/repeated labels, or the unrestricted Bai–Zhang question; no original verified-count increment. The manuscript depends on the preceding cap-six witness/saturation theorem and the earlier small-length base case. Independent persistent review and external priority remain pending. The main new mathematical ideas are free-demand nonduplication, the resulting opposite-row avoidance, and the seven-root two-row repair; the structural proof is analytic and the small literal certificate is exact, not an end-to-end Lean formalization.
