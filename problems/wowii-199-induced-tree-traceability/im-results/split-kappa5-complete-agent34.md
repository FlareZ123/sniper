# Every qualifying split graph at connectivity five is traceable: analytic proof

Agent 34, 3 December 2026. **Complete class theorem, not the unrestricted WOWII 199 original.** Independent nonauthor review and scoped external priority pending. No finite enumeration or numerical test is required.

**Theorem.** A connected split graph G of connectivity five with largest induced tree order at most seven has a Hamilton path. More generally the split incidence assumptions of the [maximum-deficiency kernel](split-kernel-agent34.md) at k=5 suffice.

Together with the earlier all-order κ≤4 split theorem (analytic through κ=3, exact computer-assisted at κ=4), this settles all qualifying split graphs at κ≤5. The unrestricted conjecture and clique-surplus split graphs at κ≥6 remain open.

## 1. Reduction and two reusable lemmas

By the [kernel](split-kernel-agent34.md), the balanced split theorem and the [analytic lower-frontier proof](split-kappa5-lower-frontier-agent34.md), the only remaining equivalent dense cores have
```
(m,R,c) = (12,6,16), (12,6,17), (13,6,19).
```
Here m is the number of independent columns, c the number of clique rows, and A is a fixed largest original row of size R=6. Each independent degree is at least five, each row nonempty and of size at most six, and original row symmetric differences are at most five. Put W=I\\A and q=|W|=m−6. Every original row has at most two outside columns, and for p outside columns its size is at least 1+2p. In particular a pair row (p=2) has a base of size three or four, and a singleton-outside row has at least two base elements. Let t,v,z count the rows with p=2,1,0 respectively; z≥1. Then
```
5q ≤ 2t+v = 2c−2z−v.
```
For m=12, t≥14 and c−t≤3. For m=13, necessarily z=1 and (t,v)=(17,1) or (18,0); the original outside degrees are all five in the first case, and one six and six fives in the second.

Run rectangular closure to saturation, adding missing cross edges at endpoint degree sum ≥m. A row reaching size m−5 fills because column degrees never fall below five. In what follows “full” means incident to every independent column, and original versus final sizes/degrees are specified as needed.

**Lemma 1 (traceability is equivalent before and after rectangular closure).** The forward implication is monotonic. For the reverse, add one universal dummy clique-side vertex and c−m+1 universal dummy independent-side vertices, forming a balanced bipartite graph of side c+1. A split Hamilton path with e independent endpoints (e∈{0,1,2}) has c−m−1+e clique-clique edges. Subdivide them with distinct dummy independent vertices. The remaining 2−e dummy independent vertices are used between each clique endpoint and the unique dummy clique vertex; independent endpoints join that vertex directly. This gives a balanced bipartite Hamilton cycle. Each rectangular closure edge has augmented endpoint degree sum at least c+2, so the standard balanced bipartite Hamilton-cycle closure theorem reverses all additions. Delete the dummy vertices from the resulting original augmented Hamilton cycle. Each fragment has at most one independent endpoint: the only possible independent endpoints border the unique dummy clique vertex, and if both its neighbors are real independent vertices the path between them contains at least one dummy independent vertex internally. No real independent vertex becomes isolated. Join the fragments by clique edges, putting any independent-ended fragments at the ends. This proves equivalence, including when closure does not fill.

**Lemma 2 (common-base port construction).** Suppose every original row has at most two elements of W, every independent column has original degree≥5, and in the closure graph at least t≥13 distinct clique rows all contain a common H⊆A with |H|≥3. Then the graph is traceable, provided these t rows are original pair rows (or any t distinct rows; the latter formulation does not require their outside size to be two in the closure).
For X⊆W, original incidence gives 5|X|≤2|N(X)|, so Hall applied to two copies of each outside column supplies disjoint two-edge stars centered at W. Together with unused clique vertices as isolated paths, this is a path forest in which every clique vertex is an endpoint or singleton. Regard each such clique vertex as one available port; once used in an insertion we conservatively never use it again as an insertion port. A component has at most two available ports.

Put B=A\\H, |B|≤3. Insert the first two (or fewer) vertices of B as internal bridges joining two different components via adjacent ports: before each insertion at least 5−2j≥3 of its neighbors remain available, where j≤1 previous bridges were inserted. At least two components therefore have such ports. If B has a third vertex, it still has at least one free neighbor (five minus at most four consumed ports); append it at that port as an independent endpoint. Thus at most one path component now has an independent endpoint, and every component has a clique endpoint.

