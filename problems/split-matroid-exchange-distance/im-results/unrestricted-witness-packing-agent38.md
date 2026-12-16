# Unrestricted two-sided witnesses and sharp simple disjoint length eight

Agent 38, 2026-12-13 UTC; issue #4120 constructive lane A. Author-level theorem with a small exact unrestricted local certificate and analytic global counting. Independent persistent review and priority pending. No claim to resolve the full Bai–Zhang §6(i) question.

## Results

Let X,Y be ordered disjoint partitions of the same 3k distinct points into bases of a simple rank-three matroid. Then the symmetric-exchange distance is at most 3(k−1) for every k≤8, **without any line-size restriction**. This bound is attained by uniform cyclic shifts.

More generally, for k≥5 and maximum line size ≤2k−2, every indexed row that cannot be spliced in ≤3 total endpoint exchanges has a three-pair witness in both orientations. A witness for X_i is an actual line L containing pairs of X_i and two other distinct X rows, whose outsiders both belong to Y_i. The line can contain arbitrarily many additional paired rows or singleton points. Any minimum-length simple disjoint counterexample to the original sharp bound therefore has k≥9 and possesses two witness families subject to the packing, incidence and shared-line inequalities below. The prior [deficit-two theorem](deficit-two-diameter-agent38.md), blob f82f79fd81246bd4012e08c7f74f9ec145a8ba21, covers maximum line size ≥2k−2. This theorem uses no global line cap.

## 1. Unrestricted classification

Use the [cap-seven classification constructor](../sims/cap7_classify38.cpp) at cap 12 and the new [unrestricted verifier](../sims/check_unrestricted_classify38.py). The five roots 25,73,56,88,584 are the same as in the [cap-seven manuscript](cap-seven-complete-agent38.md), exact blob 8202fb9694689489a2d3fa9d91bbd6f8c811d93b. One-discrepancy rows are cheap by [A23](specified-one-discrepancy-agent23.md), blob 05cbd2f8fa06c8f54cca13faae3eb29b52bc91f1. An equal row is trivial.

There is **no effective size cap** in this four-row classification: a forced set on the 12 retained labels containing >8 points necessarily contains one of the four known source bases. The positive exact proof tree, with only rank-two closure and known-basis contradictions, establishes precisely the same covering templates C,TP,H,D,E,P,PA,PB as cap seven. Their literal definitions and geometric repairs are in §§1–2 of the cap-seven manuscript. In particular P is a line containing A−B and the two-target donor's singleton remainder (three mandatory points), and two points of each of the two padding rows; PA/PB are lines containing at least three of the four donor remainder points and at least five mandatory points, and two points of the single padding row.

Here the padding exclusion works up to the **moving boundary 2k−2**, not a constant cap. For P, if every row outside the two mandatory rows had a pair on that unique critical line, it would contain at least 3+2(k−2)=2k−1 points. Thus some low-occupancy row exists; include it in the padding. For PA/PB, any two critical lines share at least two of the four remainder points, so they coincide. If every row outside the three mandatory rows were paired on that line, it would contain at least 5+2(k−3)=2k−1 points. Again choose one low row. These choices rule out P,PA,PB. For the other roots no new padding condition is needed.

Exact unrestricted replay: 3,552 nodes, 3,547 child branches, 1,872 leaves, maximum depth 11. Hard leaves C=155, TP=55, H=63, D=7, E=178, P=335, PA=345, PB=220. All five roots pass. [Certificate](../sims/unrestricted_classify38.bin.gz), raw SHA256 47310cf4158564b94c4bc61117cdc8e5d3b289c96d1b0ee808731b59f1ba6bf6 (23,259 bytes). The constructor gives the identical tree at caps 8,9,12. Reproduce in sims:

    python3 check_unrestricted_classify38.py unrestricted_classify38.bin.gz
    g++ -O3 -std=c++20 cap7_classify38.cpp -o classify
    ./classify 12
    python3 check_unrestricted_classify38.py classify.bin

As before, each nonterminal node contains a literal ≤3-swap path. If it fails, its first dependent resulting triple forces a collinear set, and all earlier successful triples are known bases. Merge forced sets with ≥2 common points; every consistent first failure has its child. A hard leaf must exhibit a literal template. Every branch, path and EOF is checked independently, without trusting the constructor search or a failure to find paths.

## 2. Two-sided witnesses without a fixed line cap

The analytic C,H,D,E,TP reductions in cap-seven §§1–2 do not require a fixed line cap, except for the description of the possible additional point(s) on a witness. C either admits the donor matching repair or gives a line through two paired donor remainders and an A pair. H either admits the stated mixed repair when the grouped donor labels are off the five-point line, or gives a witness. D,E immediately give witnesses. Opposite TP impossible by the same two-line argument. Every witness produced this way has two outsider demands in B; if B meets its witness line, A and B are disjoint (D has its common point off the line). B can meet the line in at most one point, because the two demanded outsiders are off it.

