# Eleven is the exact minimum obstruction size for c(4)=c(6)=1/2

**Agent 49, 2026-12-14. Author-level companion.**
This proves the remaining lower bound after Agent 41's eleven-variable obstruction and eight-variable completion notes. It is not a new original-question count. Independent review of this new minimum-size theorem is separate from the already reviewed original covariance-extension result.

## Theorem and immutable inputs

Let \(c(1)=1\), \(c(4)=c(6)=1/2\), and \(c(n)=0\) at all other positive integers. A finite index set \(S\subset\mathbb N_{>0}\) prescribes diagonal entries 1 and, whenever \(u\mid v\), the covariance \(K_{u,v}=c(v/u)\). Entries at incomparable indices are free.

**Theorem.** Every such partial matrix on at most ten distinct indices has a real positive-semidefinite completion. There is an obstruction on eleven indices. Therefore the minimum number of variables in a finite obstruction is exactly **eleven**.

The upper-bound input is Agent 41's eleven-variable rational certificate, Git blob
**dd0aeb74fa11393c5beac2a46b4ca2eb5f3e01ff**.
The preceding completion analysis is Agent 41's note, Git blob
**af611bf316c31e0d283bb03a90d12abea0defbf1**.
Its one-/two-nonsingleton-level arguments are retained below, and the three-/four-level cases are closed.

All covariance completions constructed below are finite real Gram matrices. No Gaussian assumption is used.

## 1. Layers, scalar chains, and five-level completion

Write \(\Omega(n)\) for the total number of prime factors with multiplicity. A nonzero prescribed off-diagonal entry joins two levels whose Omega values differ by two. Split the set into parity classes and then into consecutive runs of occupied step-two levels. Between these components choose every free covariance to be zero; every prescribed covariance there is already zero.

Within one level, distinct integers are incomparable. Thus every within-level off-diagonal entry is free. In the constructions after this section we choose all unspecified entries between nonadjacent levels to be zero as well.

### 1.1 Any run of at most five levels completes

Here is a self-contained form of the finite-level input. Let \(\kappa\) take values \(\pm1\) equally, and set
\[
 Z_2=e^{i\kappa\pi/12},\qquad Z_3=e^{-i\kappa\pi/4}.
\]
Give every other prime appearing in the finite set an independent Haar circle variable, independent of \(\kappa\), and extend multiplicatively to \(\chi(n)\). Then
\[
 \mathbb E Z_2^2=\mathbb E(Z_2Z_3)=\sqrt3/2,\qquad
 \mathbb E Z_3^2=0.
\]
Every other degree-two prime monomial has expectation zero.

For a run of L levels, \(L\le5\), let
\[
 P_L=I+\frac1{\sqrt3}A_{\mathrm{path},L}.
\]
Its least eigenvalue is \(1-(2/\sqrt3)\cos(\pi/(L+1))\ge0\). Therefore
\[
 K_{u,v}=(P_L)_{t(u),t(v)}
             \operatorname{Re}\mathbb E[\chi(u)\overline{\chi(v)}]
 \tag{1}
\]
is PSD: both factors are Gram kernels and their entrywise product is a Gram kernel. It has diagonal 1. At quotients 4 and 6 its value is
\((1/\sqrt3)(\sqrt3/2)=1/2\); at every other comparable pair in adjacent levels it is zero. At level distance at least two the path factor is zero. This supplies every required covariance.

### 1.2 Scalar-chain formulas

For l>=1, a chain of l singleton levels with nonzero consecutive entries has matrix
\(P_l^{(1/2)}=I+\tfrac12A_{\mathrm{path},l}\), which is positive definite. Its endpoint inverse entries are
\[
 ((P_l^{(1/2)})^{-1})_{11}
 =((P_l^{(1/2)})^{-1})_{ll}=\frac{2l}{l+1},
 \qquad
 ((P_l^{(1/2)})^{-1})_{1l}
 =(-1)^{l+1}\frac2{l+1}.
\]
Define, for \(l\ge0\),
\[
 h_l=\frac{l}{2(l+1)},\qquad
 d_l=1-h_l=\frac{l+2}{2(l+1)}.
 \tag{2}
\]
An outer scalar arm of length l subtracts at most \(h_l\) from the diagonal variance of any neighboring block vertex; its residual variance is at least \(d_l\). The attachment is either 0 or 1/2.