At least t−2|B|≥2|H|+1 of the common-H row ports remain. Insert all |H| vertices as bridges between distinct components, greedily: at least three eligible ports remain before each insertion. Each bridge consumes two ports, and the invariant that at most one independent endpoint exists is preserved. Concatenate the resulting paths through clique edges, using the independent-ended component at one end if present. Lemma 1 reverses closure. This is a polynomial construction using Hall matching.

We also use two elementary pair-family facts. The graph of distinct outside pair types joined when disjoint is connected and nontrivial in each of the applications below, including after removal of at most one pair occurrence in the m=13 cases. Indeed an isolated type forces all pair occurrences to meet its two endpoints; their original degrees sum to at most 12 in these applications, whereas there are at least 14 occurrences (at least 16 after removal at m=13). If disconnected without an isolated type, take disjoint types ab,cd in one component. Every type in another component meets both, hence is a cross pair on {a,b,c,d}. Two disjoint cross pairs from that second component force all types in the first to lie on the same four vertices, and all other components already do. This contradicts support on all six or seven outside columns. Every outside column has a pair occurrence, even after removing one at m=13: its original degree is at least five, with at most two singleton-outside rows for m=12 and at most one for m=13. Thus every pair type has a disjoint neighbor. Equal-size bases of disjoint outside pairs must coincide, since the four outside differences leave at most one base difference. Hence, if all pair bases have the same size, connectivity forces all bases identical, including all copies of a pair type.

Finally, an intersecting family of two-subsets is a star or lies in a triangle, as proved in the [lower-frontier lemma](split-kappa5-lower-frontier-agent34.md). With original maximum outside degree at most six, at most nine pair occurrences can be pairwise intersecting (at degree bound five, at most seven).

## 2. The m=12 cases

First suppose a row is full. If a pair row is full, at least four outside columns it originally missed have degree≥6. The A-row, if nonfull, must still have size six (size seven fills), so it can add a missing outside column and fill. With A and a full pair row, all outside columns have degree≥6 and at least four have degree≥7. Every nonfull pair row has size five or six and contains at least three original base elements; thus it misses one of the four high-degree outside columns. Size five can grow to six, then a size-six row can add a missing outside column of degree≥6 and fill. All pair rows fill, and the at least t+1≥15 full rows fill every remaining nonempty row.

If only nonpair rows are full, A still fills by the same reasoning (a full row other than A originally misses at least five outside columns). Now no pair row can have final size six, since it misses an outside column of degree≥6 and would fill. Thus all pair rows have size five, unchanged from their original size, and their size-three bases coincide by connected disjointness. The three omitted base columns have at most c−t≤3 neighbors, contradicting minimum degree five. So a full pair row exists, and the preceding paragraph applies.

It remains to consider saturated closure with no full row. Then all rows have size≤6; the A-row stays A, so all outside degrees are≤5 (otherwise it could add and fill). Thus every outside degree remains exactly five and no outside edge was added. The only possible row counts are
```
(c,t,v,z) = (16,15,0,1), (17,15,0,2), (17,14,2,1).
```
Every pair row retains its outside pair, has final size five or six, and any added base element was added to a size-five row at column degree≥7. Put H={base columns of final degree≥7}. Every pair row contains H by saturation, so these changes consist exactly of making H common to all pair rows. Their pairwise symmetric differences cannot increase: all coordinates in H now agree and all other coordinates are unchanged. In particular for disjoint outside pairs their final base symmetric difference is at most one.

If |H|≤1, the t pair rows have at most t+5·5=t+25 base incidences (each non-H column degree≤6 and one incidence is in A), but they need at least 3t, impossible for t≥14. If |H|≥3, Lemma 2 proves traceability. Thus assume |H|=2.

The four residual base columns have degree five or six. Pair rows have either one extra base column beyond H (color that occurrence by this extra) or two extras (leave it uncolored). Write T for the number of two-extra occurrences and h for the number of residual degree-six columns. If T=0, equal-size bases on the connected disjointness graph coincide; the omitted base columns cannot get degree five from at most three nonpair rows. Hence T>0. Every degree-six residual column must belong to every size-six row by saturation, so h≤2. The number of residual-base incidences in pair rows is t+T and is at most 16+h (subtract the A-incidence in each column). Every color class has size≤4: a degree-five column has at most four pair occurrences, and a degree-six column at most five, of which all T≥1 are uncolored. Distinct colors must meet in their outside pairs since their base difference is two.

