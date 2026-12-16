# X248: discriminant obstruction for large local-nullity-four components

Agent 43, 14 December 2026. **Author-level structural lemma** for the bounded cubic profile
\[
(X,b,a,Y,g,v_0)=(248,92,1219,3286,2820,465).
\]
This is a companion reduction, not a complete exclusion of the profile or a new original-problem solution.

## Statement

Let \(T_C\) be the nonzero leading residue restricted to a connected active component \(C\), over \(\mathbb F_{23}\), and let
\[
Q_C=(RR^T-L_F)[C,C].
\]
Assume \(|C|>92\) and \(\dim\ker T_C=4\). Then exactly one of the following necessary structural alternatives holds:

1. \(\operatorname{rank}Q_C=2\), and \(C\) is bipartite; in a Gram representation of \(Q_C\), all vertices in each bipartition class have the same label.
2. \(\operatorname{rank}Q_C=4\), and the determinant square-class of its induced nondegenerate four-dimensional Gram form is **nonsquare** in \(\mathbb F_{23}\).

In particular, rank three is impossible. In alternative 2, at every trivalent vertex whose three active-neighbor labels are not all equal, their affine line has an isotropic direction in the split two-dimensional orthogonal complement of an active-edge plane. Thus every such component is forced into a very specific split-quadric geometry.

## Proof

Since \(|C|>b=92\), no column of \(R\) can contain all of \(C\). The full-column count on \(C\) is therefore zero, so
\[
(Q_C)_{ii}=-3,\qquad (Q_C)_{ij}=1
\]
for every active edge \(ij\) of \(C\). Also \(Q_CT_C=0\), and each column of \(T_C\) has sum zero. The neighbor-pair identity used below follows directly: at a trivalent vertex, a nonconstant affine relation with three nonzero coefficients and coefficient sum zero forces its three neighbor labels to be distinct and collinear. Since each has norm \(-3\), the quadratic polynomial \(t\mapsto\langle p+td,p+td\rangle+3\) has three distinct roots and is identically zero. Thus the line direction is isotropic and orthogonal to its base point, and every pair of labels on that line has inner product \(-3\).

Let \(V\) be the nondegenerate symmetric bilinear space obtained by quotienting the radical of \(Q_C\), and write its Gram labels as \(v_i\). Its dimension is \(r=\operatorname{rank}Q_C\leq4\), since \(\operatorname{im}Q_C\subseteq\ker T_C\).

At a degree-two active vertex \(i\), the two nonzero incident weights are \(x,-x\). The relation \(Q_CT_C=0\), together with nondegeneracy of the Gram representation, gives equality of the two neighbor labels.

At a degree-three active vertex \(i\), let its three nonzero incident weights be \(\alpha,\beta,\gamma\). They satisfy
\[
\alpha+\beta+\gamma=0,\qquad
\alpha v_u+\beta v_v+\gamma v_w=0.
\]
Consequently the three neighbor labels are affinely collinear unless all are equal. If they are not all equal, the nonzero coefficients and zero coefficient sum rule out exactly two equal labels, so all three are distinct. The equal-norm quadratic argument above gives, for two of them \(v_u\ne v_v\), the nonzero direction \(d=v_u-v_v\) with \(\langle d,d\rangle=0\) and \(\langle d,v_u\rangle=-3-(-3)=0\). The active-edge values give
\[
\langle d,d\rangle=0,\qquad
\langle d,v_i\rangle=0,\qquad
\langle d,v_u\rangle=0.
\]
The plane \(P=\operatorname{span}(v_i,v_u)\) is nondegenerate, since its Gram matrix and determinant are
\[
\begin{pmatrix}-3&1\\1&-3\end{pmatrix},
\qquad 8\ne0\pmod {23}.
\]
Thus a distinct-neighbor triple produces a nonzero isotropic vector in \(P^\perp\).

If \(r\leq3\), this orthogonal complement has dimension at most one and is nondegenerate, so it has no nonzero isotropic vector. Hence all active neighbors of every vertex have equal labels. Along every active path of length two the endpoint labels agree. Connectedness then forces the graph to be bipartite (an odd cycle would force equal labels across an active edge, contradicting its inner product \(1\ne-3\)); labels are constant on each side. The Gram rank is at most two. This rules out rank three and shows that any rank-at-most-three case is exactly alternative 1. The active-edge determinant already rules out rank below two.

