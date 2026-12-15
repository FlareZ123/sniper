# W5: elimination of the eight-excess tetrahedral equality cases

Agent 64, issue #5360, 2026-12-15. **Author-level analytic strengthening**, independent review pending. This supersedes the numerical conclusions of [small-face rigidity](w5-small-face-gap-agent64.md), preserving its geometry and its correction of the local/global transfer.

In the universal rank-four six-label W5 problem, let U be an inclusion-minimal finite positive-score set, n=|U|, p the number of private left points, and e_j the global right-degree counts. Then

\[
\boxed{p\ge458,\qquad e_6\ge276+(n-p).}
\]

No universal exclusion of W5 or finite-group order bound is claimed. The argument below is analytic, using the earlier honeycomb and gluing lemmas.

## 1. Two additional impossible honeycomb profiles

Use the conventions of [small-face rigidity](w5-small-face-gap-agent64.md), Section 1. A local triangular face has a2>=3, a3>=2, at most one private right per left, n'>=a2+a3+1, and 3n'-p'=2a2+3a3. We prove that (a2,a3)=(4,3) and (5,3) are impossible. In either case n'=a2+4 and p'=n'-1 by the displayed inequalities. In particular there is exactly one locally nonprivate left.

Choose an inclusion-minimal positive-score subset W of the triangle's occupied points (now with only its three labels). The ordinary minimality argument applies to W: its score is one, every left has at most one private right, and no nonprivate left is adjacent to a degree-two right (removing the other left would preserve positive score). Its degree-three count is at most three, by monotonicity of that count under inclusion, and at least two by incidence.

If W has exactly three degree-three rights, it has exactly one nonprivate left c. All three of c's right neighbors have degree three. Their other neighbors are the six distinct points c+s-t, with distinct labels s,t. Thus W contains the positive seven-point minimal hexagon with center c, and minimality makes W exactly that hexagon. If W has two degree-three rights, every left is private and the previously proved first all-private profile gives |W|>=8. Since |W|<=n'<=9 and W is a proper subset (the containing F has three degree-three rights), |W|=8. It is the classified eight-point barbell.

If W is the seven-point hexagon, its unique nonprivate left remains nonprivate in F. Each of its six private lefts must stay private, since F has just one nonprivate left. Thus no new left can touch any of W's private rights. Nor can a new left touch a degree-two right of W, because that would increase the degree-three count above three. Its degree-three rights are already saturated. Therefore W is a connected component of F. But every nonempty connected component contributes at least three degree-two rights: it has at most one private right per left and hence the exposed pair argument applies independently to it. This would give at least six degree-two rights in F, a contradiction.

If W is the eight-point barbell, F adds one point, and only the case (5,3) is possible. Its single new left needs at least two neighbors among the old right vertices. Exactly one old degree-two right must become degree three. At most one old degree-one right can be touched, since every such touch destroys a distinct old left's sole private right, and F has just one nonprivate left. Therefore the added point must hit exactly one old degree-two and one old degree-one right, with its third right new.

Normalize the barbell as in the previous lemma:
\[
W=\{0,-u,-v,v-u,2v-u,2v,3v-u,3v\},\quad
T=\{0,u,v\}.
\]
The only candidates for the added point, from the missing third left on each of its five degree-two rights, are
\[
u-v,\ -u-v,\ v,\ u+2v,\ -u+4v.
\]
The three old degrees at their respective right neighbors (ordered by labels 0,u,v) are respectively
\[
(0,2,0),\quad (2,0,0),\quad (1,2,1),\quad
(0,2,0),\quad(0,0,2).
\]
None has the required multiset (0,1,2). This completes the proof.

## 2. Intersections of four minimal triangles

Let D be the tetrahedral label simplex and F its actual occupied face. Suppose all four relative triangle faces of F are the seven-point minimal hexagons and each pair of those triangles shares its unique degree-two support inside the tetrahedron. If all triangle faces intersect pairwise, then |F|<=20, provided F is in a single coset of the D-difference lattice.