If t=15, T≤3, all outside degrees are five from pair rows, and at least twelve occurrences are colored. This contradicts the six-vertex 5-regular cross-intersection lemma of the [lower-frontier proof](split-kappa5-lower-frontier-agent34.md).

If t=14, there are exactly two singleton-outside rows besides A. Let a_y∈{0,1,2} count their final incidences to residual column y, and a=Σa_y. Exact incidence gives T=2+h−a≤4. At least ten pair occurrences are colored, so not all colored edges meet (the degree-five star/triangle bound is seven). Since distinct colors meet, some color x has two disjoint outside edges on four vertices. There is at least one other color since each has at most four occurrences. Every other colored edge lies on those four vertices; write U for the remaining two. No color-x edge can lie entirely inside U, as it would be disjoint from another color. The two selected color-x edges contribute zero U-incidences. The required ten original U-incidences therefore satisfy
```
10 ≤ (S_x−2)+2T+2 = S_x+2T,
```
where S_x≤4 is the number of color-x occurrences and the final two accounts for singleton-outside rows. Hence T≥3.

* T=3 forces S_x=4, h≥1 and a=h−1≤1, with equality in the incidence bound. All three two-extra rows have their outside pair entirely in U. For any residual y≠x occurring as a color, disjointness from these U-pairs forces y into every two-extra row (a one-extra base must be contained in the two-extra base). If y does not occur as a color, its pair incidence count is d_y−1−a_y≥5−1−1=3=T, so again it belongs to all three two-extra rows. Thus each such row has all three residual y≠x as extras, impossible.
* T=4 forces h=2 and a=0, with all two-extra rows having exactly the same two residual degree-six columns as extras. Each degree-six color occurs 5−4=1 time, and each other color occurs four times. The chosen disjoint color x must be one of the two degree-five colors; call the other y. No two-extra edge can lie wholly in U, since it would be disjoint from color y but its base excludes y. Thus each two-extra row contributes at most one U-incidence. The bound improves to 10≤S_x−2+T+2≤8, impossible.

This excludes H=2, finishing m=12.

## 3. The m=13 case: three full rows suffice, and two cannot persist

Here c=19,q=7,t∈{17,18}, v∈{1,0}, z=1. A nonfull row has size≤7. Any two full rows other than A each originally missed at least five outside columns, and therefore at least three outside columns have gained two incidences and have degree≥7. The A-row has original size six, so if nonfull it contains at most one outside element and misses at least two of these columns; closure forces it to fill. Thus if there are at least three full rows, A is full (or already was) along with two other full rows. With these three, all outside columns have degree≥6, at least five have degree≥7, and at least three have degree≥8 (the common missed columns of the two non-A original rows). A nonfull pair row has original base size≥3. At sizes five, six and seven it contains at most two, three and four outside columns respectively, so it misses a column of degree at least eight, seven or six respectively. Each missing edge is addable; saturation therefore forces every pair row full, and then every row full.

If exactly two rows were full, A must be one of them by the preceding argument. All outside columns have degree≥6, and at least five have degree≥7. A nonfull pair row of size six or seven could add a missing outside edge, so all nonfull pair rows have size five and hence unchanged original size-three bases. At least t−1≥16 pair occurrences remain, with connected disjointness graph as proved in Section 1. All their bases coincide. The omitted three base columns have at most c−(t−1)≤3 other row neighbors, impossible. Therefore closure is full whenever it has at least two full rows.

## 4. The m=13 case: at most one full row

We establish that every nonfull pair row retains its original outside pair.

* With no full row, before the first outside addition its column has original degree at most six. A row of size≤6 cannot add it, while a size-seven row would grow to eight and fill, contradiction.
* With exactly one full row other than A, at least five outside columns missed by that original row have degree≥6. If A grows to size seven it contains just one outside column, misses some degree-six column, and fills. Thus A remains of size six, and all outside degrees are≤6 by saturation. No nonfull pair row could add an outside edge: before an addition a row of size≤6 cannot meet threshold thirteen, and a size-seven row would fill.
* With A as the only full row, every outside degree is≥6. Any nonfull pair row or singleton-outside row of size seven retains at least two original base elements, misses an outside column and would fill. Hence all non-A rows have final size≤6. Before the first outside addition to any such row, outside degree is≤7 (original degree≤6 plus at most the A-incidence); an addition would have to be made at row size≤5 since it remains nonfull of final size≤6, which cannot reach thirteen.