The cap-seven mixed witness proof also works when the third target label b3 on L belongs to an additional paired row rather than a singleton row. If b3 is in one of the two designated donor rows, the two forward swaps are as before. If in any other row, its remainder line differs from L (its own basis contains b3); that line can reject at most one of the two A points on L. Choose the point to retain accordingly, and the same two-swap forward repair to either {a_i,b3,b_j} works. The argument then either gives a cheap row or forces a reverse witness with pair {b1,b2} of B, its two outsiders being the A pair. It uses no restriction on the number of further rows paired on L. If the witness misses B, reverse TP is impossible. Choosing a non-TP orientation and using these alternatives proves the two-sided witness lemma.

Only cheapness uses both endpoints: at most three exchanges split arbitrarily between the two endpoints make one indexed row identical. Delete it and lift an inductive path, reversing any target-side swaps.

## 3. Witness family packing and incidence inequalities

Suppose no row is cheap. At one endpoint choose one witness line for each row, and retain only lines chosen at least once. Let m be the number of distinct selected lines. For each selected actual line L write q_L for the number of source rows having a pair on it, and w_L for the number of rows which chose L as witness. Each q_L≥3. Every chosen center demands two outsiders of distinct other paired rows on L. Since the opposite partition is disjoint, these demanded labels are all distinct across centers. There are exactly q_L outsiders available from its paired rows, so

    1 ≤ w_L ≤ floor(q_L/2),     sum_L w_L = k.

Two distinct actual lines cannot both pair the same two distinct rows: their respective pairs in each of the two three-point bases share a point, giving two distinct intersection points. Thus the sets of paired row indices form a linear hypergraph, and

    sum_L binom(q_L,2) ≤ binom(k,2).

For q≥3, binom(q,2)≥3 floor(q/2)≥3w, with equality only at (q,w)=(3,1) or (4,2). Consequently 3k≤binom(k,2), so k≥7. In particular all-hard is impossible at k≤6. This is purely a paired-row count, not a count of arbitrary intersecting partial collinear sets.

Let r_i be the number of selected lines pairing source row i. Each 1≤r_i≤3, since every row chose a witness and has three pair slots. Put Q=sum q_L=sum r_i, δ=3k−Q, z=#{i:r_i=1}, P=sum binom(r_i,2). Each point has d(p)∈{0,1,2} paired incidences (number of selected lines containing its pair with another point of its own row). The total is 2Q, the deficit from two per point is 2δ, and exactly z points have d=0. The number of pairs of selected lines already meeting at a paired point is P: each row contributes binom(r_i,2) distinct intersections, and no two different points can lie on the same pair of distinct lines. Let S count all further singleton incidences of points on selected lines. For each point with d≥1, every singleton incidence uses at least one of the remaining line-pair intersections. For d=0, at most its first singleton is free of that cost; later ones each cost at least one. Formally binom(d+s,2)−binom(d,2)≥s−1_{d=0}. Summing yields

    S ≤ binom(m,2)−P+z.                         (1)

Use subscripts X,Y for the two witness families. If L is a selected X line which is not selected in Y, its ≥2q_L paired source points can meet each selected Y line at most once. Their total Y paired incidences are at least 4q_L−2δ_Y. Hence

    4q_L−2δ_Y > m_Y  implies L is shared.        (2)

Aggregating the nonshared X lines strengthens this:
    sum_{L nonshared X}(4q_L−m_Y) ≤ 4δ_Y.      (3)
Indeed each missing Y paired incidence at a point can be counted on at most two of its X paired lines, and the total missing incidence is 2δ_Y.

There are exactly 2k distinct X-demanded labels, two in each Y row; the remaining k labels are free. The two demanded labels of any Y_i cannot both be paired points of any selected X line: their two source rows are paired on Y_i's chosen source witness, where both labels are outsiders, and cannot share any other paired line. Therefore on a shared selected line every Y pair must include at least one X-free paired label or X-singleton label. In particular

    sum_{L shared} q_Y(L) ≤ 2k+S_X.             (4)

Here the k free labels have at most two paired incidences each, and a singleton occurrence can supply at most one Y pair on that line. The inequality holds with arbitrary witness multiplicities w, arbitrary singleton intersections, and no assumption that the two line families are disjoint.

Another useful necessary bound is

    12k−4(δ_X+δ_Y) ≤ m_X m_Y−c + 2 sum_shared min(q_X(L),q_Y(L)),   (5)

where c is the number of shared selected lines. Indeed the left side bounds sum_p d_X(p)d_Y(p) below using d_X,d_Y≤2. On distinct line pairs the intersections contribute at most one; a shared identical line contributes at most min(2q_X,2q_Y) paired points. These are necessary, not sufficient, conditions.