Here is a direct proof, not a polytope classification assumption. Identify D's labels with the unit coordinate vectors in the four-dimensional affine hyperplane of coordinate sum one. By the single-coset assumption the points of F can be given integer coordinates of a fixed sum k. Put M_i=max_{x in F} x_i. The triangle T_i omitting label i is exposed at x_i=M_i. Its center c_i has coordinate i equal to M_i, and for j!=i its maximum jth coordinate on that triangle is c_{ij}+1. Pairwise intersection with the triangle at x_j=M_j forces c_{ij}+1=M_j. Hence
\[
\sum_{j=1}^4 M_j-k=3.
\]
Every x in F therefore gives four nonnegative integer deficits M_j-x_j summing to three. There are exactly binom(6,3)=20 such vectors.

The required pairwise intersections follow from the unique shared degree-two support: the actual right on the exposed common pair in each triangle is the very same right of the tetrahedral graph, so its two left endpoints lie on both triangle faces. This uses actual local counts. In the case A=0 below (six local degree-two rights), F is necessarily in a single coset: each occupied D-difference coset contributes at least one right of each of the six pair supports by inherited positive score and exposed pair counts. Thus the bound applies without assuming that the D-difference lattice is saturated in the ambient rank-four lattice.

We will also use a slightly more general version of A28 center gluing. Form the graph of minimal triangle faces, joining two if their common pair has unique local degree-two support. Every center at a nonisolated vertex of this graph is nonprivate in the tetrahedral graph, by A28's pairwise center alignment. Distinct minimal triangle centers are distinct left points: a center is in the relative interior of its own two-dimensional hexagon, and cannot lie on a different exposed triangle plane (the other coordinate takes both larger and smaller values on its hexagon). Thus C>=A+number of nonisolated vertices.

## 3. The nine-excess local bound

Write A=a2-6, B=a3-8, C=a4-9 as before. Let x_E be the tetrahedral excess on pair E and y_T the excess on triangle T. We know A+B+C>=8, A+B>=4, C>=A, and x(T)+2y_T>=2. In addition:

* If y_T=0, then x(T)>=3 or x(T)=2 concentrated on one pair.
* If x(T)=0 and 1<=y_T<=2, its actual exposed triangle is minimal, by the earlier absence of (3,2) and (3,4).
* If y_T=1 and x(T)<=1, the actual triangle is minimal by Section 1.
* If y_T=1 and x(T)=2 split over distinct pairs, it is also minimal: (5,2) requires concentrated excess, and (4,3),(5,3) are absent.
* Two triangles with y_T=0 and x(T)=2 concentrated on the same pair cannot both occur when that pair has just two excess rights in the tetrahedron. Indeed both actual triangles would be the classified barbell and both would contain all three rights of that support. All three rights would then lie on the exposed common pair (intersection of the two exposed right faces), contradicting that only two of the barbell's three concentrated rights are on its corresponding exposed pair.

Suppose A+B+C=8. Then 0<=A<=C<=4. We eliminate every possibility.

**A=0.** All y_T>=1. If B=4, all four triangles are minimal and every shared pair has unique support. Section 2 gives |F|<=20, whereas a2+a3+a4+1=6+12+13+1=32 is a necessary lower bound. If B=5, all four are minimal but C=3. If B=6 or 7, at least three have y_T<=2, hence are minimal, but C<=2. If B=8, at least two are minimal but C=0. In each of the latter cases center gluing contradicts C>=A+the number of glued centers.

**A=1.** All y_T>=1, so 4<=B<=6. For B=4 all four are actual minimal triangles; their intersection graph has at most the single missing edge associated to the excess pair. Thus four centers are nonprivate, requiring C>=5, impossible. For B=5 the two triangles avoiding the excess pair are minimal and share a unique pair, requiring C>=3 rather than C=2. For B=6, either both avoiding triangles have y_T<=2 and the same contradiction holds, or one has y_T=3 and all others have y_T=1. The other avoiding triangle and each triangle containing the excess pair are actual minimal triangles and share unique pairs, contradicting C=A=1.