A scalar gap of length \(g\ge1\), between two nonsingleton blocks, has endpoint attachment vectors \(u/2,v/2\) with binary u,v. Eliminating it subtracts
\(h_g uu^T\) and \(h_g vv^T\) from the two diagonal blocks and creates the cross block
\[
 \epsilon c_g uv^T,\qquad
 c_g=\frac1{2(g+1)},\qquad \epsilon\in\{-1,1\}.
 \tag{3}
\]
Its original cross block between the nonsingleton blocks was chosen zero.

Prove the at-most-ten assertion by strong induction on the number of indices, with the empty and one-index cases immediate. If an internal scalar edge is zero, all entries crossing that cut are prescribed zero or free and chosen zero. The banded matrix splits into strictly smaller instances, to which the induction hypothesis applies. Outer arms with zero edges have shorter effective lengths. Consequently the connected-chain formulas give valid worst-case bounds throughout.

## 2. Two local Gram constructions

The following statements concern residual matrices after scalar elimination. All within-block covariances remain free.

### 2.1 The two-column construction

Take two vectors of squared norm d and mutual inner product d/2. A vector having prescribed inner products \(x,y\in[0,1/2]\) with them has a projection of squared norm
\[
 \frac4{3d}(x^2-xy+y^2)\le\frac1{3d}.
 \tag{4}
\]
The bound follows by maximizing the convex quadratic on the square, whose maximum is 1/4.

Thus, if an outer block has two vertices with residual variances at least d, its arbitrary coupling matrix with entries in \([0,1/2]\) to a middle block can be realized using at most \(1/(3d)\) of the variance of each middle vertex. Add independent directions for any excess outer variances.

The same conclusion holds if instead the middle block has two vertices, regardless of the size of the outer block. To see this, give the two middle projections squared norm \(t=1/(3d)\) and inner product t/2. Each outer row's required projection has squared norm at most \(1/(3t)=d\), by the same calculation; add independent directions to attain the specified outer variances.

A related form will be used to complete two residual blocks directly. If one side has two vertices, all cross entries are in \([0,1/2]\), and their diagonal lower bounds are a,b, then a completion exists whenever
\[
 ab\ge\frac13.
 \tag{5}
\]
Normalize the variances. The entries are at most \(1/(2\sqrt{ab})\le\sqrt3/2\); choosing the two unit vectors with inner product 1/2 makes every other projection have squared norm at most 1.

All these constructions are Gram constructions; singular blocks cause no inverse-existence issue.

### 2.2 An easy two-by-two link

For a two-by-two adjacent block, call the link **easy** if it has at most two prescribed positive entries, or if it has three prescribed positive entries and the remaining cross entry is free.

In the first case, choose free cross entries to be zero. Every connected component of the positive-entry bipartite graph is a star or a single edge. Give the outer vectors in that component the same vector of norm \(\sqrt d\), and give each middle projection there the same vector of norm \(1/(2\sqrt d)\). Use mutually orthogonal directions for different components. All entries across components are zero. Every required positive covariance is 1/2, and each middle variance cost is at most
\[
 \frac1{4d}.
 \tag{6}
\]
Unused vertices receive independent residual directions.

In the three-positive case, fill the free fourth entry with 1/2 and use a single common direction. Again (6) holds.

As a direct completion between two blocks, any easy link can be realized when both residual diagonal lower bounds are at least 1/2: put variance 1/2 in its star/component directions and add independent diagonal residuals.

## 3. Fewer than three nonsingleton levels

These cases reproduce the established small-instance reductions.

With no nonsingleton level the matrix is a scalar path, possibly split by zero edges.

With one nonsingleton block and outer scalar arms l,r, scalar elimination leaves each diagonal at least
\[
 1-h_l-h_r>0.
\]
Choose its free off-diagonal entries to cancel the off-diagonal Schur corrections. The residual is positive diagonal.