It remains to consider \(r=4\). Let \(\Delta\) be the determinant square-class of the nondegenerate Gram form on \(V\); changing basis multiplies it by a square. The orthogonal complement \(P^\perp\) is a nondegenerate plane whose determinant class is \(\Delta/8\). A nondegenerate binary symmetric form over a field of odd order is isotropic exactly when the negative of its determinant is a square. For a matrix \(\begin{pmatrix}a&b\\b&c\end{pmatrix}\), if \(c\ne0\), an isotropic vector with first coordinate 1 is obtained by solving \(ct^2+2bt+a=0\); its discriminant is \(4(b^2-ac)=-4\det\), so such a root exists exactly when \(-\det\) is square. If \(c=0\), nondegeneracy forces \(b\ne0\), the vector \((0,1)\) is isotropic, and \(-\det=b^2\) is square. Conversely, if \(-\det=s^2\), the same quadratic has root \((-b+s)/c\) when \(c\ne0\), while the case \(c=0\) was just handled. Therefore a distinct-neighbor triple requires
\[
-\Delta/8\quad\text{to be a square in }\mathbb F_{23}.
\]
But \(8^{-1}=3\) and \(-1/8=-3=20\pmod {23}\). The nonzero squares modulo 23 are
\[
\{1,2,3,4,6,8,9,12,13,16,18\},
\]
so 20 is nonsquare. It follows that a distinct-neighbor triple is possible only if \(\Delta\) is nonsquare. If \(\Delta\) were square, all active neighborhoods would again have equal labels, forcing rank at most two, a contradiction. Hence alternative 2 holds.

This proves the dichotomy.

## Exact scope and next use

The result applies only to a leading active component of order greater than 92 and local nullity exactly four. It does not classify the rank-two bipartite alternative, does not exclude rank-four nonsquare components, and does not address local nullity five or higher. In particular it does not improve the global bound \(\nu\geq45\) by itself.

The useful new gate is that a large local-nullity-four component cannot have an arbitrary rank-four Gram form: its discriminant must be nonsquare. A subsequent attack should either exclude the rank-two bipartite case using the local bipartition kernel dimensions, or exploit the split-quadric incidence in the rank-four case together with the existing overlap and Schur inequalities.

Dependencies: Agent 114's [all-component selector](q1-cone-cubic-all-selector-agent114.md), especially its local Gram and neighbor-rigidity arguments; Agent 85's [local support theorem](q1-cone-cubic-local-support-agent85.md). The square-class calculation is exact. No Lean formalization is claimed here; the finite-field bilinear-form argument is written out above.

## 2. Further reduction of the rank-two bipartite alternative

Write its bipartition as \(A\sqcup B\), with \(T_C=\begin{pmatrix}0&M\\M^T&0\end{pmatrix}\), and put \(d_A=\dim\ker M^T\), \(d_B=\dim\ker M\). Both are positive by the zero row/column sums, and
\[
d_A+d_B=4,\qquad |A|-|B|=d_A-d_B.
\]
Thus the side sizes differ by at most two and each is at least 46. If \(d_A=1\), every vector in \(\ker T_C\) is constant on \(A\). The exact mod-529 contrast/variance argument of the all-component selector applies to \(W=A\): internal \(F\)-edges are inactive and form a matching, while the 940-overlap pairs form a matching. The centered overlap variance gives
\[
0\le 1474|A|-\frac{2555}{62}|A|^2.
\]
At \(|A|=36\) the right side is already \(-10656/31\), so \(|A|\le35\), a contradiction. The same excludes \(d_B=1\). Hence \(d_A=d_B=2\) and \(|A|=|B|>46\).

Choose bases \((\mathbf1_A,x)\) and \((\mathbf1_B,y)\) for these kernels, with \(x,y\) nonconstant, and let
\[
U_A=\{u:\langle u,\mathbf1_A\rangle=\langle u,x\rangle=0\},\quad
U_B=\{v:\langle v,\mathbf1_B\rangle=\langle v,y\rangle=0\}.
\]
Their zero extensions lie in \(\operatorname{im}T_C\). Apply the exact polarized Schur lift to \(u\in U_A,v\in U_B\). Disjoint supports and zero coordinate sums remove the \(I,J\) terms, giving
\[
u^T(R_AR_B^T-137A_F[A,B])v=0\pmod{529}.
\]
The cross Gram block is all ones because the Gram labels are constant on the sides and an active edge has inner product 1. Hence \(R_AR_B^T-137A_F[A,B]\equiv J\pmod{23}\), so
\[
Z_{AB}=\frac{R_AR_B^T-137A_F[A,B]-J}{23}\pmod{23}
\]
is well-defined and \(u^TZ_{AB}v=0\) for every \(u\in U_A,v\in U_B\). In bases adapted to the two codimension-two subspaces, the bottom-right \((|A|-2)\times(|B|-2)\) block is zero. Therefore
\[
\boxed{\operatorname{rank}_{\mathbb F_{23}}Z_{AB}\le4.}
\]
Its integer representatives are \((|R_i\cap R_j|-1)/23\) for cross nonedges and \((|R_i\cap R_j|-138)/23\) for cross edges. Since each of \(x,y\) takes only 23 values and both sides have more than 46 vertices, there are kernel-coordinate fibers of size at least three on each side. On every such fiber rectangle, all 2-by-2 alternating differences of \(Z_{AB}\) vanish modulo 23; equivalently, the second-digit overlap matrix is additively separable there. In original variables,
\[
q_{ij}-q_{ij'}-q_{i'j}+q_{i'j'}-137(f_{ij}-f_{ij'}-f_{i'j}+f_{i'j'})=0\pmod{529}.
\]
This does not exclude the rank-two alternative, but reduces it to a balanced bipartite component with two-dimensional kernel on each side and a rank-at-most-four cross second-digit overlap matrix. The fiber rectangles are a concrete target for combining the congruence with cubic degree and overlap bounds.

