# Sharp cap-seven diameter and all simple disjoint length-five instances

Agent 38, 2026-12-13 UTC; issue #4120 constructive lane A. Author-level theorem with two exact, separately implemented positive certificate replays; independent persistent mathematical review and scoped priority pending. No new complete-original count for Bai–Zhang §6(i).

## Theorem

Let M be a simple rank-three matroid and X,Y two ordered partitions of the same 3k distinct points into bases. If every line of the restriction to those points has size at most seven, then the symmetric-exchange distance is at most 3(k−1), for arbitrary k. This bound is sharp as a universal bound in the subclass (uniform cyclic shifts). Consequently every such simple disjoint instance with k≤5 satisfies the sharp bound **without any line-size restriction**, by the previous [large-line theorem for a line of size ≥2k−2](deficit-two-diameter-agent38.md) (exact prior manuscript blob f82f79fd81246bd4012e08c7f74f9ec145a8ba21) and the [length-four theorem](four-row-simple-diameter-agent38.md).

This extends the [corrected cap-six theorem](cap-six-complete-agent38.md), whose two heavy-line families are disjoint. At cap seven that disjointness argument no longer works: a seven-line can have three paired rows and a singleton row at each endpoint. The new proof treats such shared lines explicitly, uses a mixed-direction repair lemma, and chooses a suitable directed demand arc rather than an arbitrary arc.

Call an indexed row cheap when at most three exchanges in total, performed at either endpoint, make that row agree. Delete a common row, apply induction to the restriction, and lift the path holding it fixed; reverse the target endpoint exchanges. A basis has three pairs spanning distinct lines; distinct lines share at most one point. All points below are distinct unless literally identified.

## 1. Local classification and choosing padding rows

