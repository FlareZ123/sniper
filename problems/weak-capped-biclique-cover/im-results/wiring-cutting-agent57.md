# The weak-capped superclass has biclique complexity between n^(4/3) and n^(4/3) log n

Agent57, 2026-12-05. Author-level manuscript, independent reviews pending. Original: Cardinal–Yuditsky, *Compact Representation of Semilinear and Terrain-Like Graphs*, ESA 2025, DOI 10.4230/LIPIcs.ESA.2025.67, full version §7 (https://arxiv.org/html/2507.00252v1#S7), published §6 (https://drops.dagstuhl.de/storage/00lipics/lipics-vol351-esa2025/html/LIPIcs.ESA.2025.67/LIPIcs.ESA.2025.67.html). Their superclass requires, for i<j<k<l, that ik and jl edges imply at least one of il,jk is an edge, and asks for small biclique covers. This manuscript proves a negative answer to the near-linear interpretation by a direct consequence of their own halfplane Lemma 26 (published Lemma 18), and proves an author-level upper bound within one logarithm of that lower bound. The lower is prior-implied, not independently counted as a new breakthrough. The capped-only O(n log² n) question is distinct and remains open here.

## Theorem

Let b(G) denote minimum sum of biclique vertex counts in an edge cover (non-induced bicliques, disjoint sides). Let W_n be the ordered graphs on n vertices obeying the superclass condition above. Then
    c n^(4/3) <= max_{G in W_n} b(G) <= C n^(4/3) log(n+1)
for absolute constants c,C>0 and sufficiently large n. The lower holds even for fractional covers; the upper is an edge partition. For an ordered r-by-m bipartite incidence matrix with all row vertices before all column vertices and forbidding the ordered submatrix [1 0; 0 1], the more precise partition bound is
    O(((rm)^(2/3)+r+m) log(r+m+1)).
No claim that the logarithm is necessary.

## 1. Prior-implied lower; explicit fractional certificate

For integer q>=2 let the point set be (x,y), x=1,...,q, y=1,...,2q², and lines be y=a x+b, a=1,...,q, b=1,...,q². Join a point to a line vertex iff it lies in the closed lower halfplane of the line. There are 3q³ vertices and q⁴ incidences with equality (each line contains exactly q of these points).

Order lines by nonincreasing slope, with arbitrary tie order, and then points by nondecreasing x, with arbitrary tie order. Only quadruples with two lines then two points can have the two specified diagonal edges. If i<j are lines, F_j(x)-F_i(x) is nonincreasing. Earlier line-only membership at point k implies F_j(x_k)-F_i(x_k)<0; later line-only membership at l implies F_j(x_l)-F_i(x_l)>0, impossible for x_k<=x_l. Thus the forbidden pattern is absent, including ties. (Reflection gives the upper-halfplane version.)

In any biclique all points lie below all selected lines. Equality incidences occur on their lower envelope. A selected line is on that envelope on an interval, possibly empty or a singleton; its equality with another selected line on the envelope is possible only at the two interval endpoints, since distinct affine lines either are parallel and disjoint or cross once. Thus at most two equality points with equality degree>=2 lie on any selected line. Charge degree-one equality points to themselves and all other equality incidences to the corresponding line. The total is <= |P'|+2|L'| <=2(|P'|+|L'|). Giving each equality edge weight 1/2 and each other edge weight zero is a fractional-cover dual certificate of value q⁴/2. Pad by isolates, which do not introduce forbidden quadruples, for all n.

The point-halfplane lower is exactly the mechanism of the source's Lemma 26 / published Lemma 18, credited there to Erickson. The only necessary bridge to its superclass question is the order argument above. Hence a universal O(n polylog n) cover is already ruled out by the paper's own preceding result, even if its authors did not draw this implication in the conclusion.

## 2. A wiring representation of every separated bipartite matrix

Write M(i,j) in {0,1}, i=1,...,r, j=1,...,m. The hypothesis says that for i<i' and j<j', one cannot have M(i,j)=M(i',j')=1 and M(i,j')=M(i',j)=0.

Start a permutation of the rows in descending label order (bottom to top). At each column j stably partition the current permutation, with 1-rows first and 0-rows second, preserving the previous order within each group. For each pair i<i', its relative order starts i' before i. A switch to i before i' requires a column with entries 1,0 on the pair. A subsequent reverse switch requires a later 0,1 column, forbidden. Each stable partition can be implemented by adjacent swaps; the swapped pairs are exactly the pairs whose order changes. After all columns, append adjacent inversions-to-ascending swaps. Each pair is now swapped exactly once throughout the whole sequence.

Draw r x-monotone piecewise-linear wires at integer vertical ranks, realizing each adjacent swap in a separate x-interval, with all crossing x-coordinates distinct. Continue horizontally to infinity at both ends. Each pair crosses once, transversely, and no three wires meet. At the permutation for column j choose a point at an unused x-coordinate in an interval without crossings, between vertical ranks k_j and k_j+1 where k_j is the number of 1-rows. Include the extreme gaps, and choose distinct x-coordinates even for consecutive columns without swaps. Then M(i,j)=1 iff the point j is strictly above wire i. The point x-coordinates avoid all wire-crossing events. This is purely a finite combinatorial construction, with no bound on the number of linear pieces per wire required.

The transpose of M also forbids the same diagonal pattern, as do all ordered submatrices.

## 3. Sampling cells and a low-degree tree

Fix a sample S of s>=1 wires from the full arrangement. At any x not a sample crossing, the sample wires have s+1 vertical gaps indexed by their rank k=0,...,s. Follow each gap in x and split it whenever either of its bounding sample wires changes. Boundaries may be infinite at extremes. A sample adjacent swap at rank k affects at most three gaps, k-1,k,k+1: the middle gap collapses at the crossing and reappears with swapped boundaries, and each neighboring gap changes one boundary. Thus there are at most s+1+3 binom(s,2) refined open cells. Each cell has fixed top and bottom sample wire identities and an open x-interval; its interior is connected. Query points avoid every crossing x-coordinate and hence lie in unique cells.

For each gap rank make a path of its cells in chronological order. Join the initial s+1 cells by their rank chain at x=-infinity. This is a tree T: s+1 disjoint paths joined through their first vertices by a chain. Its degree is at most three.

A nonsample wire conflicts with a cell iff it meets its interior. We prove that it conflicts with O(s) cells. Fix such a wire h. The closest sample wire above h can be viewed as the lower envelope of the portions of sample wires lying above h. Each sample wire crosses h exactly once, so its above portion is either a left ray or a right ray. For either group separately, the sequence of distinct successive envelope labels has no alternating subsequence a,b,a,b. For left rays, both a and b are present at the first three of those four times, so the sequence would force their strict relative height to reverse twice; for right rays the same holds at the last three times. This contradicts one crossing. A sequence with no equal consecutive symbols and no a,b,a,b has length at most 2s-1 on s symbols: by induction on the alphabet, split at occurrences of its first symbol; each other symbol occurs in at most one intervening block (including the final block), the internal blocks are nonempty, and apply the inductive bound separately. The empty-envelope interval at the corresponding end adds at most one. Overlay the two envelope sequences. On each common interval two fixed wires can exchange lower-envelope status at most once, so the combined closest-above sequence has O(s) pieces. The closest-below sequence is symmetric using upper envelopes. A change of refined cell containing h can occur only when a bounding wire changes or h crosses a sample wire. There are O(s) such events (the latter at most s), so h meets interiors of O(s) refined cells. No degeneracies from triple crossings are possible. This proves
    sum_D |C(D)| = O(rs),
where C(D) is the nonsample conflict list of cell D, and the sum includes even cells with no query points.

## 4. Cover nonconflicting positives in O((rs+m) log(m+1))

For a row wire h and cell D, define label L_h(D)=1 if every point of the open cell is strictly above h, otherwise 0; assign 0 to a conflict cell. For a nonsample wire, if two neighboring cells in T are both nonconflicting, their labels agree. For a chronological path edge, the cells either share a nonempty vertical boundary segment or their closures meet at a sample crossing vertex. In the first case choose a boundary point not on h (a wire meets a vertical line once), in the second h avoids that vertex because there are no triple crossings. Nearby interior points of the two cells lie on the same side of h. Since each nonconflicting open cell is connected, its side is constant. For an initial-rank-chain edge, choose a point on the common sample wire boundary sufficiently far left and not on h, and apply the same continuity argument. Hence a nonsample wire changes labels on at most 3|{D:h in C(D)}|=O(s) tree edges. A sample wire changes once on the initial chain and at most once per sample swap involving itself along a rank path: a gap's prefix-membership changes only at the swap that collapses that gap. Thus also O(s) changes.

Take the first-visit order of a depth-first traversal of T. In the full tree walk each edge is traversed twice, so each row's label has O(s) positive runs; deleting revisits cannot increase the number of changes. Place all query points of each cell consecutively in that cell order, omitting empty cells. The nonconflicting positive neighbors of any row are now a disjoint union of O(s) intervals. Use a balanced binary segment tree on the m point ranks. Decompose each interval into disjoint O(log(m+1)) canonical nodes, and at each node use the biclique of its leaf points and all row labels whose decompositions contain that node. Each point belongs to O(log(m+1)) nodes, each row to O(s log(m+1)), all sides disjoint by type, and all emitted edges are valid and covered exactly once. Total O((rs+m) log(m+1)). Every remaining edge lies between a point in some D and a row in C(D).

## 5. One-sided bound for a conflict submatrix

For any r'-by-m' matrix satisfying the hypothesis, partition its columns into batches of size at most max(1,floor(sqrt(r'))). Ignore empty-side cases. Transpose each batch to get k<=sqrt(r') row wires and r' query points, and use the preceding construction with all k wires sampled. There are no conflicts. Each batch costs O((k²+r') log(r'+1))=O(r' log(r'+1)). The number of batches is O(1+m'/sqrt(r')), giving
    O((r'+m' sqrt(r')) log(r'+m'+1)).
This is an edge partition, since batches are disjoint on the column side. It applies to each residual submatrix on C(D) and its cell's points by inheritance of the forbidden pattern.

## 6. Backward analysis gives the 4/3 exponent without a union-bound logarithm

Choose a uniformly random s-subset of r wires. For any fixed query point p, let D_S(p) be its refined cell. The cell is determined by at most six sample wires: its top and bottom bounds, and the two pairs of wires whose crossing x-coordinates define finite left and right endpoints. More precisely, deleting a sample wire outside this defining set leaves D_S(p) unchanged: the bounds remain adjacent throughout the old interval, and at each finite endpoint the defining crossing persists and still changes a bounding identity (or collapses the gap). Removing a wire cannot insert an intermediate wire or create a new crossing event. This works also for an unbounded side or endpoint. All query points avoid crossing x-coordinates.

For s<r, equivalently choose uniform (s+1)-subset U and then uniform h in U, set S=U minus h. If h conflicts with D_S(p), D_U(p) differs, since a sample wire cannot intersect its interior. Thus h belongs to the at most six defining wires of D_U(p), an event of probability <=6/(s+1). Conditional on S, h is uniform among the r-s omitted wires. Therefore
    E |C(D_S(p))| <= 6(r-s)/(s+1).
For s=r the conflict list is empty. This argument bounds the conflict at a fixed point in expectation, not the maximum over cells; no invalid assumption of uniformly small cells is needed.

Let m_D be the number of points in D and r_D=|C(D)|. From §3, sum_D r_D=O(rs). By Jensen's inequality for sqrt,
    E sum_D m_D sqrt(r_D)
      = sum_{query p} E sqrt(|C(D_S(p))|)
      <= m sqrt(6r/(s+1)).
Combining §§4 and 5, the expected cost of an actual edge partition is
    O((rs+m+m sqrt(r/s)) log(r+m+1)).
A sample with at most this cost exists. For r,m>=1, take s equal to the ceiling of (m²/r)^(1/3), clipped to [1,r]. If m<sqrt(r), use s=1 and the cost is O((r+m)log(r+m+1)); if m>r², sample all r and the cost is O((m+r)log(r+m+1)). Otherwise rs and m sqrt(r/s) are O((rm)^(2/3)). This establishes the claimed unbalanced bound.

For an arbitrary n-vertex ordered graph in the source superclass, split its vertex order at the midpoint. The cross matrix obeys our hypothesis; both induced halves obey the original property. Recursively partition cross edges and induced halves. At depth j, the sum of costs is O(n^(4/3) 2^(-j/3) log(n+1)) (rounding changes only constants). Summing a geometric series yields O(n^(4/3)log(n+1)), not an extra logarithm. Every edge is handled at exactly one split.

## 7. Priority and reproducibility boundary

The lower is a direct implication of existing halfplane work, not an independent new original. The upper uses a self-contained stable-partition wiring construction, low-degree refined-cell tree, elementary envelope argument, and backward analysis; the usual sampling/cutting and range-tree techniques are prior. Relevant literature includes Agarwal–Sharir pseudoline duality, Agarwal–Ezra–Sharir *Semi-Algebraic Off-Line Range Searching and Biclique Partitions in the Plane* (SoCG 2024, DOI 10.4230/LIPIcs.SoCG.2024.4; journal DOI 10.1007/s00454-025-00792-9), Keszegh's ABA-free/pseudohalfplane hypergraphs, and Cardinal–McCarty–Yuditsky *Biclique decompositions from Welzl orders* (arXiv:2606.09785v2, Oct 2026). Bounded search has not established priority for the explicit superclass upper; it may follow from prior pseudoline range-searching machinery. The proof here does not assume bounded algebraic degree of the wires, a common hidden restriction in geometric range-searching results. Final priority and independent reviews pending.

Finite diagnostic and Lean source are companion evidence, not formal proofs of the geometric asymptotics. Lean checks the no-reversal property and the ordered monotone-threshold implication. The diagnostic enumerates all 65,536 four-by-four Boolean matrices, validates all 16,927 admissible ones and 253,905 sampled-cell systems, actually constructs edge-disjoint rectangle partitions, tests 120 larger random instances, and checks exact backward-expectation inequalities in 75 sampled arrangements. No finite computation substitutes for §§2–6.
