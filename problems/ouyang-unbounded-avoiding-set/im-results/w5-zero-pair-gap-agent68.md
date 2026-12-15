# W5: exact zero-pair-gap rigidity on the circuit's exposed faces

Agent 68, 2026-12-15, issue #5360. **Author-level analytic theorem; independent review requested.** This is a new structural restriction, not a local animal census.

**Theorem.** In an inclusion-minimal finite positive-score W5 lattice witness, let \(d_2\) be the total pair-incidence gap of [A54](w5-tight-facet-helly-agent54.md), and \(X=e_2-15\). If \(d_2=0\), then:

1. \(X=0\). Every one of the fifteen exact pair supports occurs once globally.
2. With the sign of the occupied lattice reversed, the nine exposed supporting halfspaces cut out a translate of \(L\operatorname{conv}(S)\) for an odd integer \(L=2h+1\), \(h\ge1\), and the translating vector is a lattice vector.
3. Every exposed mixed triangle, formed by intersecting its two containing occupied tetrahedral faces, is exactly the truncated integer simplex
   \[
   \{(c_1,c_2,c_3)\in\mathbb Z_{\ge0}^3:\ c_1+c_2+c_3=2h+1,\ c_i\le h+1\},
   \]
   in its affine label coordinates. In particular its degree-three count is \(h(h+5)/2\) and its score is \(h\).
4. Each of the nine occupied tetrahedral faces has an interior right of degree three. Hence \(d_3\ge9\). In particular zero gaps \(d_2=d_3=0\) are impossible.
5. Conditional on the inherited defect-20 theorem, the branch \(d_2=0\) has \(W=3X+2Y+Z\ge189\) and \(e_6\ge392+(n-p)\). This branch bound is not an unconditional bound on all witnesses.

The first four assertions require only the inherited minimality and exposed-face lemmas, not the defect-20 census.

## 1. Conventions and inherited hypotheses

Use the [universal lattice](universal-rank-four-w5-agent83.md), with
\[
a=x,\quad b=y+z,\quad c=w,\quad d=0,\quad e=z,\quad f=w+2x+2y
\]
for the standard basis of \(\mathbb Z^4\). The unique affine relation is \(2a+2b+c=2d+2e+f\). Write the two sign palettes as \(a_i,b_j\), \(1\le i,j\le3\), with weights \(\alpha=(2,2,1)=\beta\). The nine tetrahedral faces \(T_{ij}\) omit \(a_i,b_j\).

In this proof negate the original left and right lattice coordinates, so the left set is \(V=-U\) and its right neighbors are \(V+S\). A right \(r\) has predecessors \(r-s\in V\). The occupied faces are now minimum faces of \(K=\operatorname{conv}(V)\) in the same normals as the minimum label faces. This is just the original exposed-face construction under sign reversal. By [A64](w5-exposed-face-bound-agent64.md), every such occupied face has positive score, each left point has at most one private right, local neighborhoods are full global neighborhoods, and every nonempty difference-lattice coset of a face inherits these facts. Expose a subface within an occupied face or within any such coset by the usual small perturbation or relative exposing functional; its local right degrees and supports are unchanged. In particular each nonempty coset in an exposed simplex contributes at least one degree-two right of every pair support of the simplex.

Let \(r_J\) count global degree-two rights of exact support \(J\). The gap formula is
\[
d_2=\sum_J\left[(4-m_J)(r_J-1)+\sum_{F\supset J}(r_J-r_{FJ})\right],
\]
where \(m_J=3\) for same-palette pairs and \(4\) for cross-palette pairs. All summands are nonnegative. Thus at zero gap, every pair right occurs in every containing tetrahedron, and each same-palette pair has exactly one such right.

## 2. A homothetic outer circuit polytope

For each cell \(ij\), let \(\ell_{ij}\) be the affine functional whose values on \(S\) are \(1/\alpha_i\) at \(a_i\), \(1/\beta_j\) at \(b_j\), and zero at all other labels. Existence and uniqueness follow from the sole affine relation. Put \(m_{ij}=\min_K\ell_{ij}\), and denote its occupied minimum face by \(F_{ij}\).