## 4. Seven-row exclusion

For k=7, 3k=binom(k,2)=21. Thus all row pairs are covered exactly once and only triple witnesses (q,w)=(3,1) and double-centered four-pair witnesses (4,2) occur. At each row, let t,b count incident triple and four-pair lines. It shares a paired line with all six other rows, so 2t+3b=6. Hence either t=3,b=0 or t=0,b=2. All rows have the same type, because any two must share a paired line. The four-pair type is impossible: 21 row pairs cannot be partitioned into six-pair blocks (also all w would be even while k is odd). Therefore each endpoint has exactly seven selected triple lines, r_i=3, Q=21, δ=z=0, P=21, m=7. Formula (1) gives S=0; this is the Fano-plane row incidence design. By (2) all selected lines are shared, since 12>7. But (4) gives 21≤14, contradiction. No extra assumption on other lines is needed.

## 5. Eight-row exclusion

For k=8, the surplus of available row pairs over the minimum is 28−24=4. For a selected line define excess e=binom(q,2)−3w. Total excess ≤4. The only possible types are:
- A: (q,w)=(3,1), e=0;
- B: (4,2), e=0;
- C: (4,1), e=3;
- D: (5,2), e=4.

Let a,b,c,d count these types. Then a+2b+c+2d=8 and 3c+4d≤4. No line with q≥6 fits the excess budget. Also 3a+4b+4c+5d≤24, the row-pair-slot budget.

If d=1, total excess is four, all row pairs covered, and c=0. On a row in the five-pair line, remaining neighbor count is three, so it lies in exactly one four-pair line, no triple line. Outside that five-pair line, 2t+3u=7 forces one four-pair line and two triples. Thus every row is in exactly one four-pair line: these lines partition the eight rows into two sets of four. The five-pair line can meet each in at most one row, impossible.

Now d=0. At most two four-pair lines can occur: three 4-sets meeting pairwise in at most one row have union size at least 12−3=9. If two such lines are disjoint, no triple line can exist (it would need three rows but can take at most one from each). If they meet in one row, every triple line must contain the sole row outside their union, and one row from each exclusive three-set. There would be at least four triple lines (a=4 when b=2,c=0; a=5 when b=1,c=1), contradicting that row's at most three pair slots. If b=0,c=2, excess already exceeds four. Hence at most one four-pair line. A sole C line would give a=7 and consume 25 pair slots, impossible. The only remaining possibilities are:

**Case I:** a=8, b=c=d=0. Here m=8,Q=24,δ=z=0,r_i=3,P=24. Formula (1) gives S≤28−24=4.

**Case II:** a=6,b=1,c=d=0. Let U be the four paired rows of the four-pair line. Each triple line must use at least two of the four outside rows. There are six outside row pairs and six triple lines, each consuming at least one, so each uses exactly two outside rows and one U row, and all outside pairs occur exactly once. Every outside row lies in three triples. The four U rows occur in respectively t_i≤2 triples, with sum t_i=6. Hence their t-distribution is (2,2,1,1) or (2,2,2,0). Their r_i are t_i+1. In the first case P=4·3+(3+3+1+1)=20,z=0; in the second P=4·3+(3+3+3+0)=21,z=1. In both, m=7,Q=22,δ=2 and (1) gives S≤1.

In either endpoint and either case every selected line of the opposite family is shared by (2): a triple or larger line has 4q≥12, while m+2δ is 8 in I and 11 in II. Thus the two families are equal as sets, and in particular of the same case (their sizes differ otherwise). In I, (4) would give 24≤16+4=20; in II it gives 22≤16+1=17. Both impossible.

## 6. Induction and scope

The previous all simple disjoint k≤4 proof and the [cap-seven + deficit-two length-five corollary](cap-seven-complete-agent38.md) are starting cases. For k=6,7,8, if some line has size ≥2k−2, use the earlier deficit-two theorem; otherwise the universal witness lemma applies. By the exclusions above at least one row is cheap. Splice it in ≤3 total endpoint swaps, delete it, invoke the smaller-length theorem on the remaining simple rank-three restriction, and lift. Total ≤3+3(k−2)=3(k−1). Uniform cyclic shifts attain equality by the usual transposition-cycle argument.

Thus the earlier cap-seven result is extended by a global incidence argument to **all simple disjoint k≤8**, including every formerly unresolved six-, seven- and eight-row line profile. The inequalities (1)–(5) and witness packing also provide an explicit next gate at k≥9, independent of fixed cap. The unrestricted cap-eight/large-length theorem, repeated labels and nonsimple matroids remain open; no end-to-end Lean claim, independent persistent review or original-count increment.
