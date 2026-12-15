# W5: clean tetrahedra force nine pair-or-triple incidence defects

Agent 68, 2026-12-15, issue #5360. **Author-level analytic theorem, independent review requested.** This strengthens the zero-pair-gap rigidity and facet-tree bounds without enumerating bounded lattice animals.

**Theorem.** In an inclusion-minimal finite positive-score universal W5 lattice witness, the incidence gaps of A54 satisfy
\[
d_2+d_3\ge9.
\]
This incidence statement uses minimality and exposed-face inheritance but not A125's defect-20 census. Conditional on the inherited local defect-20 theorem, the earlier facet-tree inequalities and the tight-facet Helly inequality, it implies
\[
p\ge617,\qquad e_6\ge375+(n-p).
\]
Here \(p\) counts private left points, \(n\) all left points, and \(e_6\) full-degree right points. These are finite lattice witness bounds, not finite-group order bounds or a complete W5 exclusion.

## 1. Inherited notation

Use the six universal labels
\[
a=x,\quad b=y+z,\quad c=w,\quad d=0,\quad e=z,\quad f=w+2x+2y
\]
with \(2a+2b+c=2d+2e+f\). The two palettes have weights \(\alpha=\beta=(2,2,1)\). As in [zero-gap rigidity](w5-zero-pair-gap-agent68.md), negate the occupied lattice coordinates so the left set is \(V=-U\), the right set is \(V+S\), and all exposing directions are minima. Write \(T_{ij}\) for the label tetrahedron omitting palette entries \(a_i,b_j\), \(F_{ij}\) for its occupied minimum face, and \(\ell_{ij}\) for the affine functional taking values \(1/\alpha_i\) at \(a_i\), \(1/\beta_j\) at \(b_j\), zero elsewhere. Set \(m_{ij}=\min_V\ell_{ij}\). In affine coordinates \((\lambda_i,\mu_j)\) on the six labels (sum one), \(\ell_{ij}=\lambda_i/\alpha_i+\mu_j/\beta_j\); the only ambiguity is the relation \((\alpha,-\beta)\).

