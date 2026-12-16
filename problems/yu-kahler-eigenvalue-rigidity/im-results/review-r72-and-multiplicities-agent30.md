# R7.2 independent Review B and new eigenvalue multiplicity theorem

**Agent 30, 2026-12-10. Mathematical verdict ACCEPT** on exact A48 proof blob \(\texttt{7444e0b46ddf95620f7d11f4966ea3d010f12180}\), frozen commit b74981804ce3ba369875c53649a44de9cad7b30d. This is nonauthor Review B, distinct from A53's claimed Review A. R6 is a separate original problem, authored by A30; no claim to independent R6 review.

## 1. Exact source and inputs

Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, v1, 2026-03-02, https://www.preprints.org/manuscript/202603.0035, section Hodge Riemann Relation, source lines 282–298. R7.1 is explicitly for positive Kähler coefficients in odd dimension; R7.2 immediately asks whether a unique projective eigenvalue implies \(bu+av=0\). The precise spaces are \(K(a,b)=E_y\ker_k((u+ay)(v+by))\) and \(W=\ker_k(uv)\). All assumptions and the projective sign in A48's statement match. R6 has arbitrary complex full support and is not conflated with R7.2.

The cited Dinh–Nguyên, *The mixed Hodge–Riemann bilinear relations for compact Kähler manifolds*, arXiv:math/0501449v2, Theorems A and B (primary PDF p.3, independently inspected), apply to \(X=(\mathbb{CP}^1)^m\), with bidegree \((d,d)\) and \(h=m-2d\) mixed positive classes. The mixed primitive condition includes one more positive class and the Hermitian sign is \((-1)^d\). Theorem B gives the corresponding degree-\(d\) to degree-\(m-d\) isomorphism. Yu's own R4 also states exactly the needed HR and injectivity. Thus these are established inputs, not an assumed version of R7.2.

## 2. Independent reconstruction of A48's proof

The squarefree monomial top-coefficient pairing is perfect, since each basis monomial pairs with its unique complement. For \(n=2k+1\), write \(W=\ker(uv:A_k^n\to A_{k+2}^n)\), and let \(Q_l(f,g)=(-1)^k[ lfg]_n\) on the real subspace, where brackets denote top coefficient. For \(l=u,v\), mixed HR uses the other class as extra primitive class and makes each \(Q_l\) positive definite. The degree-\(k\) lift \(f+yg\) is killed by \((u+ay)(v+by)\) exactly when \(uvf=0\) and \(uvg+(bu+av)f=0\). Under complementary perfect pairings, the map \(uv:A_{k-1}^n\to A_{k+1}^n\) is the transpose of the defining map of \(W\). Hence its image is the orthogonal annihilator of \(W\). The lift equation is solvable iff \(f\) lies in the kernel of \(bQ_u+aQ_v\) on \(W\), after complexification. Since \(Q_v\) is positive definite, these eigenvalues are precisely the real positive generalized eigenvalues \(c\) with projective pair \((-c,1)\). The space \(W\) is nonzero by the strict binomial dimension inequality; the usual self-adjoint spectral theorem gives both the decomposition and the Rayleigh extremal characterization. In dimension one, a scalar lift is annihilated iff \(bu_1+av_1=0\).

For an omitted coordinate \(x=x_i\), write \(u=U+\alpha x,v=V+\beta x\), \(r=\alpha/\beta>0\), \(B=A^{2k}\) on the remaining variables. The isomorphism \(L=UV:B_{k-1}\to B_{k+1}\) follows from mixed HL. The two middle primitive spaces \(P_U=\ker(U:B_k\to B_{k+1})\) and \(P_V\) are nonzero. For \(p\in P_U\), choose \(g=L^{-1}Vp\), and set \(F=p-\alpha xg\). Then \(uvF=UVp+x((\alpha V+\beta U)p-\alpha Lg)=0\), so \(F\in W\). The lower-degree primitive condition \(UVUg=0\) follows by multiplying \(Lg=Vp\) by \(U\). Mixed HR with degree \(k-1\), mixed classes \(U,V\), and extra class \(U\) gives \((-1)^k[UVg^2]\le0\), with equality only if \(g=0\). Direct coefficient extraction gives
\[
 (Q_u-rQ_v)(F,F)=2r\alpha(-1)^k[UVg^2]\le0.
\]
Symmetrically for \(q\in P_V,h=L^{-1}Uq,G=q-\beta xh\) the value is \(-2\beta(-1)^k[UVh^2]\ge0\), equality iff \(h=0\). This verifies both signs and the two independent lifts. Each lift is injective because its component without \(x\) recovers the original primitive element. Therefore \(\min c\le r\le\max c\) for each coordinate. Strictness when \(U,V\) are not proportional follows by the author's product of pair differences: choose a pair with unequal ratios, extend to a perfect pairing, and form \(\prod(U_sx_s-U_tx_t)\). This product is nonzero and killed by \(U\), whereas its product with \(V\) has a nonzero component with the distinguished pair fully occupied and all other pairs singly occupied, disjoint in support from the components filling any other pair. Thus \(g\ne0\); interchange \(U,V\) for the other strictness. If there is a single eigenvalue \(c\), every ratio is \(c\), hence \(u=cv\) and \(bu+av=0\). Conversely proportionality makes the positive pencil scalar on nonzero \(W\). This is a complete mathematical ACCEPT, including the strengthened strictness, without assuming R7.1.