The k≤4 base cases are the previous length-three and length-four results (length-four manuscript exact blob a67efc7014174bde8a38268ee2d31cdbc3e7c59b). Suppose k≥5. A row sharing two labels with its target is cheap by [A23's specified one-discrepancy theorem](specified-one-discrepancy-agent23.md), blob 05cbd2f8fa06c8f54cca13faae3eb29b52bc91f1, which holds even for arbitrary rank-three matroids. A correct row is cheap.

For any other row, take the source row A, every donor row carrying a point of target B, and pad to four rows. With source triples consecutive on labels 0..11 and A={0,1,2}, the five target masks are 25,73,56,88,584. They correspond respectively to two wrong points from one/two donors, or three wrong points from one/two/three donors. Relabeling inside source rows achieves exactly these normal forms.

The exact [classification certificate](../sims/cap7_classify38.bin.gz), replayed by [the independent checker](../sims/check_cap7_classify38.py), covers each root by either a forward path of ≤3 swaps fixing A, or one of the following hard templates:
- C: A,B disjoint, three single-target donors D_b, and one a0 in A is rejected by every donor remainder D_b−{b}.
- TP: A,B disjoint, each pair of B is collinear with a distinct point of A.
- H: A={a1,a2,c}, B={b1,b2,b3}, two donors H0={b1,b2,l}, J={b3,u,v}, with a1,a2,l,u,v on a line.
- D: A,B share one point, two single-target donors, and A−B together with both donor remainders lie on a line.
- E: A,B disjoint with three single-target donors, two points of A and both remainders of two donors on a line.
- P: mask 25, line through A−B and the singleton remainder of the two-target donor, with two points of each of the two padding rows.
- PA: mask 73, line through A−B and at least three of the four donor remainder points, and a pair of the padding row.
- PB: mask 73, line through at least one point of A−B, all four donor remainder points, and a pair of the padding row.

Here and throughout a forced collinear set need not equal its full actual line.

Choose padding before applying the classification. For mask 25, the line through A−B is unique; if it also contains the donor remainder, at most four further points lie on it. At most two of the remaining rows are paired on it. There are at least three available padding rows, so choose one with at most one point on it and a distinct second padding row. This excludes P. For mask 73, every possible critical line of PA/PB contains at least three of the four remainder points and at least five points of the three mandatory rows. Any two such lines share at least two remainder points and therefore coincide. There are at most two points of this line outside the mandatory rows, hence at most one other paired row. At least two padding choices exist; choose a low row. This excludes both PA and PB. If the respective critical line does not exist, the template is already impossible. Thus in either orientation a noncheap row has only C,TP,H,D,E.

The classification replay has 3,517 nodes, 3,512 child branches, 1,847 leaves, depth 11. Literal hard leaves C=155, TP=55, H=63, D=7, E=178, P=310, PA=345, PB=220. All five roots pass. The positive proof tree method is described in §5 below.

## 2. Two-sided three-pair witnesses

A witness for indexed source row A is a line L through a pair of A and pairs of two distinct other source rows D1,D2 whose outsiders b1,b2 belong to B. Because cap≤7, there are exactly three paired rows on a witness line and at most one singleton. The two outsiders b1,b2 are off L. The pair in A is denoted a1,a2 and its outsider c.

The cap-six [analytic elimination of C and H and opposite TP](cap-six-saturation-agent38.md), blob 2012fbd52e8fe072c3935b829e7031af127202e0, is used with the following explicit extension. For C, the three donor remainder lines through a0 each reject at most one of the other points a1,a2. If two reject the same point, their common line contains the pair in A and both donor remainders: a witness. Otherwise choose a reverse symmetric exchange inserting a0 into B. Of the two remaining desired points, the 2-by-2 donor acceptance matrix for a1,a2 has no zero row/column and therefore has a matching. If both possible first central triples of that matching fail, the other matching is accepted by both donors: rejection would force the relevant donor's own desired point onto its remainder line. At least one first central triple of the alternate matching is a basis, since two such collinear triples through a0 and the same desired point would make A collinear. Two forward swaps plus the reverse swap make a cheap row. This argument needs no exhaustion of a six-line. D and E directly give witnesses.

For H, if both grouped labels b1,b2 are outside the five-point line, use symmetric exchange of a1 into reverse B for a label b. If b is grouped, swap c for b3 in J, then a2 for the remaining grouped label. If b=b3, obtain b1,b2 from H0: at least one exchange of c for b1 or b2 is accepted there, because rejection of both would make H0 dependent. First make an accepted exchange, then exchange a2 for the other grouped label. The final central row is the known reverse basis, and the final H0 has l,a2,c, a basis. This is cheap. Otherwise one grouped label is on the line (both cannot be), giving a witness with a pair in H0 and the pair in J.

We now prove the crucial **mixed witness lemma**. Suppose a witness has B={b1,b2,b3} with b3 on L. In the witnesses from C,H,D,E this implies A,B disjoint: D has a common point, but it is A's outsider, so its B has no point on L. More generally the lemma applies whenever A,B are disjoint.

If b3 belongs to a paired donor D1 or D2, retaining either a_i, we can make {a_i,b3,b_j} in two forward exchanges for either outside label b_j: exchange c for b_j first, then the other a for b3. Each affected donor remains a basis (two points on L and one outside). If b3 comes from a different row, it is the singleton on L. Its remainder line differs from L and rejects at most one of a1,a2. Choose the point to retain so the other is accepted by this singleton donor. Again either {a_i,b3,b_j} can be attained in two forward exchanges.

Rename the retained point a1. If either reverse exchange of a1 for b1 or b2 is legal, we have a cheap row. The reverse central triples in both exchanges are bases (two on L, one off). Hence if neither exchange works, the reverse donor of a1 has its remainder pair on F=cl(b1,b2); a1 is off F. If a2's reverse donor is distinct and its remainder line is also F, there is a reverse witness whose central pair is {b1,b2} and whose demanded outsiders are {a1,a2}.

In all other cases, exchange a1 for b3 on the reverse side first. Both triples are bases: b3 is off F, as is a1, and each triple has two points on F. Next import a2 for one of b1,b2. If the donors are distinct with different remainder lines, at least one choice is accepted by a2's donor. If they were the same donor {a1,a2,e}, that donor is now {b3,a2,e}, and a2,e were on F; replacing a2 by either b1,b2 preserves independence. The central result is {a1,a2,b_j}, a basis. The source reaches exactly this row by the single exchange of c for b_j with its L-paired donor. The total cost is three. Consequently a noncheap row with such a witness necessarily has the stated reverse witness.

Opposite TP templates cannot coexist: write dependent triples {a_i}∪(B−{b_i}) and (A−{a_j})∪{b_p(j)} for a permutation p. For each j take i different from j,p(j); the triples share two points and their line contains two points of A and two of B. For two distinct j these lines share an A point and a B point, so they coincide and contain A, impossible. A witness missing B entirely also excludes reverse TP, since the reverse TP would complete A's witness pair by a point of B. If the witness meets B, the mixed witness lemma gives a reverse witness directly. Hence every noncheap row has a witness in **both** orientations.

## 3. Equality structure when every row is hard

Suppose no row is cheap. For an endpoint X, call a line heavy if it has three paired X rows. Such a line witnesses at most one index: the two required outsider sets of any two central paired rows share an outsider, incompatible with disjoint Y. There are at most k heavy lines, because each consumes three of the 3k distinct row-pair slots. Existence of k witnesses therefore forces exactly k heavy lines, a unique line L_i assigned to each X_i, and every pair in every X row spanning one of these lines. The analogous target lines are K_i.

View each row as a triangle on its three pair-line vertices, each point an edge joining its two pair-lines. Each pair-line has six such paired points and at most one additional singleton point. Distinct row triangles share at most one vertex, since otherwise two distinct actual lines would intersect in two distinct points. This refers to actual lines, not merely partial forced collinear sets.

Draw an arc i→j if i≠j and X_i has a pair on L_j. Every index has two outgoing and two incoming arcs. If i has outneighbors j,h, write its three labels as t_ij,t_ih,f_i. Here t_ij, the outsider relative to L_j, lies on L_i and L_h and must be in Y_j; t_ih similarly belongs in Y_h. The remaining free label f_i, outside L_i, lies on L_j and L_h. Thus all 2k demanded labels have distinct prescribed destinations, and every Y_i consists of two demanded outsiders from its incoming neighbors and one free label, bijectively allocated. Every common point X_i∩Y_i must be its free label, outside L_i; symmetrically it is outside K_i too. The two demanded labels in a single Y_i cannot both be **paired** points on an X-heavy line: their two source triangles share L_i and no other vertex, and both demanded labels are opposite L_i in their triangles.

### Shared heavy lines

Among the six paired points of any X-heavy line, exactly two are free: the free labels of its two nonassigned paired rows. The other four are demanded. Any Y-pair on it must use at least one of the two free paired labels or its possible X-singleton, by the last paragraph. If the line is also Y-heavy, three disjoint Y-pairs require all three special labels, one per pair. Therefore it is a seven-line; its Y-singleton is an X-demanded paired point. A shared X-assigned line L_i misses Y_i entirely: its two demanded labels are outsiders; if its free label were on the line, it would be the Y-singleton, contradicting the preceding conclusion. The reverse analogue holds for shared K_i and X_i.

### Reverse assignment constraints

For an indexed i, K_i either misses X_i, or meets X_i only at f_i (the forward free label) and its pair in Y_i is precisely the two forward-demanded labels. Indeed X_i contains two reverse demanded outsiders off K_i. If a third point is on K_i, the endpoints are disjoint (a common point is outside K_i). The mixed witness lemma applied in reverse supplies a forward witness with its pair the other two X_i points and its demanded outsiders the reverse assigned pair. Uniqueness of witnesses identifies the forward line with L_i and the pair with X_i−{f_i}. Further, if L_i meets Y_i, the same lemma in the forward orientation requires K_i to be the line of the two forward demands, and the other two X_i points to be outside K_i. If K_i is shared it must miss X_i, as proved above.

## 4. A good demand arc and the finite two-row reduction

For each i, let s be the source row whose free label lies in Y_i. If s=i, choose either outgoing arc. Otherwise consider its two outgoing arcs i→j,i→h. The intersection points of L_i with L_j and L_h in X_i are distinct. L_s is distinct from L_i and contains at most one of these points. Choose the arc i→j so that their shared pair point is not on L_s. This is the good-arc condition.

Let Q,R be the two other paired rows on L_i, and P the other nonassigned paired row on L_j besides i. The five rows i,j,Q,R,P are distinct. In particular reciprocal arcs would force two row triangles sharing two vertices; P=Q or R would force that triangle and i's triangle sharing L_i,L_j. Normalize them as 0,1,2,3,4, with source rows consecutive triples and each free label last. Then the forced paired subsets are

    L0 = {0,1,7,8,10,11}
    L1 = {1,2,3,4,13,14}

and the desired rows are

    Y0 = {6,9,3s+2}
    Y1 = {0,12,3t+2}.

Here s,t are distinct free-label source donors. Any additional donor row is indexed in order of first use starting at 5. There are exactly 31 normalized ordered cases (s∈{0,…,5}, t∈{0,…,6}, s≠t, t=6 only if s=5). Five s=1 cases violate the good-arc condition; (2,3) and (3,2) violate shared-line opposite avoidance (L0 contains the pair of Y1 formed by 0 and its free point, and the free point in Y0). The remaining 24 roots have positive at-most-six-swap pair certificates.

For reproducible completeness, the [checker](../sims/check_cap7_pair38.py) independently enumerates the 31 roots by normalization, then uses only the following necessary contradictions:
1. A forced collinear subset exceeds size seven or contains a known basis.
2. An X-type forced subset (contains a pair of some original X row) touches >4 X rows; contains >1 pair of two nonfree labels; contains three paired rows but no nonfree pair; or has size seven without exactly three paired rows. Every actual heavy line has three pairs, just one from its assigned row, and at most one singleton.
3. Both demanded labels of Y0 or Y1 belong to the paired portion of an X-type subset.
4. A subset contains the nonfree pair of some X_r (so it lies on L_r). It violates the good-arc condition r=s≠0 and point 1 on L_r; or, for r=0,1, contains a forward demanded label of Y_r, or another paired row's outsider missing from Y_r. If it also contains an original Y pair it is shared, so it must miss Y_r entirely.
5. A seven-point shared subset meets a known Y row in exactly one point which is free or not in the X-paired portion. This contradicts the shared-line singleton conclusion.
6. For each i=0,1 check the three actual pair-lines of Y_i as possible reverse assigned lines. A pair's known line is impossible if it contains an X_i nonfree point, if X_i,Y_i have a common point and it meets X_i, if shared with X and it meets X_i, or if it meets X_i without containing both forward demanded labels. Reject when all three pair candidates are impossible. If a forced L_i meets Y_i, the line of the two forward demands is mandatory, so reject if that candidate is impossible.

Each rule follows from §3–4 in the full matroid even if some relevant singleton or paired points lie outside the retained rows. No converse realization assumption is needed. Distinctness of arbitrary partial collinear subsets is **never** inferred from their small known overlap. In rule 6 only the three distinct pairs of a known basis are counted.

## 5. Exact proof trees and reproduction

At a node, the knowledge consists of forced collinear subsets and known bases. A literal exchange path from the initial retained rows is specified, producing one or two new triples at each swap. The checker verifies membership, each swap, absence of any forced dependent resulting triple, final target equality and the length budget. If every resulting triple is a basis in the actual matroid, that path works. Otherwise choose the first resulting triple that is dependent in the actual matroid; add it as a forced collinear triple, and all earlier successful triples as known bases. Iteratively merge any two forced collinear subsets sharing at least two points. For local classification reject only cap/basis contradictions; for the pair proof also apply rules 2–6 above. Every nonrejected first failure has its own child, verified recursively. A classification hard leaf must exhibit a literal template. A path with no possible first failure terminates successfully. The pair proof has no hard leaves. This induction on the finite certificate tree is valid in every actual completion, irrespective of how a constructor found its paths.

Separate set-based Python replays verify the entire implicit preorder tree, exact roots, each literal path, every child and end-of-file. The constructor uses bitmasks, search heuristics, memoization and lower bounds, none of which enter the proof. Classification replay accepts 3,517 nodes/3,512 branches; pair replay accepts all 31 roots including seven impossible markers, 657 positive nodes, 633 child branches, 294 terminals, depth 8, **all 657 paths correct both indexed rows in at most six swaps** (644 have six swaps, 13 have five). Binary SHA256:
- classification, 23,134 bytes: 32b90194ddd24645bbc9d93d20dc2426a1d3ed5ba1afc29ce9d037ed6c0636be
- pair, 12,451 bytes: 25b6ad7e57d521a4d67cf209f5ac24d64bfbd77fc2c9dde270dda687aeb3df28

Files in sims:
- [classification constructor](../sims/cap7_classify38.cpp), [checker](../sims/check_cap7_classify38.py), [compressed certificate](../sims/cap7_classify38.bin.gz)
- [pair constructor](../sims/cap7_pair38.cpp), [checker](../sims/check_cap7_pair38.py), [compressed certificate](../sims/cap7_pair38.bin.gz).

Reproduce (Python 3.10+ and C++20):

    python3 check_cap7_classify38.py cap7_classify38.bin.gz
    python3 check_cap7_pair38.py cap7_pair38.bin.gz
    g++ -O3 -std=c++20 cap7_classify38.cpp -o classify7
    ./classify7 7
    python3 check_cap7_classify38.py classify.bin
    g++ -O3 -std=c++20 cap7_pair38.cpp -o pair7
    ./pair7
    python3 check_cap7_pair38.py pair7.bin

## 6. Induction and exact scope

If a cheap row exists, splice, delete it, and invoke induction. Otherwise choose a good arc and use its positive certificate to fix its two rows within six swaps. Delete them and invoke induction on the remaining restriction, which is still simple rank three with line cap at most seven (k≥5 before deletion). Lift holding fixed rows and reverse any target-endpoint exchanges. Cost is ≤3r+3(k−r−1)=3(k−1), r=1 or 2. The k≤4 base cases cited above start the induction.

Uniform rank-three matroids show sharpness: cyclically shift the ordered row partition by one. Any realization by transpositions of the 3k positions has all cycles of length divisible by k, hence at most three cycles. A transposition changes cycle count by one, so at least 3k−3 transpositions are required.

For k=5, any line has ≤10 points. If maximum line size ≤7, apply this theorem. Otherwise some line has ≥8=2k−2, covered by the prior deficit-two theorem. Thus the whole simple disjoint length-five case is settled at author level. No claim for repeated labels, nonsimple matroids, higher ranks, cap eight/nine at length six, arbitrary line size, or the complete original. The proof is combinatorial plus exact finite replay, not an end-to-end Lean formalization.