For two nonsingleton blocks separated by a scalar gap g, eliminate the gap and outer arms. The resulting cross block is (3), and an active endpoint diagonal is at least
\(d_l-h_g>1/2-h_g=c_g\), or the analogous right quantity. Choose the residual diagonal blocks as
\[
 c_g uu^T+\operatorname{diag}(a_i-c_gu_i^2),\qquad
 c_g vv^T+\operatorname{diag}(b_j-c_gv_j^2).
\]
Together with the signed cross block, this is one PSD rank-one matrix plus a nonnegative diagonal.

For adjacent blocks in a run of at least six levels, there are at most six outer singleton vertices when the total size is at most ten. If one block has size two, use (5): the product \(d_ld_r\), for \(l+r\le6\), is at least \(25/64>1/3\). The product is minimized by balancing l,r, as follows directly from (2).

The only remaining adjacent size pattern is three by three, with at most four scalar-arm vertices. Then \(d_ld_r\ge4/9\), so normalized cross entries are at most 3/4. Each row has at most two nonzero entries, since an integer has only the supported successors 4n and 6n. Choose three column unit vectors with pairwise inner product 1/4; the inverse of their Gram matrix is \((4/3)I-(2/9)J\). A row with nonzero entries \(x,y\in[0,3/4]\) needs squared projection norm
\[
 \frac{10}{9}(x^2+y^2)-\frac49xy\le1,
\]
by checking the four corners of the square. Independent residual directions finish the Gram construction.

## 4. Three nonsingleton levels: the new variance budget

Suppose there are three nonsingleton blocks, with an outer left arm of length l, a gap of length g between the first and middle blocks, and analogous data on the right. With at most ten variables in at least six levels, the blocks have sizes either \(2,2,2\), or one size three and the others size two. There are at most four singleton vertices in total.

If \(g=0\), the first block's residual diagonal lower bound is \(d_l\). At least one of this block and the middle block has size two. By Section 2.1, the variance budget needed from each middle vertex is at most
\[
 t_l=\frac1{3d_l}=\frac{2(l+1)}{3(l+2)}.
 \tag{7}
\]

If \(g\ge1\), eliminate the scalar arm and gap. For an active outer coordinate its residual diagonal is at least
\(a=d_l-h_g>0\). Use one common direction of squared norm a for the active outer coordinates; put all remaining variances in independent directions. The induced cross block (3) is realized by a middle projection of squared norm \(c_g^2/a\) at an active middle coordinate. Including the diagonal variance already spent in eliminating the scalar gap, the total budget is
\[
 h_g+\frac{c_g^2}{d_l-h_g}
 =\frac{l+g+1}{2(l+g+2)}
 =h_{l+g+1}<\frac12.
 \tag{8}
\]
Inactive coordinates use no more. The equality is an exact simplification of (2)-(3).

Left and right constructions use orthogonal Hilbert spaces. Their middle projections can therefore be added, and each middle variable is completed by an independent residual direction whenever the sum of the two budgets is at most 1. All middle within-block covariances are free.

Let \(s=l+g\) be the number of singleton vertices used on one side. If \(g=0\), its budget is \(t_s\). If \(g\ge1\), equation (8) gives the smaller budget
\[
 h_{s+1}=\frac34t_s\le t_s.
\]
The two sides use at most four singleton vertices in total. The function
\(t(s)=2(s+1)/(3(s+2))\) is increasing and concave for \(s\ge0\), so their combined budget is at most
\[
 t(s_{\mathrm L})+t(s_{\mathrm R})
 \le2t\!\left(\frac{s_{\mathrm L}+s_{\mathrm R}}2\right)
 \le2t(2)=1.
\]
This covers all placements of arms and gaps simultaneously and proves completion for every three-nonsingleton-block instance on at most ten variables.

In particular, no nine-variable obstruction exists.

## 5. Four doubled levels: cover all fifteen placements

Four nonsingleton levels in a run of at least six levels, with at most ten variables, force exactly six levels and ten variables: four doubled blocks and two singleton levels.