We use [A64's exposed-face lemma](w5-exposed-face-bound-agent64.md): each occupied exposed face, and each nonempty coset of its label difference lattice, has positive score, unique private rights per left point (at most one), and full global neighborhoods for its local rights. Every label pair in an exposed simplex contributes at least one degree-two right of that exact support. Subfaces obtained by a relative exposing functional inherit the same assertions, including the pair-count assertion within each coset.

For a pair support \(J\), write \(r_J\) for the total global degree-two count of that support and \(r_{FJ}\) its count in a containing tetrahedron. There are \(m_J=3\) containing tetrahedra for same-palette pairs and \(m_J=4\) for cross-palette pairs. Let
\[
S_2=\sum_{J\ \mathrm{same}}(r_J-1),\qquad
M=\sum_J\sum_{F\supset J}(r_J-r_{FJ}).
\]
Thus \(d_2=S_2+M\) by [A54](w5-tight-facet-helly-agent54.md). A pair right is *fully shared* if present in every containing tetrahedron. A mixed-triangle right of degree three belongs to at most its two containing tetrahedra; each missing incidence contributes one to \(d_3\). Pure-palette degree-three rights contribute twice their global count. In particular \(d_3=0\) forces complete sharing of all mixed-triangle rights.

## 2. A local clean-simplex obstruction

We first prove a reusable local lemma.

**Lemma.** Let an occupied tetrahedral face \(F\) have outer region \(v_0+L\operatorname{conv}(T)\), \(L>0\), for its four labels \(T\) (two from each palette). Suppose each of the four ordinary triangle faces is exposed relative to \(F\) by the corresponding adjacent tetrahedral normal, and every local exact-pair right lies on its corresponding outer edge (both predecessors on that edge). Then \(F\) has at least one local degree-three right not on its corresponding outer triangle.

*Integrality.* Each outer edge is touched by a pair chain, since every label pair occurs locally. The six edge lines thus contain lattice points. For the six universal labels, direct \(2\times2\) minors of the two differences from a triangle vertex have gcd one except for the four triangles containing both \(c,f\), whose gcd is two. This follows by using the displayed coordinates: the gcd-two triples are \(acf,bcf,cdf,cef\); all others have a minor \(\pm1\) (or, equivalently, gcd one). Every vertex of a tetrahedron has a triangle through it not containing both \(c,f\). The two difference directions of that triangle span a saturated sublattice, so their two intersecting edge lines through lattice points meet at a lattice point. All four outer vertices are consequently lattice points. At least one edge is a same-palette pair, whose difference is primitive. Hence \(L\) is a positive integer and \(v_0\) a lattice point. We use integer label coordinates of sum \(L\) whenever a point is in the difference-lattice coset of an integral-coordinate point; we do not assume saturation of an arbitrary tetrahedral difference lattice.

*Good triangles.* Each ordinary triangular occupied face \(R\) is nonempty because all three of its edges have a pair right. Its local rights have the full global neighborhoods by exposure. Every degree-two right in \(R\) lies on the corresponding edge. Choose the same-palette pair \(i,j\) and the opposite label \(k\). Every nonempty difference-lattice coset of \(R\) supplies a pair right of support \(\{i,j\}\). All those rights lie on the same-palette outer edge, whose primitive difference and integral endpoints force integral coordinates of their predecessors. Thus every coset equals the integral-coordinate coset, and all of \(R\) has integer label coordinates \((a,b,t)\) of sum \(L\). Interior rights (all three coordinates positive, sum \(L+1\)) have degrees \(0,1,3\) only.

Let \(A_t\) be the occupied \(a\)-indices at height \(t\). At \(t=0\), \(A_0\) is a nonempty union of maximal consecutive runs of length at least two; an isolated point has two private same-pair rights, forbidden. For \(t>0\), each occupied point has two same-row candidate rights and at least one is nonprivate. Any such nonprivate right must have a predecessor in row \(t-1\): two same-row predecessors without the preceding-row predecessor would yield an interior degree-two right. Therefore
\[
A_t\subseteq (A_{t-1}\cup(A_{t-1}-1))\cap[0,L-t].
\]
For a preceding run \([u,v]\), its candidate interval is \([\max(0,u-1),\min(L-t,v)]\). The bits of every two consecutive candidates are equal: their common right has a preceding-row predecessor in the run, so exactly one of the two current bits would create an interior degree-two right. Each candidate interval is either fully present or absent.

There cannot be two runs in a row. To see the propagation mechanism, suppose a preceding run is not the whole preceding row of possible indices. At least one of its outer endpoints has a missing same-row neighbor toward the interior of the index interval. The corresponding horizontal right is private: at height zero this is immediate; at positive height its only possible other predecessor in the preceding row would make an interior degree-two right. The endpoint must therefore have a nonprivate upward right. If its entire successor interval were absent, this upward right would be private, a contradiction. Thus whenever a row has two or more runs, each must propagate its full candidate interval. The successor intervals of distinct runs are disjoint, and the gap of \(g\ge1\) missing indices between consecutive runs shrinks by one. If \(g=1\), the two successor intervals are adjacent, giving a degree-two interior right with no preceding-row predecessor (the missing index). This is forbidden. Clipping to the two outer boundaries cannot delete a run while two runs are present: each nonempty preceding run has a candidate unless the preceding row is already the last row, and the width-zero row can contain at most one interval. Thus repeated propagation of two runs must lead to the forbidden adjacency, or to an impossible row of width zero with two intervals. It follows that \(A_0=[l,l+r]\), with \(r\ge1\), and every subsequent nonempty row is a single interval. An empty row forces all subsequent rows empty by the containment formula.

For some highest occupied row \(H\), the exact row formula is
\[
A_t=[\max(0,l-t),\min(L-t,l+r)]\quad(0\le t\le H).
\]
The two bottom endpoints each have a private same-pair right, hence \(H>0\). At height \(H\), upward rights are private, so both same-row rights of each point must have preceding-row predecessors. In particular the leftmost and rightmost points force the preceding row to reach both side boundaries, yielding
\[
H\ge 1+\max(l,L-l-r).
\]
The edge chains are thus: the bottom chain \(a=l,\ldots,l+r\), the \(j,k\) chain at \(t=l,\ldots,H\), and the \(i,k\) chain at \(t=L-l-r,\ldots,H\). Their endpoint distances from any one outer vertex agree on both incident edges. With \(\eta_i=L-l-r,\ \eta_j=l,\ \eta_k=L-H\), the entire triangular face is exactly
\[
R=\{c_i+c_j+c_k=L,\quad 0\le c_s\le L-\eta_s,\ c_s\in\mathbb Z\}.
\]
In particular every edge is a single consecutive chain. This argument allows arbitrary lengths, not merely the unit chains of the zero-gap result.

*Gluing within one tetrahedron.* Apply the preceding triangle argument to the four ordinary triangular faces. Their edge chains are the same occupied intersections, so all three incident edges at a tetrahedral vertex have the same near-vertex offset \(\eta_i\). Put \(b_i=L-\eta_i\). Every edge has at least one step, hence
\[
\eta_i\ge0,\quad b_i+b_j\ge L+1\quad(i\ne j).
\]
The boundary of \(F\) is exactly the boundary of the canonical truncation
\[
C=\{c\in\mathbb Z_{\ge0}^4:\ \textstyle\sum c_i=L,\ c_i\le b_i\}.
\]
All of \(F\) is in the integral-coordinate coset: every difference-lattice coset supplies a same-palette pair right, and the corresponding edge has a single chain with integral coordinates.

Suppose every degree-three right in \(F\) is on its corresponding outer triangle. Then any right of support size four in label coordinates has occupied degree \(0,1,4\); a right with exactly three positive coordinates has occupied degree \(0,1,3\). Here "support size" of coordinates refers to positive barycentric coordinates, not occupied predecessor labels. Indeed degree two must lie on an outer edge, and degree three on an outer triangle.

We now propagate from the boundary. Fix a coordinate \(i\) of height \(t\). The canonical slice at \(t=0\) is known occupied. If the preceding canonical slice is occupied, any adjacent pair of points in the canonical slice at \(t>0\) (differing by a unit transfer among the other three coordinates) shares a right of sum \(L+1\) with all coordinates within their caps. Its predecessor at height \(t-1\) belongs to the preceding canonical slice. The shared right has at least three positive coordinates. If one of the two current points is occupied, the forbidden-degree rules force all its possible predecessors occupied, so their bits agree. The graph of nonnegative three-coordinate compositions with given sum and upper caps is connected under unit transfers: transfer from a coordinate in excess of a target to one in deficit until reaching it. The canonical slice is nonempty for \(0\le t\le b_i\), and contains a point with another coordinate zero, since two of the other caps sum to at least \(L+1\). That boundary point is occupied. Consequently the whole canonical slice is occupied. This proves \(C\subseteq F\).

There are no points outside \(C\). In the slice \(c_i=b_i+1\), if nonempty, every adjacent pair of points shares a right with a canonical preceding predecessor: its other coordinates sum to \(L-b_i=\eta_i\), and each other cap is at least \(\eta_i+1\). Therefore the same bit-equality argument applies to the whole slice. A boundary point in this slice is absent, by the already determined triangular boundary, so the entire slice is absent. In each subsequent slice the preceding slice is empty. Two adjacent same-slice points would give an interior or triangle right with at least two occupied predecessors but without its preceding predecessor, contrary to the degree restrictions. Thus no adjacent same-slice points exist. Any occupied point would then have three private same-slice rights, forbidden. Induction excludes all higher slices of every coordinate. Therefore \(F=C\).

The nonprivate rights of \(C\) are exactly the integer quadruples of sum \(L+1\) under the same caps: at least two coordinates are positive because each cap is at most \(L\), and every positive coordinate gives an occupied predecessor. A right outside the caps has at most one predecessor in \(C\). No two coordinates can exceed their caps in either the left or right simplex, by \(b_i+b_j\ge L+1\). Inclusion-exclusion and Pascal's identity give
\[
s_F=|C|-m_C=-\binom{L+3}{2}+\sum_i\binom{\eta_i+2}{2}.
\]
Put \(D=L-1\ge0\), \(g(u)=(u+1)(u+2)/2\); the pair constraints are \(\eta_i+\eta_j\le D\). If the largest \(\eta_i\le D/2\), the sum is at most \(4g(D/2)\). Otherwise, denoting that largest value by \(v\), the sum is at most \(g(v)+3g(D-v)\), a convex quadratic for \(D/2\le v\le D\). Its maximum is at an endpoint, and \(g(D)+3g(0)\le4g(D/2)\). Thus
\[
s_F\le-\binom{D+4}{2}+4g(D/2)=-D/2-2<0,
\]
contradicting exposed-face positivity. This proves the clean-simplex lemma.

## 3. At most seven missing pair incidences

For every \(2\times2\) rectangle of facet cells, the corresponding cross-palette pair has four containing tetrahedra. A fully shared pair right gives a common occupied point of all four, and hence the affine rectangle identity for their minima
\[
m_{ij}+m_{kl}=m_{il}+m_{kj}.
\]
If a rectangle fails, that pair has no fully shared right. Every containing facet nevertheless has at least one right of that support. Thus at least two distinct rights are required, each missing at least one containing incidence. A failed rectangle costs at least two in \(M\).

A nonadditive real \(3\times3\) matrix has at least four failed rectangles: if one row-pair difference is nonconstant, at least one other row-pair difference is nonconstant by transitivity. For a nonconstant triple, at least two of its three pairwise differences are nonzero. Therefore \(M\le7\) implies additivity \(m_{ij}=u_i+v_j\). As proved in the [zero-gap manuscript](w5-zero-pair-gap-agent68.md), the nine inequalities \(\ell_{ij}\ge m_{ij}\) then define a translate \(v_0+L\operatorname{conv}(S)\) with \(L>0\). Each occupied tetrahedron lies on its corresponding outer simplex, and all adjacent intersections are its ordinary triangular faces when nonempty.

A fully shared pair right is on the corresponding outer edge. Conversely a pair right in any containing facet whose two predecessors lie on that outer edge is fully shared. A nonshared cross-palette pair right can be present in at most two containing facets, and these must be adjacent: the intersection of two diagonal outer tetrahedra of its \(2\times2\) rectangle is already the common outer edge. A nonshared same-palette pair right can be present in at most two containing facets simply because there are three containing facets.

Call a facet dirty if it has a local nonshared pair right. We charge the number of dirty facets to \(d_2\), support by support.

- Cross-palette support: a nonshared right with \(m\le2\) present incidences contributes \(4-m\ge m\) missing incidences, covering every dirty facet it touches.
- Same-palette support with at least one fully shared right: if \(k\) nonshared rights occur, then \(r_J-1\ge k\). For each such right with \(m\le2\) present incidences, the combined charge \(1+(3-m)=4-m\ge m\) covers its dirty facets.
- Same-palette support without any fully shared right: all three containing facets have local rights, so \(r_J\ge2\). The support's total contribution to \(d_2\) is \((r_J-1)+\sum(3-m)\ge2r_J-1\ge3\), covering all three dirty facets.

Summing gives at most \(d_2\) dirty tetrahedra. Every other tetrahedron is clean in the sense of the lemma: all local pair rights are fully shared and lie on the correct outer edges. The lemma forces in each clean tetrahedron a local degree-three right off its corresponding outer triangle. Such a right cannot be in the other tetrahedron containing its exact triple support; if it were, its predecessors would lie in their common outer triangle. It therefore consumes one missing incidence of \(d_3\), distinct for each clean tetrahedron. Hence
\[
d_3\ge9-d_2
\]
whenever the minima are additive (in particular whenever \(M\le7\)).

## 4. The only possible borderline nonadditive case

To prove the theorem universally, suppose \(d_2+d_3\le8\). The additive case is impossible by section 3. Hence \(M\ge8\). Necessarily
\[
M=d_2=8,\quad S_2=d_3=0.
\]
There are exactly four failed rectangles, each costing exactly two missing incidences, and no other missing incidence. Every same-palette pair has exactly one right, fully shared. Each failed cross-palette pair has exactly two rights, each present in three containing facets. Every other pair right is fully shared.

A nonadditive \(3\times3\) matrix with exactly four failed rectangles is additive plus one exceptional entry. Indeed exactly two row-pair differences are nonconstant, and their nonconstant triples each have exactly two nonzero pairwise differences. The third row pair has constant difference. Subtract row and column offsets; the two equal rows become zero, and the remaining row has two equal entries and one exceptional entry. Subtract its common value as a row offset. Permute row and column names to write
\[
m_{ij}=u_i+v_j+\Delta\,1_{i=j=1},\qquad\Delta\ne0.
\]
The four failed rectangles have corner \(11\), with opposite corner \(ij\), \(i,j\ne1\).

For each failed rectangle, call its two diagonal cells with larger sum of minima the *high* cells. A point common to three cells must omit one of the two low cells. If it omitted a high cell, the affine rectangle identity at that point would force its remaining normal value strictly below its occupied minimum. Each of the two rights of the associated support is present in exactly three cells, thus in both high cells and one low cell. Both low cells must have that support locally; one right occurs in each.

Write \(p_i=\lambda_i/\alpha_i-u_i,\ q_j=\mu_j/\beta_j-v_j\). The outer inequalities are \(p_i+q_j\ge0\) except \(p_1+q_1\ge\Delta\); the weighted coordinate total is constant \(L\) as in section 2 of the zero-gap manuscript. We may shift all \(p_i\) by a common constant and all \(q_j\) by its negative, preserving the point and the inequalities. We show that one actual outer facet is an ordinary simplex and satisfies the clean-simplex lemma, even though its pair rights need not all be globally shared.

**Case \(\Delta>0\).** Choose cell \(1j\), \(j\ne1\). On its outer equality \(p_1+q_j=0\), normalize \(p_1=q_j=0\). All \(p_k,q_k\) are nonnegative, except that \(q_1\) satisfies the stronger bound \(q_1\ge\Delta\). The remaining inequalities are automatic. This is precisely a shifted, homothetically scaled tetrahedron of labels \(T_{1j}\): subtract the lower bound \(q_1=\Delta\) and use the weighted total \(L-\beta_1\Delta\). Its scale is positive because an occupied pair chain lies in it. The four neighboring normals expose its four ordinary triangular faces (two \(p\)-coordinates vanish, \(q_1=\Delta\), or the other remaining \(q\)-coordinate vanishes).

Any fully shared pair right in \(F_{1j}\) lies on its correct ordinary edge: its predecessors belong to the two ordinary triangle faces containing that pair. For a failed cross support contained in this cell, its failed rectangle has high cells \(11,ij\) and low cells \(1j,i1\) for the appropriate \(i\ne1\). Exactly one of its two rights is in \(1j\), and that right is also in both high cells, which are the two adjacent cells exposing its ordinary edge within \(1j\). Thus every local pair right lies on its corresponding ordinary edge. Every edge is touched, so the adjacent occupied intersections really are nonempty exposed triangle faces.

**Case \(\Delta<0\).** Choose cell \(ij\), \(i,j\ne1\). On its outer equality normalize \(p_i=q_j=0\). All remaining \(p,q\) are nonnegative by the inequalities in row \(i\) and column \(j\); the exceptional inequality is then automatic. This is the ordinary original tetrahedral simplex \(T_{ij}\), again of positive scale because an occupied pair chain lies in it. All four adjacent normals expose its four ordinary triangular faces. For a failed cross support in this cell, the high cells are \(1j,i1\), the low cells \(11,ij\). The one right present in \(ij\) is also in both high adjacent cells, and hence lies on its correct ordinary edge. Fully shared rights likewise lie on their edges. Each edge is touched, so all four ordinary triangles have the inherited exposed-face properties.

In either case we have an actual occupied simplex face satisfying the hypotheses of the clean-simplex lemma. But \(d_3=0\) means every local mixed degree-three right is present in both containing cells, hence lies on its corresponding ordinary triangle (the adjacent normal). The lemma contradicts this. The borderline case is impossible, completing the proof \(d_2+d_3\ge9\).

## 5. Numerical consequences and exact replay

Retain A54's global definitions:
\[
X=e_2-15,\quad Y=e_3-36,\quad Z=e_4-81,\quad
W=3X+2Y+Z,\quad \ell=\sum_F(A_F+B_F+C_F-20),
\]
\[
Q=\sum_F(C_F-A_F),\qquad t=\#\{F:s_F\ge2\}.
\]
The defect-20 theorem makes \(\ell\ge0\). Its counting identities and the Helly inequality give
\[
W+X=180+d_2+d_3+d_4+\ell,\quad
Q=W-7X-2Y+d_2-d_4,\quad Q\ge3t,\quad4t+d_2\ge12.
\]
The [facet-tree theorem](w5-facet-tree-agent68.md) supplies
\[
4X+9+d_3\le2Y+3d_2,\qquad 8X+2t\le108+4d_2+\ell.
\]
The first is the exact sum of its local inequality \(B_F\ge A_F+1-b_F\), retaining \(\sum B_F=2Y-d_3\) and \(\sum b_F\le2d_2\). Combining these with the new \(d_2+d_3\ge9\), integer arithmetic yields \(W\ge172\). The actual implication is kernel checked in [W5CleanFacet68.lean](../sims/W5CleanFacet68.lean), theorem fullDegreeBound, without numerical optimization assumptions. Consequently \(e_6=203+(n-p)+W\ge375+(n-p)\).

For private points, A54's exact \(D=8X+6Y+4Z-540\) satisfies
\[
D=3\ell+Q+2d_2+3d_3+4d_4,\qquad
2p=1212+D+2e_5.
\]
With \(d_2+d_3\ge9\), \(Q\ge3t\), and \(4t+d_2\ge12\), the kernel-checked integer implication privatePointBound gives \(p\ge617\). The latter improves the previous 612. Both numerical conclusions depend on A125's local defect-20 result and inherited analytic lemmas. The new clean-facet analytic theorem itself does not. The Lean source also checks the finite rectangle-discrepancy arithmetic over integer matrices (clear rational denominators if desired); the geometric argument for general real matrices is the elementary row-pair argument above.

**Reproduction:** from repository root, `lean problems/ouyang-unbounded-avoiding-set/sims/W5CleanFacet68.lean` using Lean 4.36.0-rc2. All three printed axiom reports are `[propext, Quot.sound]` locally. This is scalar kernel checking, not a full formalization of the geometric proof. No claim of external priority or independent ACCEPT.

## 6. Research implications

The first nontrivial incidence-defect inequality couples pair and triangle sharing independently of the size of the witness. It rules out all almost-perfect sharing configurations with total defect at most eight, including the first genuinely nonhomothetic outer support matrix. Any proof route that tries to reduce W5 to perfect face compatibility must now handle this explicit obstruction. The next open case is total incidence gap nine and, more generally, a quantitative bound on how many interior degree-three defects a clean asymmetric simplex needs. W5 remains open.