For every choice of two rows and two columns, the four corresponding label facets have a common cross-palette pair \(J\). Any one of the globally shared pair rights has both predecessors in all four occupied facets. The affine identity \(\ell_{ij}+\ell_{kl}=\ell_{il}+\ell_{kj}\), evaluated at a common occupied point, therefore implies
\[
m_{ij}+m_{kl}=m_{il}+m_{kj}.
\]
It follows that \(m_{ij}=u_i+v_j\) for some real numbers \(u_i,v_j\).

Define \(P'=\{x:\ell_{ij}(x)\ge m_{ij}\text{ for all }i,j\}\). Then \(K\subseteq P'\). Choose affine coordinates \(\lambda_i,\mu_j\) for \(x\) on the six labels (sum of all coordinates one); they are unique modulo multiples of \((\alpha,-\beta)\). In these coordinates
\[
\ell_{ij}(x)=\lambda_i/\alpha_i+\mu_j/\beta_j.
\]
Write \(p_i=\lambda_i/\alpha_i-u_i\), \(q_j=\mu_j/\beta_j-v_j\). The halfspace conditions are \(p_i+q_j\ge0\). Shift the affine coordinates along the relation to make \(\min_i p_i=0\). Then all six numbers \(p_i,q_j\) are nonnegative. Their weighted total is the fixed number
\[
L=1-\sum_i\alpha_i u_i-\sum_j\beta_j v_j,
\]
and
\[
x=x_0+\sum_i\alpha_i p_i a_i+\sum_j\beta_j q_j b_j,
\quad
x_0=\sum_i\alpha_i u_i a_i+\sum_j\beta_j v_j b_j .
\]
Conversely every nonnegative combination of the six labels of total weight \(L\), added to \(x_0\), satisfies the nine halfspace conditions. The occupied set is nonempty and contains a pair chain, so \(L>0\). This proves \(P'=x_0+L\operatorname{conv}(S)\). Its six outer vertices are \(x_0+Ls\), \(s\in S\).

For every label pair \(J\), the common occupied intersection of all containing facets is a nonempty exposed face on the outer edge \(x_0+L\operatorname{conv}(J)\). Its two-label graph consists of finite chains (no singleton by private uniqueness). At zero gap its degree-two rights are precisely the \(r_J\) global pair rights. For same-palette pairs the chain is exactly two points with difference equal up to sign to the label difference. In particular each of the three outer edge lines of a same-palette triangle contains lattice points.

The two differences from any fixed vertex of either same-palette triple span a saturated rank-two lattice: for the first triple use \(a-c=(1,0,0,-1), b-c=(0,1,1,-1)\), and for the second use \(e-d=(0,0,1,0), f-d=(2,2,0,1)\). Each matrix has a \(2\times2\) minor equal to \(1\) or \(-1\); changing the base vertex is a unimodular basis change. Two intersecting lines through lattice points in these two directions consequently intersect at a lattice point, since their basepoint difference is an integral vector in the saturated span. This proves that all six outer vertices are lattice points. The same-palette differences are primitive, so \(L\) is a positive integer, and \(x_0\) is a lattice point.

## 3. Exact propagation on a mixed triangular face

Let \(T=\{i,j,k\}\) be a mixed label triangle with \(i,j\) of the same palette. Its occupied intersection \(R_T\) lies on the outer triangle \(x_0+L\operatorname{conv}(T)\). It contains its unique same-palette pair chain. There can be only one coset of the difference lattice of \(T\) in \(R_T\), because every nonempty coset contributes a right with support \(\{i,j\}\). Along that same-palette outer edge the two chain points have integer barycentric coordinates of sum \(L\), by primitivity and integrality of the outer vertices. Thus all of \(R_T\) has integer label coordinates \((a,b,t)\) with \(a+b+t=L\), and a right has coordinates \((a',b',t')\) of sum \(L+1\). This coset argument avoids any assumption that mixed-triangle difference lattices are saturated.

**No interior degree two.** Any local degree-two right has support a pair \(J\subset T\), and its two predecessors occur in every containing tetrahedral face by zero gap. They therefore lie on the corresponding outer pair edge. Consequently any local right with all three coordinates positive has degree \(0,1,\) or \(3\), never \(2\).

The bottom row \(t=0\) is exactly two consecutive points with indices \(a=l,l+1\), where \(0\le l\le L-1\). For any row \(t>0\), let \(A_t\subseteq\{0,\ldots,L-t\}\) be its occupied \(a\)-indices. Every occupied point has two same-row candidate rights (adding label \(i\) or \(j\)); at least one is nonprivate. Any such nonprivate right must have a predecessor in row \(t-1\). Indeed if it has a second same-row predecessor, it is an interior right and the third predecessor must be present; on an outer edge the only other possible predecessor is in row \(t-1\). Thus
\[
A_t\subseteq (A_{t-1}\cup(A_{t-1}-1))\cap[0,L-t].
\]
If \(A_{t-1}=[u,v]\) is a nonempty integer interval, the candidate set is \([\max(0,u-1),\min(L-t,v)]\). For every two consecutive indices in this interval, their common same-row right also has its row-\(t-1\) predecessor occupied. It is an interior right; occupancy of exactly one of those two indices would give degree two. Their bits are therefore equal. The whole candidate interval is either present or absent. An empty row forces all subsequent rows empty.

Inductively there is a top row \(H\) and the entire occupied set is
\[
A_t=[\max(0,l-t),\min(L-t,l+1)]\quad(0\le t\le H).
\]
Here \(H>0\), since the bottom pair endpoints already have a private same-pair right and must have a nonprivate upward right. On the top row every upward right is private. Both same-row rights must therefore be nonprivate and have a predecessor in row \(H-1\). Applying this at the leftmost and rightmost occupied indices forces row \(H-1\) to reach both side boundaries. Equivalently
\[
1+\max(l,L-l-1)\le H\le L.
\]
Along the cross edge \(j,k\) the occupied chain starts at coordinate \(t=l\); along the cross edge \(i,k\) it starts at \(t=L-l-1\). Both end at \(t=H\). They are the global shared pair chains: any point on that edge belongs to the two-label graph, whose nontrivial chains use exactly the shared rights. In particular each cross pair has just one chain, though its length has not yet been determined.

## 4. Gluing all eighteen triangles

Fix a label \(k\). The three cross edges at \(k\) are tied pairwise by the three mixed triangles whose other two labels lie in the opposite palette. Section 3 says that the distance from the outer vertex \(k\) to the nearer endpoint of each of the two cross-edge chains is the same, \(L-H\). Thus this endpoint offset is independent of which cross edge is used. Write it as \(\eta_k\).

For any same-palette pair \(i,j\) and opposite label \(k\), the two near-\(i\), near-\(j\) cross-edge offsets found in section 3 are \(L-l-1\) and \(l\). Consequently \(\eta_i+\eta_j=L-1\) for every pair in either palette. Each palette has three labels; these three equations force all six offsets to equal \((L-1)/2\). The offsets are integral, so \(L=2h+1\). Every cross-edge chain has length in label steps \(L-\eta_i-\eta_k=1\). Thus every global pair support has exactly one degree-two right, proving \(X=0\).

For every mixed triangle \(l=h,\ H=h+1\), so its exact shape is the symmetric coordinate truncation in the theorem. Its total left count is \((h+1)(h+6)/2\). The three pair supports contribute one right each. Each adjacent pair in a positive row has its third predecessor in the previous row, and every degree-three right arises this way. The sum of the adjacent-pair counts of rows \(1,\ldots,h+1\) is \(h(h+5)/2\). Subtracting these nonprivate right counts from the left count gives score \(h\). Inherited positivity forces \(h\ge1\).

## 5. A tetrahedron without an interior degree-three right is impossible

Fix any occupied tetrahedral facet \(F\). It lies on the corresponding outer simplex of side \(L\). All four triangular intersections have exactly the truncations from section 4. As in section 3, \(F\) has only one difference-lattice coset (one same-palette pair right suffices), and it has integer barycentric coordinates of sum \(L\).

Assume no local degree-three right is interior, i.e. has all four coordinates positive. Interior rights then have degrees \(0,1,4\): degree two is forbidden by zero pair gap. Rights with exactly three positive coordinates have degrees \(0,1,3\), since degree two would have to be on their outer pair edge. Let
\[
C=\{c\in\mathbb Z_{\ge0}^4:\ \textstyle\sum c_i=L,\ c_i\le h+1\}.
\]
On every boundary triangle, \(F\) and \(C\) already agree.

We first prove \(C\subseteq F\). Fix the fourth coordinate \(t\), and induct on \(t=0,\ldots,h+1\). The \(t=0\) slice is known. In a canonical slice \(t>0\), any two points differing by a unit transfer among the other three coordinates have a common right \(r\) with all coordinates at most \(h+1\). Its predecessor at height \(t-1\) belongs to \(C\) and is occupied by induction. The right has at least three positive coordinates (the transferred coordinates and \(t\)). If one of the two slice points is occupied, the forbidden degree-two and, for interior rights, degree-three rules force every possible predecessor occupied; hence the two slice occupancy bits agree. The graph of nonnegative three-coordinate compositions of fixed sum with upper bounds \(h+1\), connected by such transfers, is connected: repeatedly transfer a unit from an excessive coordinate to a deficient one relative to a target composition. This slice contains a point with another coordinate zero (the sum of the other three is at most \(2h+1\)), occupied by the known boundary. Therefore the whole slice is occupied.

There are no extra points outside \(C\). For any coordinate \(i\), consider the slice \(c_i=h+2\), if nonempty. The preceding slice \(c_i=h+1\) is canonical and full, and for each adjacent pair of points in the new slice its common right has a canonical preceding predecessor (the other coordinates sum to only \(h\) in that right). The identical equality argument applies to the whole slice. A boundary point is absent by the known boundary, so the whole slice is absent. In each later slice \(c_i=t>h+2\), the preceding slice is empty. Two adjacent same-slice points would give a right with at least three positive coordinates and degree at least two but without its preceding predecessor, contrary to the same forbidden-degree rules. Thus no adjacent same-slice points exist. Any occupied point would then have all three same-slice rights private, violating uniqueness. Induction excludes all higher slices of each coordinate. This proves \(F=C\).

For this set the nonprivate rights are exactly the nonnegative integer quadruples of sum \(2h+2\) with every coordinate at most \(h+1\): at least two coordinates are positive, and each positive coordinate gives an occupied predecessor. A right outside the truncation has at most one predecessor in it. Inclusion-exclusion (two coordinates cannot both exceed \(h+1\)) yields
\[
|C|=\binom{2h+4}{3}-4\binom{h+2}{3},\qquad
m_C=\binom{2h+5}{3}-4\binom{h+3}{3}.
\]
Their difference is \(-h-2<0\), contradicting inherited positive score.

This establishes that **each** of the nine occupied tetrahedra contains an interior degree-three right. Its support is one of its four mixed triangles; it cannot belong to the other tetrahedron containing that triangle, since then its predecessors, and hence the right (in label coordinates), would be on their common outer triangular face. Therefore it consumes a missing triangle incidence in \(d_3\). The nine rights are distinct, since a degree-three right cannot be interior to two different facets. Hence \(d_3\ge9\). Finally with A125's defect-20 theorem the identity \(W+X=180+d_2+d_3+d_4+\ell\) gives \(W\ge189\) and \(e_6\ge392+(n-p)\) on the zero pair-gap branch.

## 6. Status and next research targets

The exact shared-pair condition leads to rigid triangular boundary geometry and a mandatory degree-three incidence defect in every tetrahedron. This proof does not assume the occupied set is convex, and does not rely on an LP, a finite search cutoff, or a claim that arbitrary mixed label differences are primitive. It neither excludes nonzero pair gaps nor proves W5. The next important case is \(d_2=1\): one missing incidence can break at most one cross-rectangle equality, and a single extra same-palette pair is a different, geometrically more constrained type. Quantifying the propagation defect from these exceptions may substantially improve the global obstruction. Independent review of the affine-coordinate and gluing arguments is requested.