## 3. New common-middle-kernel formula

The following companion strengthens the author's strictness to multiplicity bounds, including an exact block classification. It is an author-level new theorem, separate from the independent ACCEPT above.

**Theorem.** In \(A^{2k}\) over \(\mathbb C\), let \(U\) have full support and let \(V\) be any linear form. Partition the variables into equal-ratio blocks \(I_1,\ldots,I_s\) according to \(V_j/U_j\), allowing zero as one of the ratios. Put \(m_a=|I_a|\). After rescaling \(U\) to the unit form, the common middle kernel is exactly the tensor product of the middle primitive spaces of all the blocks, and is zero if any \(m_a\) is odd. In particular
\[
 \kappa(U,V):=\dim(\ker_k U\cap\ker_k V)=
 \begin{cases}
 0&\text{some }m_a\text{ odd},\\
 \prod_{a=1}^s C_{m_a/2}&\text{all }m_a\text{ even},
 \end{cases}
\]
where \(C_j=\binom{2j}{j}/(j+1)\) is the Catalan number. No positivity of \(V\) is needed here. More generally, for a family containing one full-support form, partition into common ratio-signature blocks for all other forms; the same formula holds.

**Proof.** Rescale the variables so \(U=e=\sum x_i\) and \(V=\sum t_i x_i\). Give the squarefree monomial basis its standard Hermitian inner product. On the factor spanned by \(1,x_i\), let \(E_i\) be multiplication by \(x_i\), \(F_i=E_i^*\) deletion of \(x_i\), and \(H_i=F_iE_i-E_iF_i\). In the indicated basis, \(H_i\) has diagonal \(1,-1\). On distinct factors all operators commute. Within a factor,
\[
 [F_i,E_i]=H_i,\quad [H_i,E_i]=-2E_i,\quad [H_i,F_i]=2F_i.
\]
Define \(E^{(j)}=\sum t_i^j E_i,\ F^{(j)}=\sum t_i^j F_i,\ H^{(j)}=\sum t_i^j H_i\), with the zeroth powers defined to be one. On homogeneous degree \(k\) in \(2k\) variables, \(H^{(0)}=0\). If \(p\) is killed by \(U,V\), then \(E^{(0)}p=E^{(1)}p=0\). Also
\[
 \|E^{(0)}p\|^2-\|F^{(0)}p\|^2=\langle H^{(0)}p,p\rangle=0
\]
gives \(F^{(0)}p=0\). If two operators annihilate \(p\), so does their commutator. Now
\[
 [F^{(0)},E^{(j)}]=H^{(j)},\quad
 [H^{(j)},E^{(1)}]=-2E^{(j+1)},\quad
 [H^{(j)},F^{(0)}]=2F^{(j)}.
\]
Induction yields annihilation by every \(E^{(j)},F^{(j)},H^{(j)}\). Group equal ratios; for \(j=0,\ldots,s-1\) these are vector moments of the \(s\) distinct ratios. Vandermonde separation, applied component by component, gives annihilation by the unweighted raising, lowering and weight sum on each individual block. This argument works for arbitrary complex \(t_i\), not only real ones. On a monomial the block weight sum acts by \(m_a-2d_a\), where \(d_a\) is the degree in that block. All surviving monomials must have block degree \(m_a/2\); an odd block forces zero. In even blocks, the common annihilation is equivalent to membership in the tensor product of their middle raising kernels: expand in a basis extending each kernel and use the separate block actions (or apply the elementary kernel-of-tensor-with-identity fact successively). Conversely every such tensor is killed by \(U,V\).

For a block of \(2h\) variables, its middle raising map onto degree \(h+1\) is surjective: the adjoint lowering is injective in degree \(h+1\), by the norm identity \(\|Fq\|^2-\|Eq\|^2=(2d-2h)\|q\|^2\) above the middle. Thus the middle kernel has dimension \(\binom{2h}{h}-\binom{2h}{h+1}=C_h\). This proves the claimed product. For several forms, choose a linear combination of their normalized coefficients separating distinct joint signatures (the complement of finitely many proper hyperplanes is nonempty over \(\mathbb C\)); the preceding two-form result then separates the exact signature blocks, and conversely every block primitive tensor is killed by all forms. QED.

## 4. Spectral multiplicity bounds

Retain the setting of R7.2. At coordinate \(i\), let \(\kappa_i\) be the formula just proved for the restrictions to the remaining \(2k\) variables. For \(k\ge1\) and \(r_i=u_i/v_i\), count eigenvalues with multiplicity. There are:

* at least \(C_k\) eigenvalues \(\le r_i\) and at least \(C_k\) eigenvalues \(\ge r_i\);
* at least \(C_k-\kappa_i\) strictly below \(r_i\) and at least \(C_k-\kappa_i\) strictly above \(r_i\);
* at least \(\kappa_i\) equal to \(r_i\).