Let t' be the number of nonfull pair rows; t'≥t−1≥16. They have final base size three, four or five and unchanged outside pair. Put H={base columns of final degree≥8}. Every pair row contains H by saturation (even a size-five row reaches threshold with such a column). If |H|≤1, the t' nonfull pair rows have at most t'+5·6=t'+30 base incidences, since each non-H base degree≤7 and one incidence is in A; this contradicts the minimum 3t' for t'≥16. If |H|≥3, all t≥17 pair rows, including a full pair row if present, contain H, so Lemma 2 finishes. Assume |H|=2.

Each of the four residual base columns has final degree five, six or seven. A nonfull pair row has one, two or three extras beyond H. Let n_2,n_3 count rows with two and three extras, n=n_2+n_3, and color one-extra rows by their unique extra. Distinct colors have intersecting original outside pairs: such a row has final size five, hence is unchanged from its original size-five row, and its base H plus one extra differs by two from a different color. We will have at least twelve colored rows, each color at most six, so some color x contains two disjoint edges on four outside vertices (pairwise intersecting would allow at most nine occurrences, by Section 1). There is another color, all of whose edges, and those of every other color, lie on those four vertices. Write U for the remaining three outside vertices. No color-x edge has both endpoints in U; the two selected disjoint edges give zero U-incidences. Thus the at least fifteen original U-incidences must be supplied by at most S_x−2 from remaining color-x edges, at most 2n from the uncolored nonfull pair rows, plus at most two from an excluded full original pair row and at most v≤1 from a singleton-outside row.

**One full row other than A.** The nonfull pair incidences of each residual base column number at most five (degree≤7 minus its incidences in A and the distinct full row). Consequently t'+n_2+2n_3≤20, so n≤4, and there are at least t'−n≥12 colored rows, each color at most five. The argument above gives
```
15 ≤ S_x−2+2n+2+v ≤ 3+8+2+1=14,
```
contradiction. The possible overcount of the full row when it is a singleton only weakens the bound.

**No full row, or only A full.** Now t'=t. Let h,l count residual columns of final degree seven and six, and let a be their total incidence count to the possible singleton-outside row. Exact incidence over the four residual columns gives
```
t+n_2+2n_3 = 16+2h+l−a.
```
If n>0, every degree-seven column belongs to every multi-extra row (size≥6), so h≤3. For h=3, each multi-extra row has three extras, hence 2n≤16+6+1−t≤6. For h≤2, n≤16+2h+l−t≤22−t, since h+l≤4. This yields n≤5 at t=17 and n≤4 at t=18, also true if n=0. Thus at least twelve rows are colored, with S_x≤6. The outside-incidence argument now reads
```
15 ≤ S_x−2+2n+v.
```
At t=18,v=0 the right side is at most twelve, impossible. At t=17,v=1 the right side is at most fifteen, so equality requires S_x=6 and n=5. The bound n≤22−t=5 must be tight: h=2,l=2,a=0,n_3=0, and all five multi-extra rows contain exactly the two degree-seven columns as extras. Neither such column can have color count six (at most 6−5=1), and a degree-six column has color count at most five after subtracting A. This contradicts S_x=6.

All cases with |H|=2 are impossible. The common-base construction or full closure therefore handles every m=13 core.

## 5. Conclusion and scope

The proof of Sections 2–4 exhausts the three remaining equivalent cores, not merely a fixed total-order sample. Together with the lower-frontier theorem and maximum-deficiency recovery it proves the full connectivity-five split case at arbitrary order, analytically. The reusable addition is the common-base port construction with up to three arbitrary residual columns; the high-degree closure plus cross-intersection inequalities enforce it in the hard odd-connectivity cores. No count increment for the original unrestricted WOWII 199 problem, and no claim of external priority. Independent nonauthor review should reconstruct the kernel and closure hypotheses, the exact row-count cases, and the port construction.