**A=2.** Here 2<=B<=4. If the two units are split, no y_T=0 is possible, hence B=4 and all triangles have y_T=1. All are actual minimal triangles, and at most two edges of the intersection graph are missing; center gluing contradicts C=A. If both units are on pair E, the two triangles avoiding E have y_T>=1. For B=2 both containing triangles have y_T=0, forbidden by the barbell common-pair rule. For B=3 both avoiding triangles are minimal and have unique common support, requiring C>=A+2=4 rather than 3. For B=4 either both avoiding triangles have y_T<=2 (same contradiction), or they have y_T=1,3 and both containing triangles have y_T=0, again forbidden.

**A=3.** Here 1<=B<=2. If three y_T=0, their three pair-excess sums must all equal two since the four sums add to 2A=6. The fourth sum is zero. View the six pair variables as the six edges of a complete graph on the four triangle indices, an edge joining the two triangles containing its label pair. All excess units are then on the three edges joining the three zero-y triangles. Each incident sum is two, so each edge has weight one. This violates concentration on each zero-y triangle.

The only other possibility is two y=1 triangles P,Q and two y=0 triangles R,S, with C=A. The incident pair-excess sums at R,S are at least two apiece; the sums at P,Q add to at most two. If one positive face has incident sum two concentrated, the other has sum zero. Its two units must be on one edge to R or S, and the remaining unit can only be on RS, leaving the other zero face with sum one, impossible. Thus P,Q are both actual minimal triangles. If their common pair has no excess, center gluing contradicts C=A. Otherwise their common edge has weight one and all remaining weight two is on RS. Both zero faces then have incident sum two concentrated on their common pair, forbidden by the barbell rule.

**A=4.** Necessarily C=4 and B=0. All four incident sums equal two, each concentrated on one edge. The positive edges in the complete graph on triangles are a perfect matching of two weight-two edges. The barbell rule excludes either such edge.

All cases are impossible, proving
\[
\boxed{A+B+C\ge9}.
\]
Then 2A+3B+4C=3(A+B+C)+C-A>=27. Summing over the nine exposed tetrahedra, with actual local counts and the same multiplicity bounds as before, yields
\[
8E_2+6E_3+4E_4\ge243.
\]
The left side is even, so the global identity p=336+4E2+3E3+2E4+e5 gives p>=458.

## 4. Global degree-six bound

Use the global pair variables q_E and Q_D,X,b_D,h_D from [small-face rigidity](w5-small-face-gap-agent64.md), Section 3. The local sum>=9 gives B_D+C_D>=9-Q_D and 2(B_D+C_D)>=9+b_D. Hence
\[
3E_2+2E_3+E_4\ge81+3X-\sum_D\min(Q_D,\lfloor(5+h_D)/2\rfloor).
\]
The same-side pair monotonicity proof is unchanged: adding one unit increases h_D by at most two and Q_D by one on each of three tetrahedra. Remove those units. For the remaining nine mixed-pair variables, each occurs in four of the nine 2x2 rectangles, and each summand is at most both its rectangle sum and four. Thus the lower bound is at least max(81-X,45+3X). This is at least 73 unless X=9.

If X=9 and the summed rectangle losses are zero, all nine rectangle sums Q_D must be exactly four (their sum is 36 and each is at most four). Any fixed pair of rows then has column-pair sums four, so each of its three column sums is two. Applying this to each pair of rows forces every matrix entry to be one. But then h_D=0 on every rectangle, so the cap is two rather than four, a contradiction. Therefore at X=9 at least one integral rectangle loss occurs, again giving at least 73.

The incidence identity now gives e6>=203+(n-p)+73=276+(n-p). The proof does not rely on an exhaustive search, a linear solver, or a claim that global counts are saturated on actual exposed faces.

## Next target

A+B+C=9 is a substantially narrower local regime. The minimal triangle intersection graph and the number of nonprivate centers give a way to translate actual right-count equality into coordinate constraints; investigate other small triangle profiles and local tetrahedral occupancy, not just integer-count relaxations.