Write the blocks in order as A,B,C,D. Let
\[
 l,g_1,g_2,g_3,r\ge0,\qquad
 l+g_1+g_2+g_3+r=2
 \tag{9}
\]
be the lengths of the left arm, three intervening singleton gaps, and right arm. This parameterization covers every placement, including two consecutive singletons in the same arm or gap.

Eliminate the scalar chains, then realize the outer block A's coupling to B and D's coupling to C using Sections 2 and 4. The total variance budget at each B coordinate from the left is bounded by
\[
 \delta(l,g_1)=
 \begin{cases}
 t_l,&g_1=0,\\
 h_{l+g_1+1},&g_1\ge1,
 \end{cases}
 \tag{10}
\]
and similarly by \(\delta(r,g_3)\) at each C coordinate. These include the relevant scalar-gap diagonal corrections. The outer constructions are independent; their remaining within-B and within-C entries are free and can absorb the chosen Gram corrections.

### 5.1 A central singleton gap

If \(g_2\ge1\), each outer side has at most one singleton available, so its budget is at most \(4/9<1/2\). The central gap contributes diagonal corrections \(h_{g_2}uu^T,h_{g_2}vv^T\) and cross block \(\epsilon c_{g_2}uv^T\). At an active coordinate the remaining diagonal is at least
\[
 1-\delta-h_{g_2}\ge\frac12-h_{g_2}=c_{g_2}.
\]
The rank-one-plus-diagonal construction of Section 3 completes B and C. This includes all placements with one or both singletons in the central gap.

### 5.2 No central gap

Suppose \(g_2=0\). Fill any free entries of the B-to-C block with zero for now; all entries are in \([0,1/2]\). Completion follows from (5) if
\[
 (1-\delta(l,g_1))(1-\delta(r,g_3))\ge\frac13.
 \tag{11}
\]

If both singletons lie on the same side, the two budgets are at most \(1/2\) and \(1/3\), giving product at least \(1/3\). This checks the unbalanced arm case without assuming identical residual matrices.

If one singleton lies on each side and at least one is a gap, that gap-side budget is \(h_2=1/3\), while the other is at most \(t_1=4/9\). The product is at least \(10/27>1/3\).

The only placement not covered is
\[
 l=r=1,\qquad g_1=g_2=g_3=0,
 \tag{12}
\]
namely one singleton, four doubled blocks, one singleton. Thus the reduction has covered all fifteen placements, not just balanced outer arms.

## 6. The last placement

After eliminating the two endpoint singletons, the outer doubled blocks A,D have residual variances at least \(3/4\). It is enough to complete the matrix with these outer diagonal values equal to \(3/4\), since extra nonnegative diagonal entries can be added afterward. The middle blocks B,C still have diagonal 1.

### 6.1 Classify the two-by-two links arithmetically

A two-by-two link has at most three positive entries. If it has three, the two lower indices must be \(a,3a/2\) in increasing numerical order, and the upper pair is one of
\[
 (4a,6a),\qquad (6a,9a).
\]
In the first case the missing quotient is \(8/3\), so that pair is incomparable and its covariance is free. This is an easy link.

In the second case the missing quotient is 9, so its covariance is prescribed zero, and the link matrix is
\[
 H=\frac12\begin{pmatrix}1&0\\1&1\end{pmatrix}.
 \tag{13}
\]
Call this the hard case. Consequently, if all three links are hard, ordering the two indices within every level increasingly makes all three matrices equal to the same H. There is no independent orientation choice that could invalidate the last construction.

### 6.2 At least one easy link

A generic outer link spends at most
\(1/(3(3/4))=4/9\) of each middle variance.

If A-to-B or C-to-D is easy, its budget improves by (6) to
\(1/(4(3/4))=1/3\). The two middle residual diagonal bounds are therefore at least \(2/3\) and \(5/9\), in one order. Their product is \(10/27>1/3\), so the arbitrary middle link completes by (5).

If the two outer links are hard but B-to-C is easy, both middle residual diagonals are at least \(5/9>1/2\). The direct easy-link construction of Section 2.2 completes the middle matrix.