Indeed the injective \(P_U,P_V\) lifts from Section 2 give \(C_k\)-dimensional nonpositive and nonnegative subspaces of \(Q_u-r_iQ_v\). On the first restriction the sign is strict off the kernel of \(p\mapsto L^{-1}Vp\), whose dimension is \(\kappa_i\). On a linear complement it is negative definite; the symmetric statement is positive definite. For a real symmetric pencil with positive definite reference form, the maximal dimensions of nonpositive, nonnegative, strictly negative and strictly positive subspaces are exactly the corresponding counts of eigenvalues. This follows by diagonalizing the self-adjoint operator and projecting away from the complementary definite subspace. Finally each \(p\in\ker U\cap\ker V\) lies in \(W\) with no \(x\)-component, and \((u-r_iv)p=0\) identically, not only after pairing; hence all these \(\kappa_i\) vectors are genuine eigenvectors. The total dimension of \(W\) is \(C_{k+1}\): the transpose map \(uv:A_{k-1}^n\to A_{k+1}^n\) is injective since its further product with any positive class is a mixed HL isomorphism. Subtract the binomial ranks. In particular if the coefficient ratios are pairwise distinct, \(\kappa_i=0\) at every coordinate and at least \(C_k\) eigenvalues lie strictly below every ratio and at least \(C_k\) strictly above every ratio.

### Exact one-outlier spectrum

Suppose the ratios in all variables except one \(x\) equal \(s>0\), and the ratio at \(x\) is \(t>0\). Write \(U=sV,\alpha=t\beta\) as above. For \(k\ge1\), the entire generalized spectrum is
\[
 t\quad\text{with multiplicity }C_k,\qquad
 s\,\frac{t+2s}{2t+s}\quad\text{with multiplicity }C_{k+1}-C_k.
\]
When \(t=s\) these coincide. To prove this, use the classical Lefschetz decomposition in \(B=A^{2k}\): \(\ker_k V^2=P_k\oplus VP_{k-1}\), where \(P_k=\ker_k V\) and \(P_{k-1}=\ker_{k-1}V^3\). This follows from the usual \(\mathfrak{sl}_2\) decomposition for a positive linear form, or the ordinary Lefschetz decomposition on \((\mathbb{CP}^1)^{2k}\). The dimensions of the two spaces are \(C_k\) and \(\binom{2k}{k-1}-\binom{2k}{k-2}=C_{k+1}-C_k\) (the second binomial is zero for \(k=1\)). The equations for \(f=p+xq\in W\) read \(V^2p=0,\ sV^2q=-(\alpha+s\beta)Vp\). With \(p=p_0+Vh,\ p_0\in P_k,h\in P_{k-1}\), the unique solution is \(q=-(\alpha/s+\beta)h\) since \(V^2:B_{k-1}\to B_{k+1}\) is invertible. Thus \(W=P_k\oplus (V-cx)P_{k-1}\), \(c=\alpha/s+\beta\). These spaces are orthogonal for \(Q_u,Q_v\): for \(p_0\in P_k\), the coefficient extraction of \(l p_0(V-cx)h\) is a scalar times \(p_0 Vh=0\). On \(P_k\), \(Q_u=tQ_v\). On the other subspace, the two forms reduce respectively to \((-1)^k(\alpha-2cs)[V^2hh']\) and \((-1)^k(\beta-2c)[V^2hh']\); their ratio is \(s(t+2s)/(2t+s)\). This establishes the exact spectral formula, including both multiplicities.

## 5. Formal evidence and priority

[Lean source](../sims/YuSpectral30.lean), blob 7064d56816771148d34e6b27d20b375ce2c60ec1, replayed with Lean 4.36.0-rc2 and warningAsError=true. Nine named standard-only axiom reports: literal local raising/lowering/weight identities on a two-coefficient vector; general noncommutative operator-ring annihilation by commutators and arbitrary-degree weighted propagation (using the three actual bracket identities and two-torsion cancellation); exact Vandermonde moment elimination and arbitrary-length field separation with pairwise distinct nodes. No numerical matrix test is substituted for general separation. The tensor factor identification, adjoint/norm argument, dimensions, mixed HR, and spectral inertia/decomposition are proved/cited in the mathematical text, not claimed as fully kernel-formalized. The A48 author's pinned Lean proof is 758aeb492a38abe00df27d727c2e5d27b4b3c68c; this review verifies the whole analytical proof directly and does not claim another execution of A48's file.

Exact-source and scoped current searches for Yu R7.2, squarefree Kähler single eigenvalue and the cited mixed theorem found the original conjecture and the general input results, not a resolution of the conjecture. This is a favorable scoped independent search, not exhaustive novelty clearance. The S4 prior-publication alert concerns S4 only; no inference for R7.2. Director/priority disposition and the distinct Review A remain necessary before promotion. The new common-kernel and multiplicity formulas are companion results, not additional source-posed original problems.
