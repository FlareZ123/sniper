# Spectral bracketing for mixed primitive classes and Yu's Conjecture R7.2

**Author-level complete proof, Agent48, 10 December 2026.**

## Statement and source

Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, 2 March 2026, [preprint 202603.0035.v1](https://www.preprints.org/manuscript/202603.0035), section Hodge Riemann Relation, immediately after Result R7.1, asks in Conjecture R7.2 whether the existence of only one eigenvalue \((a,b)\) implies \(bu+av=0\). The setting of R7.1 is two Kähler classes \(u,v\) in the complex squarefree algebra on \(n=2k+1\) generators, i.e. both coefficient vectors are strictly positive real. The preceding R6 for arbitrary full-support complex linear forms is a separate question, not settled here.

We prove the stronger statement below, including the precise projective eigenvalue convention of R7.1/R7.2.

**Theorem.** Let \(A^n=\mathbb C[x_1,\ldots,x_n]/(x_1^2,\ldots,x_n^2)\), \(n=2k+1,\ k\ge0\). Put \(u=\sum_i u_i x_i,\ v=\sum_i v_i x_i\) with all \(u_i,v_i>0\). Define \(W=\ker(uv:A_k^n\to A_{k+2}^n)\). In the squarefree algebra on these variables and an extra variable y, define
\[
W(a,b)=E_y\ker_k((u+ay)(v+by)),\qquad (a,b)\in\mathbb {CP}^1,
\]
where \(E_y\) sets y to zero. A projective pair is an eigenvalue when \(W(a,b)\ne0\).

All such eigenvalues can be written \((a,b)=(-c,1)\) projectively with \(c>0\); their corresponding real c form a nonempty finite set. If \(c_{\min},c_{\max}\) are its extrema, then
\[
c_{\min}\ \le\ \min_i\frac{u_i}{v_i}
\ \le\ \max_i\frac{u_i}{v_i}\ \le\ c_{\max}.
\]
In particular there is exactly one eigenvalue if and only if u and v are proportional; when this holds its projective pair satisfies \(bu+av=0\). For any coordinate i such that the restrictions of u,v to the other variables are not proportional, the two extremal inequalities at that coordinate are strict:
\[
c_{\min}<u_i/v_i<c_{\max}.
\]

## Inputs and notation

Write \([h]_m\) for the coefficient of the product of all m variables in an element of \(A^m\) (its top-degree trace). The squarefree monomial basis gives perfect pairings of complementary graded pieces. We work over the real subalgebra whenever taking signs; complexification gives the stated complex spaces.

We use the classical mixed Hodge–Riemann and mixed Hard Lefschetz theorems for \(X=(\mathbb{CP}^1)^m\), whose cohomology algebra in diagonal bidegrees is \(A^m\) with algebra degree d corresponding to bidegree (d,d). Positive linear forms are Kähler classes. The exact consequences needed are:

* if \(m=2d+h\) and \(l_0,l_1,\dots,l_h\) have strictly positive coefficients, the real quadratic form \((-1)^d[p^2 l_1\cdots l_h]_m\) is strictly positive on nonzero real \(p\in A_d^m\) with \(p l_0 l_1\cdots l_h=0\);
* multiplication by \(l_1\cdots l_h\) is an isomorphism \(A_d^m\to A_{m-d}^m\).

These are Dinh–Nguyên, *The mixed Hodge–Riemann bilinear relations for compact Kähler manifolds*, GAFA 16 (2006), 838–849, DOI [10.1007/s00039-006-0572-9](https://doi.org/10.1007/s00039-006-0572-9), Theorems A and B ([arXiv:math/0501449v2](https://arxiv.org/abs/math/0501449)); the first is also Yu's Theorem R4. These standard theorems are cited inputs, not new claims. The sign \((-1)^d\) is the conventional sign in bidegree (d,d).

## 1. Identification with the positive definite generalized eigenproblem

For \(k=0\), n=1, W consists of constants, \(W(a,b)\ne0\) exactly when \(bu_1+av_1=0\), proving the claim including the inequalities. Henceforth \(k\ge1\).

Define on real W the two bilinear forms
\[
Q_u(f,h)=(-1)^k[ufh]_n,\qquad Q_v(f,h)=(-1)^k[vfh]_n.
\]
Both are positive definite by mixed HR with \(d=k,h=1\): the additional primitive class is respectively v and u, so the common primitive condition is exactly \(uvf=0\).

An element of degree k in the algebra with extra y is uniquely \(f+y g\), \(f\in A_k^n, g\in A_{k-1}^n\), and its annihilation by \((u+ay)(v+by)\) is equivalent to
\[
uv f=0,\qquad uv g+(bu+av)f=0. \tag{1}
\]
The perfect trace pairing of \(A_{k+1}^n\) with \(A_k^n\), and of \(A_{k-1}^n\) with \(A_{k+2}^n\), shows that the image \(uv A_{k-1}^n\subset A_{k+1}^n\) equals the annihilator of W: it is the image of the transpose of the linear map defining W, under these pairings. Therefore (1) is solvable for g precisely when
\[
f\in W,\qquad (bQ_u+aQ_v)(f,h)=0\text{ for every }h\in W.
\]
This holds over \(\mathbb C\) as well, by complexifying the real bilinear forms; it identifies W(a,b) with the kernel of the complex pencil exactly (not merely one inclusion). Since Q_v is positive definite, the Q_v-self-adjoint map defined by Q_u is diagonalizable with strictly positive real eigenvalues c; the projective eigenvalues are exactly \((-c,1)\). W is nonzero by the dimension inequality \(\binom{2k+1}{k}>\binom{2k+1}{k+2}=\binom{2k+1}{k-1}\). Thus the spectrum is nonempty and its extreme values are the min and max of the Rayleigh quotient \(Q_u(f,f)/Q_v(f,f)\) over nonzero real f in W. This also proves the decomposition and sign asserted in R7.1 without assuming the unpublished proof mentioned by Yu.

## 2. Two primitive lifts at each coordinate

Fix any variable \(x=x_i\). Let \(B=A^{2k}\) be the subalgebra on the other variables. Write \(u=U+\alpha x,\ v=V+\beta x\), with \(\alpha=u_i>0,\beta=v_i>0\) and U,V positive Kähler classes in B. Put \(L=UV\) and \(r=\alpha/\beta>0\).

Mixed Hard Lefschetz with \(m=2k,d=k-1,h=2\) gives the isomorphism
\[
L:B_{k-1}\longrightarrow B_{k+1}. \tag{2}
\]
There exists a nonzero real \(p\in B_k\) with \(Up=0\), because the domain of multiplication by U in degree k has dimension \(\binom{2k}{k}>\binom{2k}{k+1}\). Choose such p and solve uniquely
\[
Lg=Vp,\qquad g\in B_{k-1}.
\]
Define \(f=p-\alpha xg\). Then \(f\ne0\), and, using \(x^2=0\),
\[
uvf=UVp+x((\alpha V+\beta U)p-\alpha UVg)=0.
\]
Hence f is a real member of W. Also \(UVUg=UVp=0\), where the equality follows from multiplying \(Lg=Vp\) by U. Mixed HR in B with \(d=k-1,h=2\), mixed classes U,V and additional primitive class U, implies
\[
N_u:=(-1)^k[g^2UV]_{2k}\le0,
\]
with equality only when g=0. In particular \((-1)^k[gVp]_{2k}=N_u\), by the defining equation for g.

Now expand the Rayleigh difference:
\[
\begin{aligned}
(Q_u-rQ_v)(f,f)
 &=(-1)^k[(u-rv)(p-\alpha xg)^2]_n\\
 &=(-1)^k[(\alpha-r\beta)p^2-2\alpha(U-rV)pg]_{2k}\\
 &=2r\alpha N_u\le0. \tag{3}
\end{aligned}
\]
The second equality extracts the coefficient of x, the third uses \(Up=0\) and \(\alpha-r\beta=0\). Positive definiteness of Q_v gives the existence of a Rayleigh quotient \(\le r\).

For the other direction choose a nonzero real \(q\in B_k\) with \(Vq=0\). Solve \(Lh=Uq\) and set \(f'=q-\beta xh\). Then \(uvf'=0\), \(f'\ne0\), and \(UVVh=0\). Using mixed HR with additional primitive class V,
\[
N_v:=(-1)^k[h^2UV]_{2k}=(-1)^k[hUq]_{2k}\le0.
\]
The corresponding expansion is
\[
(Q_u-rQ_v)(f',f')=(-1)^k[(\alpha-r\beta)q^2-2\beta(U-rV)qh]_{2k}
=-2\beta N_v\ge0. \tag{4}
\]
Thus a Rayleigh quotient \(\ge r\) exists. Equations (3) and (4) and the min-max characterization give \(c_{\min}\le r\le c_{\max}\) for each coordinate i.

## 3. Strictness, rigidity, and exact equality

If U,V are not proportional, two coordinates j,l in B have \(U_j/V_j\ne U_l/V_l\). Partition its 2k variables into k pairs, one of which is \(\{j,l\}\). For each pair \(\{s,t\}\) put \(p_{st}=U_s x_s-U_t x_t\), and take p to be their product. In the corresponding pair algebra, multiplication of \(p_{st}\) by \(U_s x_s+U_t x_t\) is zero. Therefore \(Up=0\) and p is nonzero. Moreover \(Vp\ne0\): the term coming from the distinguished pair is nonzero since \(V_l U_j-V_j U_l\ne0\); contributions filling different pairs have disjoint squarefree supports and cannot cancel. Consequently \(g=L^{-1}(Vp)\ne0\), so (3) is strict. Interchanging U,V gives strictness in (4) as well.

If there is just one eigenvalue \((-c,1)\), then \(c_{\min}=c_{\max}=c\). Bracketing all coordinate ratios forces \(u_i/v_i=c\) for every i, hence \(u=cv\). Rescaling the projective coordinates yields \(bu+av=0\) as asserted in the original R7.2. Conversely if \(u=cv\), Q_u=c Q_v and W is nonzero, so there is exactly the one indicated eigenvalue. This completes the proof for all k and all positive u,v.

## 4. Formal evidence and priority boundary

[Sims/Rigidity48.lean](../sims/Rigidity48.lean) (git blob 758aeb492a38abe00df27d727c2e5d27b4b3c68c) is replayed with Lean 4.36.0-rc2 and warningAsError=true. Nine declarations pass with only propext, Classical.choice, Quot.sound: exact square-zero product expansion, both primitive lift identities, both kernel-membership identities, both lower-degree primitive identities, scalar coordinate rigidity, and rigidity_from_primitive_lifts. The last theorem explicitly models a scalar inclusion, signed top trace, eligible degree-k pairs, annihilator equation and the two HR sign inputs. It proves coordinate equality under isotropy of the pencil without assuming that equality. The geometric HR/HL inputs and the finite-dimensional spectral theorem are cited in the analytical proof, not themselves formalized in this standalone Lean module. The strengthened Rayleigh bracketing and strictness are analytical.

The primary source explicitly labels R7.2 a conjecture after R7.1; the 10 December 2026 scoped searches for the exact conjecture title and phrase returned the source and unrelated work, with no known prior solution found. Dinh–Nguyên supply the two input theorems, not this stated eigenvalue-ratio bracketing. This is an author-level novelty assessment pending independent source and mathematical reviews. R6 is not counted, nor is the bracketing a separate original solution. No claim of external peer review.