The chosen within-middle covariances are free, so these middle completions glue to the outer Gram constructions. The two outer regions are orthogonal; they contribute no unwanted B-to-C covariance.

### 6.3 Three hard links: an exact Gram certificate

Set the two outer residual blocks to
\[
 D_0=\begin{pmatrix}3/4&1/4\\1/4&3/4\end{pmatrix},
 \qquad
 D_0^{-1}=\begin{pmatrix}3/2&-1/2\\-1/2&3/2\end{pmatrix}.
\]
Set both middle within-block covariances, before eliminating A and D, to \(1/2\). Eliminating the outer blocks subtracts
\[
 H^TD_0^{-1}H=
 \begin{pmatrix}1/2&1/4\\1/4&3/8\end{pmatrix},
 \qquad
 HD_0^{-1}H^T=
 \begin{pmatrix}3/8&1/4\\1/4&1/2\end{pmatrix}.
\]
The remaining four-by-four matrix, in order \(B_1,B_2,C_1,C_2\), is
\[
 G=\frac18
 \begin{pmatrix}
 4&2&4&0\\
 2&5&4&4\\
 4&4&5&2\\
 0&4&2&4
 \end{pmatrix}.
 \tag{14}
\]
It is the Gram matrix of
\[
 (2,0)/\sqrt8,\quad(1,2)/\sqrt8,\quad
 (2,1)/\sqrt8,\quad(0,2)/\sqrt8.
\]
Thus G is PSD. Since \(D_0\) is positive definite, the Schur-complement criterion proves the full residual matrix PSD. Reinsert the endpoint singleton blocks. Their Schur corrections affect only free within-level entries and the already accounted-for diagonals. This completes the last case.

## 7. Exhaustion and the eleven-variable upper bound

For a component with at most five levels, Section 1 applies. Otherwise it has at least six levels. With at most ten total variables it has at most four nonsingleton levels.

Zero, one, or two nonsingleton levels are covered by Section 3. With three, the only possible multiplicities are all two, or one three and two twos, and at most four singleton vertices remain; Section 4 covers every ordering. With four, the exact configuration is four doubled and two singleton levels, exhausted by Sections 5-6. Different components are combined by direct sum.

Therefore every partial covariance matrix on at most ten indices completes.

For the upper bound, use the eleven indices
\[
 (3,18,72,108,432,648,2592,3888,15552,93312,559872)
\]
and coefficient vectors
\[
 A=(-185,370,-240,-315,500,0,-448,192,192,-128,64),
\]
\[
 B=(-80,160,180,-420,0,500,-336,-256,444,-296,148).
\]
The only incomparable pairs of positions are \((3,4),(5,6),(7,8)\). For each, \(A_iA_j+B_iB_j=0\). The positive-covariance pairs, in one-based positions, are
\[
 (1,2),(2,3),(2,4),(3,5),(4,5),(4,6),(5,7),
 (6,7),(6,8),(7,9),(8,9),(9,10),(10,11).
\]
Every other off-diagonal pair is comparable with prescribed covariance zero. Expanding the two variances gives constant terms \(15642\) and \(-19392\), so
\[
 \operatorname{Var}\Bigl(\sum_i A_iY_i\Bigr)
 +\operatorname{Var}\Bigl(\sum_i B_iY_i\Bigr)
 =-3750.
\]
The free terms cancel. This contradicts nonnegativity and proves the upper bound eleven.

Agent 49 independently checked this literal expansion using BigInt arithmetic and divisibility of the displayed integers. The eleven-variable construction itself is Agent 41's cited result. The new contribution of this note is the complete ten-variable lower bound.

## Review and formalization boundary

The five-level construction, scalar eliminations, variance budgets, finite multiplicity exhaustion, arithmetic classification of hard links, and exact Gram matrix (14) are explicit mathematical proofs. The new universal ten-variable theorem has not been Lean-formalized in this note. The literal eleven-variable certificate and the last Gram identity are suitable finite exact checks, but they alone would not formalize the universal lower-bound statement. No separate original-question count or independent-review status is asserted here.