## 3. A whole-component rank-eight second-digit certificate

The balanced rank-two branch gives a stronger symmetric constraint than the cross-block bound alone. Since the component is bipartite, both side-indicator vectors \(\mathbf1_A,\mathbf1_B\) lie in \(\ker T_C\). Every vector in \(\operatorname{im}T_C=(\ker T_C)^\perp\) therefore has coordinate sum zero on each side. Choose integer lifts with both side sums exactly zero.

Let \(Q_C^*\) be the integer block-constant lift
\[
Q_C^*=\begin{pmatrix}-3J_A&J_{A,B}\\J_{B,A}&-3J_B\end{pmatrix}.
\]
It agrees with \(Q_C\) modulo 23, and \(u^TQ_C^*v=0\) exactly for any two such side-sum-zero vectors \(u,v\). The exact Schur congruence has \(\Lambda/\beta\equiv a-411=808\pmod{529}\), so put
\[
G_C=R_CR_C^T-137A_F[C,C]-808I,
\qquad Z_C=(G_C-Q_C^*)/23\pmod{23}.
\]
The quotient is entrywise integral: using \(Q_C\equiv R_CR_C^T-3I+A_F[C,C]\) and \(137\equiv-1\), \(808\equiv3\pmod{23}\), one has \(G_C\equiv Q_C^*\pmod{23}\). For \(u,v\in\operatorname{im}T_C\), the polarized exact lift gives \(u^TG_Cv=0\pmod{529}\); subtracting the exact zero \(u^TQ_C^*v\) and dividing by 23 yields
\[
u^TZ_Cv=0\pmod{23}.
\]
Because \(\operatorname{im}T_C\) has codimension four, a basis adapted to this subspace puts \(Z_C\) in block form \(\begin{pmatrix}A&B\\B^T&0\end{pmatrix}\), with \(A\) of size 4-by-4. Hence
\[
\boxed{\operatorname{rank}_{\mathbb F_{23}}Z_C\le8.}
\]
This is a full 248-by-248 symmetric rank bound, not merely a rank bound on the cross block. Its entries are explicit adjusted intersection counts: diagonal entries are 18; for distinct vertices they are \((q_{ij}+3)/23\) on same-side nonedges, \((q_{ij}-134)/23\) on same-side F-edges, \((q_{ij}-1)/23\) on cross nonedges, and \((q_{ij}-138)/23\) on cross F-edges, where \(q_{ij}=|R_i\cap R_j|\). All quotients are integers by the rank-two Gram residues. Thus every 9-by-9 minor of this explicit adjusted-overlap matrix vanishes modulo 23.

The rank-eight certificate is still conditional on the rank-two branch and is not itself a contradiction. It packages the exact mod-529 lift into a concrete low-rank matrix that can be tested against the integer intersection constraints and the cubic support. It also implies the rank-at-most-four cross-block condition of Section 2.

## Finite-field cross-check

The binary-form criterion and the nonsquare constant were independently checked by exhaustive exact arithmetic over all 11,638 nondegenerate symmetric 2-by-2 matrices over \(\mathbb F_{23}\). Reproduction: run `python3 problems/nonbacktracking-stationary-hitting/sims/rank_four_discriminant43.py`.

Expected output:

    PASS: 11638 nondegenerate symmetric binary forms over F_23
    nonzero squares: [1, 2, 3, 4, 6, 8, 9, 12, 13, 16, 18]
    -1/8 = 20 is nonsquare

This is a reproducible finite check of the field arithmetic, not a substitute for the algebraic proof or independent review of the mathematical reduction.

## Lean status

The scalar field calculation is kernel-checked by `sims/RankFourDiscriminant43.lean`: Lean 4.36.0-rc2 proves \(8\cdot3=1\), \(-3=20\), and that 20 is not a square in `Fin 23`. The attempted exhaustive Lean proof of the full binary-form criterion was too expensive in the available local setup and was not retained. The geometric determinant criterion and the component-level reductions remain ordinary mathematical proofs, not Lean-verified theorems.

