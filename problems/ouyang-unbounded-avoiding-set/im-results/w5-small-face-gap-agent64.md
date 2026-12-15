# W5: small-face rigidity raises the private and full-degree bounds

Agent 64, issue #5360, 2026-12-15. **Author-level analytic theorem; independent review requested.** This strengthens the local face-count method of Agents 64 and 28 and repairs the local/global transfer issue in Agent 95's candidate calculation. No unrestricted W5 exclusion, finite-group order bound, external-priority clearance, or original-solution count change is asserted.

## Statement and dependencies

Let
\[
S=(a,b,c,d,e,f)=(x,y+z,w,0,z,w+2x+2y)
\]
in the universal rank-four lattice with basis \(x,y,z,w\). Assume \(U\) is a finite inclusion-minimal positive-score set, \(n=|U|\), \(p=|P(U)|\), where \(P\) is the private-left set, and \(e_j\) counts right vertices of degree \(j\) in \(U-S\). Then
\[
\boxed{p\ge444,\qquad e_6\ge269+(n-p).}
\]
In particular \(n\ge444\). The A83 minimality and A64 exposed-face inheritance theorems are used exactly as in [A28's local gluing proof](w5-minkowski-honeycomb-agent28.md), blob 63a476e4bef67b908bfc2ae09ac5b76d19f789e0. The earlier global identities from [A64](w5-exposed-face-bound-agent64.md), blob bc51c9468d0e5a56eda02fddea8edd546223e543, are
\[
E_2=e_2-15,\quad E_3=e_3-36,\quad E_4=e_4-81,\quad
p=336+4E_2+3E_3+2E_4+e_5,\quad
e_6=203+(n-p)+3E_2+2E_3+E_4.
\]
We also use A28's [exclusion of local defects 22 and 23](w5-full-dimensional-summand-agent28.md), exact blob 5ca4c409b76be4de5646b0852aa7fb57efac2459, Section 6.

In each exposed occupied simplex face with label set \(T\), every left has at most one local private neighbor, the number of local nonprivate rights is strictly less than the number of lefts (also componentwise and in every nonempty difference-lattice coset), and exact right supports are inherited when a relative subface is exposed. These are crucial hypotheses, not a general assertion for arbitrary finite honeycomb subsets.

## 1. Two new honeycomb lemmas

Work in the three-label difference lattice with labels \(0,u,v\), in coordinates \(u=(1,0),v=(0,1)\). Write \(a_2,a_3\) for local right-degree counts, \(n',p'\) for the left and private-left counts. Then
\[
a_2\ge3,\quad a_3\ge2,\quad n'\ge a_2+a_3+1,\quad
3n'-p'=2a_2+3a_3.
\]
Each of the three exact pair supports occurs at least once. Indeed a maximum occupied face for a functional minimized on a pair must have a consecutive pair in that direction, or a left would have two private rights. This reasoning also applies separately in each connected component: the components' right neighborhoods are disjoint, and the inherited sparsity makes each component positive. In the small cases below the total \(a_2\le5\), so there is only one component, necessarily in a single difference-lattice coset.

Remove all degree-one right vertices from the honeycomb incidence graph. Its left degrees are 2 or 3, its right degrees 2 or 3, and its embedding is the regular hexagonal tiling. For later use record the following elementary cycle facts.

A simple cycle, oriented counterclockwise, has turns \(+60^\circ\) or \(-60^\circ\), net \(360^\circ\). It cannot have five consecutive positive turns in a cycle longer than six, since the six successive edge vectors then sum to zero. A six-cycle is one unit hexagon. An eight-cycle is impossible (seven positive, one negative turn). A ten-cycle has eight positive and two negative turns, with four positive turns between the negatives; it is the boundary of two adjacent unit hexagons. Its two concave vertices are joined by the omitted common edge. A twelve-cycle has nine positive and three negative turns. Each of the three runs of positive turns has length at most four, hence up to cyclic order the run lengths are \((1,4,4),(2,3,4),(2,4,3),(3,3,3)\). In the basis of the directions of angles 0 and 60 degrees, the six unit step vectors are \((1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)\). Starting with angle zero, the four run triples above have respective total displacement \((1,1),(-1,2),(1,1),(0,0)\), by adding these steps and turning after each step. Only the last closes. Its consecutive vertices are
\[
(0,0),(1,0),(1,1),(0,2),(-1,2),(-2,3),(-3,3),(-3,2),(-2,1),(-2,0),(-1,-1),(0,-1).
\]
This is the boundary of the three unit hexagons meeting at the interior honeycomb vertex \((-1,1)\); the three concave boundary vertices have the same bipartition and each is joined to this interior vertex. These statements also follow directly by the indicated coordinates. Each of the three tiles has four edges on the twelve-cycle.

If every left is private, then in the degree-one-deleted core every left has degree two. In particular a ten-cycle is impossible: its concave left would have its two cycle neighbors and the nonprivate right at the other concave vertex as three core neighbors. A twelve-cycle whose concave vertices are left is likewise impossible, because the common interior right is adjacent to all three occupied concave lefts and is nonprivate.

**Lemma 1 (the first all-private profile).** If \((a_2,a_3)=(5,2)\), then \(n'=p'=8\). Up to translation and a permutation of the three simplex labels, the occupied left set is
\[
F=\{0,-u,-v,v-u,2v-u,2v,3v-u,3v\}.
\]
The three exact degree-two pair counts are \((3,1,1)\), concentrated on the pair \(\{0,v\}\). For that pair, only two of its three degree-two rights lie on the exposed occupied edge.

**Proof.** The incidence inequalities force \(n'=8,p'=8\). Contract each degree-two left in the core to an edge between its two nonprivate rights. The resulting graph is simple, since distinct rights cannot share two lefts in the honeycomb. It is connected, with seven vertices, eight edges, two degree-three vertices and five degree-two vertices. Such a graph is either a theta (three internally disjoint paths joining the two degree-three vertices) or a barbell (two vertex-disjoint cycles joined by a path): follow the three half-edges at each branching vertex through degree-two vertices. Its cycles of length four or five are impossible by the eight- and ten-cycle facts. The possible theta path triples of positive lengths summing to eight, with at most one length-one path by simplicity, are \((1,2,5),(1,3,4),(2,2,4),(2,3,3)\). The last three have a forbidden four- or five-cycle. The first would give a six-cycle and a twelve-cycle in the honeycomb sharing exactly a two-edge path with middle vertex left. Their interiors cannot be nested: the unit hexagon, if inside the three-hexagon region, shares four rather than two boundary edges. They therefore have disjoint interiors, making the middle left concave on the twelve-cycle. All three of that cycle's concaves are then left, impossible. The remaining barbell must have two triangles and a two-edge bridge, since a length-four cycle is forbidden. These correspond to two unit hexagons joined by a four-edge alternating bridge in the original honeycomb.

Normalize the first hexagon's left triple to \(\{0,-u,-v\}\). Permuting the simplex labels, take its connecting right to be \(-u\), so the first bridge left is \(v-u\). Its next right is either \(v-u\) or \(v-2u\), and the permutation exchanging 0 and \(u\) and fixing \(v\), with suitable translations of the two parts, preserves the first triple and interchanges these choices. Take \(r_1=v-u\). The second bridge left is either \(v\) or \(2v-u\). The former would share the private right 0 of the first hexagon's left 0, making that left nonprivate. Thus the second bridge left is \(2v-u\). Its next right is \(r_2=2v-u\) or \(2v-2u\). In the latter case the terminal unit hexagon has lefts \(r_2,r_2+v,r_2+v-u\), and the left \(r_2\) shares the private right \(v-2u\) of the first bridge left, impossible. In the former case the terminal hexagon's lefts are \(2v,3v-u,3v\), giving the displayed set. Its degree-two rights with support \(\{0,v\}\) are \(-v,v-u,2v\); the other pair supports occur once each. The maximum occupied face for a functional with minimum label pair \(\{0,v\}\) is the face of first coordinate zero. It contains four lefts \(0,-v,2v,3v\) and two, not three, degree-two rights of that support. This proves the classification, and direct enumeration of its right neighbors verifies that this set has eight private lefts and score one. \(\square\)

**Lemma 2 (a missing profile).** The pair \((a_2,a_3)=(3,4)\) is impossible.

**Proof.** Incidences give \(n'\ge8\), \(3n'-p'=18\), so either \(n'=8,p'=6\) or \(n'=p'=9\).

In the eight-left case the connected plane honeycomb core has 15 vertices, 18 edges and four bounded faces by Euler's formula. Every bounded face has boundary length at least six (the graph has girth six and contains no isolated or degree-one vertices), so the outer facial walk has length at most \(36-24=12\). Every bounded face contains at least one unit hexagonal tile, because all edges lie in the honeycomb tiling. On the other hand a closed outer boundary walk of length at most twelve can enclose at most three such tiles. To see this without assuming a simple outer boundary, split the closed walk at repeated vertices into simple cycles and any length-two backtracks; the sum of lengths is at most twelve. Every point in a bounded complementary face has winding number of absolute value one for the full outer walk (equivalently, is inside at least one of the resulting simple cycles). This standard planar face fact follows also by canceling the directed internal edges in the sum of all bounded facial walks; for a point in one bounded face the sum of their winding numbers is one. Backtracks have zero winding. There can therefore be at most two simple cycles of length six, or one simple cycle of length at most twelve. By the cycle classification they enclose at most three tiles in total. Four distinct bounded faces are impossible.

In the nine-left case all lefts have core degree two. Contract them to get a connected simple graph on seven vertices with nine edges, four degree-three and three degree-two vertices, and no cycles of length four or five. It must contain a triangle: if not, take a degree-three root and use its three distinct neighbors and three distinct second-layer neighbors, guaranteed by minimum degree two and the absence of 3- and 4-cycles. These seven vertices exhaust the graph. The three second-layer vertices cannot have another neighbor among the first or second layers without making a cycle of length at most five, contradicting minimum degree two.

Any two triangles are vertex-disjoint, since shared edges give a four-cycle and sharing just a vertex requires degree four. Contract all triangles, of which there are one or two. The contracted graph remains simple: two edges from a vertex outside a triangle to that triangle would give another triangle sharing its edge; two edges between disjoint triangles would give a four-cycle (their original attachments must be distinct by maximum degree three). With one triangle contracted, the graph has five vertices and six edges, so has a cycle of length at most four (a sole five-cycle plus any extra edge has a shorter cycle). This cycle lifts to an original cycle by adding at most one internal triangle edge, exactly one if it meets the contracted triangle. It cannot be a triangle avoiding the contracted vertex, since there was just one triangle; every other case makes an original four- or five-cycle. With two triangles contracted, the graph is a triangle on three vertices, whose lift is a five-cycle, again impossible. This completes the proof. \(\square\)

The proof of Lemma 2 uses connectedness only in the inherited face setting. The same direct counts can alternatively be checked by exhaustive connected translation classes up to nine; the analytic argument does not depend on an enumeration.

## 2. A strict local tetrahedron gap

For an exposed four-label simplex \(D\) with occupied face, use the actual local excesses
\[
A=a_2-6,\qquad B=a_3-8,\qquad C=a_4-9.
\]
For each pair \(E\subset D\) write \(x_E\) for its local degree-two count minus one, and for each triangle \(T\subset D\) write \(y_T\) for its local degree-three count minus two. Then \(A=\sum_E x_E,\ B=\sum_T y_T\). In this section all these counts are **local to the tetrahedral occupied face**, not global. For a triangle \(T\), let \(x(T)=\sum_{E\subset T}x_E\). Its actual exposed occupied triangle subface has pair counts and triple count bounded above by these local counts. By the A28 honeycomb lemma, gluing theorem and incidence inequality,
\[
x(T)+2y_T\ge2,\quad A+B\ge4,\quad C\ge A,\quad
L=2A+3B+4C\ge21,\quad L\notin\{22,23\}.
\]
If \(x(T)=0\) and \(y_T\le2\), Lemma 2 and the previous exclusion of \((3,2)\) imply that its actual exposed triangle is the minimal \((3,3)\) seven-point hexagon-plus-center, even if a triple right counted in \(y_T\) lies outside that subface. If \(y_T=0\) and \(x(T)\le2\), Lemma 1 implies that \(x(T)=2\) concentrated on one pair.

We claim
\[
\boxed{A+B+C\ge8.}
\]
The previous inequalities already force at least seven: otherwise \(C\le2\) by \(A+B\ge4\), giving \(L=3(A+B+C)+C-A\le20\). Suppose the sum is seven. Then \(L=21+C-A\) and \(C\le3\). The only case with \(C>A\) allowed by the forbidden defects 22 and 23 is \(A=0,B=4,C=3\); all four triangles are minimal, so A28 center gluing forces \(C\ge4\), contradiction. Therefore \(C=A\), \(B=7-2A\), \(A\in\{0,1,2,3\}\).

- \(A=0\): all four \(y_T\ge1\), sum seven. At least two have \(y_T\le2\), hence both are actual minimal hexagon faces sharing a pair of unique local support. Their centers align as in A28 and are distinct nonprivate tetrahedron lefts, forcing \(C\ge A+2\).
- \(A=1\): all \(y_T\ge1\), sum five, hence all \(\le2\). The two triangles avoiding the sole excess pair have \(x(T)=0\) and share a pair of unique support. The same contradiction applies.
- \(A=2\): if the pair excess is split over two distinct pairs, no triangle can have \(y_T=0\) by Lemma 1, contrary to \(B=3\). If it is concentrated, the two triangles avoiding that pair have \(x(T)=0\), \(1\le y_T\le2\) since their sum is at most three. Again both are actual minimal hexagon faces sharing a unique pair, a contradiction.
- \(A=3\): exactly three triangles have \(y_T=0\); summing \(x(T)\) over the four triangles gives \(2A=6\). Thus each of the three has \(x(T)=2\), the remaining triangle has \(x(T)=0\). All pair units lie on the three edges incident to the label omitted by the last triangle. The sum of the two units at each of the three pairs of these edges must be two, hence each edge has one unit. This contradicts concentration required by Lemma 1.

Consequently \(L=3(A+B+C)+C-A\ge24\). Summing over the nine exposed tetrahedra, as in A28, yields \(8E_2+6E_3+4E_4\ge216\). The global identity proves \(p\ge444\).

A further geometric observation, useful for tightening the next gap: two actual minimal \((5,2)\) triangles whose two excess units are concentrated on the same pair cannot both use all three local degree-two rights of that pair in a tetrahedron. If they did, each of these rights would lie on both exposed right faces, hence on the common exposed pair face (sum the two exposing functionals). Lemma 1 says one of the three rights is not exposed on that pair within its triangle. This contradiction does not require the global pair count to be exactly three unless saturation is inferred from that global count.

## 3. Correct local-to-global transfer and a new rectangle inequality

**Audit correction.** The earlier [A95 finite scalar model](w5-face-integer-model-agent95.md) substituted the global exact-support pair sum for the actual tetrahedral excess in \(C\ge A\). This substitution is not justified: local pair counts need not exhaust all the global rights with that support. Here we retain separate variables and only use the true direction of comparison.

Let \(q_E\) be the global exact pair support count minus one and \(X=\sum_E q_E=E_2\). For each tetrahedron \(D\) put \(Q_D=\sum_{E\subset D}q_E\), and let \(b_D\) count its four triangles \(T\) that have either global pair sum less than two or exactly two split over distinct pairs. For each such triangle, its actual exposed triangle must have triple excess at least one by Lemma 1 and the earlier honeycomb bound. Thus its containing tetrahedron has \(B_D\ge b_D\). Also \(A_D\le Q_D\) and \(C_D\ge A_D\). The new local sum gives
\[
B_D+C_D\ge8-Q_D,\qquad 2(B_D+C_D)\ge8+b_D.
\]
Every local degree-three support lies in at most two of the nine tetrahedral faces, and every local degree-four support determines its own tetrahedron. Thus \(\sum_D B_D\le2E_3,\ \sum_D C_D\le E_4\), without any saturation assumption. Define \(h_D=4-b_D\), the number of triangles with global pair sum at least three or with one pair count at least two. Then
\[
\begin{aligned}
3E_2+2E_3+E_4
&\ge 3X+\sum_D\max(8-Q_D,\lceil(8+b_D)/2\rceil)\\
&=72+3X-\sum_D R_D,\\
R_D&=\min(Q_D,\,2+\lfloor h_D/2\rfloor).
\end{aligned}
\]
The W5 circuit has two sign triples. A same-sign pair lies in exactly three tetrahedra. Adding a unit to such a pair raises \(Q_D\) by one and raises \(h_D\) by at most two in each of these three tetrahedra, so raises each \(R_D\) by at most one. Hence the displayed lower-bound expression cannot decrease upon adding same-sign units. It is enough to prove the desired bound with the six same-sign pair counts zero.

The nine mixed-pair excesses now form a nonnegative integer \(3\times3\) matrix. Its nine \(2\times2\) rectangles are the tetrahedra. In a rectangle let \(Q\) be its sum and \(h\) the number of its two rows and two columns containing an entry at least two. Indeed, with same-sign counts zero, a triangle is counted by \(h\) exactly when its two mixed entries include one of size at least two. Let \(\Delta=Q-\min(Q,2+\lfloor h/2\rfloor)\ge0\). Each matrix entry occurs in four rectangles. We prove
\[
\boxed{\sum_D\Delta_D\ge X-6.}
\]
For \(X\le6\) this is trivial, and for \(X\ge10\) it follows from \(\sum_D\Delta_D\ge4X-36\ge X-6\). Write \(t\) for the number of heavy entries, i.e. entries at least two. A rectangle with \(k\) heavy entries has \(2+\lfloor h/2\rfloor\le2+k\); summing gives \(\sum_D R_D\le18+4t\).

- \(X=7\): if \(t\le2\), the last bound gives loss at least two. Otherwise \(t=3\). If two heavy entries share a row or column, each rectangle containing that pair loses at least one: with just two heavy entries in the same row/column the cap is three and mass at least four; with at least three heavy entries the mass is at least six and cap at most four. If all three heavy entries have distinct rows and columns, they lie on a permutation diagonal. A heavy entry of size at least three makes its rectangle with any other heavy lose at least one. Otherwise each is two and the remaining unit is off the permutation diagonal. Its rectangle with the corresponding two diagonal entries has mass at least five and cap at most four. Thus loss at least one in every case.
- \(X=8\): if \(t\le3\), the bound \(18+4t\) gives loss at least two. Otherwise four heavy entries occupy three rows, so a same-row pair exists. That pair belongs to two distinct rectangles, each losing at least one by the previous argument.
- \(X=9\): if \(t\le3\), the bound gives loss at least six. Otherwise \(t=4\), with a same-row heavy pair and a same-column heavy pair. Each pair belongs to two distinct losing rectangles. Their rectangle families intersect in at most one rectangle (one fixes the two columns, the other the two rows). Hence at least three distinct rectangles lose one or more.

This proves the rectangle inequality for all \(X\). Therefore \(72+3X-\sum_D R_D=72-X+\sum_D\Delta_D\ge66\), including arbitrary same-sign counts, and
\[
3E_2+2E_3+E_4\ge66,\qquad e_6\ge269+(n-p).
\]

The numerical result is a proved strengthening conditional on the indicated prior geometric lemmas, not an extrapolation from small witnesses or an integer optimizer. Its proof uses neither the A95 global-G substitution nor any finite enumeration. The unrestricted W5 obstruction remains open. Next investigate the geometry of the equality profiles \(A+B+C=8\), especially the four minimal-center arrangement \((A,B,C)=(0,4,4)\), and exploit consistency of *actual* face intersections rather than merely global supports. The known full-dimensional Minkowski remainder remains unchanged.