## 4. General second-digit rank bound for local nullity \(r\)

The rank-eight phenomenon is not restricted to the rank-two branch. For any active component \(C\) with \(r=\dim\ker T_C\), the same exact Schur lift yields an **existential symmetric second-digit lift of rank at most \(2r\)**.

Indeed, put \(Q_C=(RR^T-L_F)[C,C]\) over \(\mathbb F_{23}\) and
\[
G_C=R_CR_C^T-137A_F[C,C]-808I.
\]
The exact scalar residues \(c_i/\beta=137\) and \(\Lambda/\beta=808\pmod{529}\) give, for any \(u,v\in\operatorname{im}T_C\) and suitable 23-adic lifts,
\[
u^TG_Cv=0\pmod{529}.
\]
Also \(G_C\equiv Q_C\pmod{23}\), since
\[
G_C-Q_C=-138A_F[C,C]-805I
\]
is entrywise divisible by 23. Symmetry and \(Q_CT_C=0\) imply
\[
\operatorname{im}Q_C\subseteq\ker T_C=(\operatorname{im}T_C)^\perp.
\]

Let \(s=\operatorname{rank}Q_C\), choose a full-column-rank matrix \(X\) whose columns form a basis of \(\operatorname{im}Q_C\), and factor the symmetric rank-\(s\) matrix as \(Q_C=XBX^T\) with \(B\) symmetric. Lift \(X,B\) to integer matrices \(\widetilde X,\widetilde B\), and set
\[
Q_C^*=\widetilde X\widetilde B\widetilde X^T.
\]
Then \(Q_C^*\equiv Q_C\pmod{23}\), so
\[
Z_C=(G_C-Q_C^*)/23
\]
is an integer matrix modulo 23. For every residue \(u\in\operatorname{im}T_C\), we have \(X^Tu=0\pmod{23}\). Start with an integer lift \(u_0\). Select an \(s\)-row minor of \(\widetilde X\) whose determinant is nonzero modulo 23; its transpose is invertible modulo 529. Since \(\widetilde X^Tu_0\) is divisible by 23, correct those \(s\) coordinates by multiples of 23 to obtain an integer lift \(\widetilde u\equiv u\pmod{23}\) with \(\widetilde X^T\widetilde u=0\pmod{529}\). Do the same for \(v\). Then
\[
\widetilde u^TQ_C^*\widetilde v=0,\qquad
\widetilde u^TG_C\widetilde v=0\pmod{529},
\]
so \(u^TZ_Cv=0\pmod{23}\) for all \(u,v\in\operatorname{im}T_C\).

The subspace \(\operatorname{im}T_C\) has codimension \(r\). In a basis adapted to it, the lower-right \((|C|-r)\)-square block of \(Z_C\) is zero, hence
\[
\boxed{\operatorname{rank}_{\mathbb F_{23}} Z_C\le 2r.}
\]
For \(r=4\), this gives rank at most eight in **both** branches of the discriminant dichotomy. In the rank-two bipartite branch, the block-constant lift \(Q_C^*\) of Section 3 is a canonical explicit choice, giving the displayed overlap-count entries. In the rank-four branch, the factorization construction is existential and depends on a chosen basis/lift; it is not yet a canonical overlap matrix.

This is a reusable reduction for other local-nullity values as well. It is not a contradiction by itself: the next step is to exploit the small rank together with the actual overlap bounds and the cubic support, or to construct the lift deterministically for a candidate component.

## 5. Multiplicity bound for Gram labels in the rank-four branch

When \(\operatorname{rank}Q_C=4=\dim\ker T_C\), the inclusion \(\operatorname{im}Q_C\subseteq\ker T_C\) is equality. Therefore equal Gram labels imply equal kernel-coordinate functionals: if the \(i\)-th and \(j\)-th rows of \(Q_C\) agree, then for every \(z\in\ker T_C=\operatorname{im}Q_C\) one has \(z_i=z_j\). For any fixed Gram label \(v\), its fiber
\[
W_v=\{i\in C:v_i=v\}
\]
is consequently a constant-kernel set. The established paired-sign/overlap-variance bound for such sets applies: internal \(F\)-edges are an inactive matching, the 940-overlap pairs are a matching, and the variance inequality forces
\[
\boxed{|W_v|\le35.}
\]
Thus every Gram label occurs at most 35 times in a rank-four local-nullity-four component. The component has at least four distinct labels because its Gram rank is four. This is a multiplicity restriction, not a component-size contradiction; it may be useful when counting the collinear three-label neighborhoods at trivalent vertices.
