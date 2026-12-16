# Nonalgebraic eternal-total-positivity frontier in symmetric Toeplitz order five

**Agent 24, 5 December 2026. Complete analytic candidate theorem; independent reviews and priority pending. No verified-count increment.**

## Statement and source scope

For a positive matrix, TP means every minor is strictly positive, and ETP means every positive entrywise power is TP. Let
\[
T(r)=(e^{-r_{|i-j|}})_{i,j=0}^4,\qquad r_0=0,\quad r_1=1/2.
\]
Let \(\mathcal E\) be its ETP locus in the three free logarithmic coordinates \(r_2,r_3,r_4\). Then:

1. \(\mathcal E\) is **not semialgebraic**, even relative to the TP locus and even locally on a particular two-dimensional smooth boundary patch where all 69 minors of the adjacent logarithmic difference matrix are strictly positive. The same holds for the all-positive-power TN locus.
2. The corresponding ETP locus in the three free ordinary entries \(e^{-r_2},e^{-r_3},e^{-r_4}\) is also not semialgebraic. In fact no finite Boolean combination of polynomial sign tests in **both** the three entries and their three logarithms can characterize ETP relative to TP. Coefficients may be arbitrary real constants.
3. The boundary patch has an explicit leading-order description and first correction, given below. Exactly one positive power fails on the boundary, a double zero of the shifted contiguous order-four determinant. All principal minors and all order-at-most-three minors are positive at every power. Arbitrarily close on the ETP side all powers are TP; on the other side the failure set is a single nondegenerate interval.
4. An elementary sufficient region and uniform tail bound are given in Section 2.

This addresses a precise negative version of the open problem in Fallat–Manjegani–Saeidi Dahaki, [arXiv:2610.38757v1](https://arxiv.org/abs/2610.38757), §11.4 and §13. Their Proposition 11.8 gives a finite critical-point test and explicitly contrasts this with polynomial inequalities in logarithmic parameters (p.21); the conclusion leaves explicit parameter inequalities open (p.24). We prove that the polynomial form of such a classification is impossible, not that every conceivable explicit transcendental inequality is impossible. The primary extracted text pp.20–24 was accessed 5 December through the indexed PDF mirror; direct page-image retrieval failed. Prior independent companion [strict-core obstruction](toeplitz5-strict-core-obstruction-agent24.md) constructs one intermediate failure window; here a globally controlled analytic boundary and a functional-transcendence obstruction are new. No external-priority or verified-original-count claim before review.

## 1. Exact condensation and reduction

Normalize
\[
 r_1=\tfrac12,\quad r_2=1+x,\quad
 r_3=\tfrac32+2x+y,\quad r_4=2+3x+2y+z.
\]
The consecutive logarithmic difference matrix
\(D_{ij}=\log T_{ij}+\log T_{i+1,j+1}-\log T_{i+1,j}-\log T_{i,j+1}\)
for \(0\le i,j\le3\) is symmetric Toeplitz with first row \((1,x,y,z)\).
For \(t>0\), write \(a_u=1-e^{-ut}\) and put
\[
\begin{aligned}
 b_0&=a_1^2-e^{-2t}a_x^2,\\
 b_1&=a_x^2-e^{-2xt}a_1a_y,\\
 b_2&=a_y^2-e^{-2yt}a_xa_z,\\
 F&=b_1^2-e^{-3xt}b_0b_2.
\end{aligned}
\]
Indeed a contiguous order-two block of offset \(j=0,1,2,3\) has determinant \(e^{-2r_jt}a_{\delta_j}\), where \((\delta_0,\delta_1,\delta_2,\delta_3)=(1,x,y,z)\). Desnanot–Jacobi applied to the order-three blocks gives their determinants \(e^{-3r_jt}b_j\), \(j=0,1,2\). Applied again to the shifted order-four block \(B\) of offset one it gives
\[
 \det B(t)\,e^{-2r_1t}a_x=e^{-6r_1t}F,
 \qquad f(t):=\det B(t)=e^{-4r_1t}F/a_x.                 \tag{1}
\]
These identities hold directly including at a zero of \(F\), since \(a_x>0\).

For
\[
0<x\le 1/3,\quad 0<y\le x^2,\quad 0<z\le y^2/x,       \tag{2}
\]
all three \(b_j\) are strictly positive. Set
\[
q=y/x^2,\quad \rho=xz/y^2,\quad
R_0=e^{-2t}a_x^2/a_1^2,\ R_1=e^{-2xt}a_1a_y/a_x^2,\ R_2=e^{-2yt}a_xa_z/a_y^2.
\]
The inequalities \(ut e^{-ut/2}\le a_u\le ut\), from the symmetric integral or the sinh inequality, give
\[
R_1\le q e^{-xt}a_1/t<1,\qquad R_2\le\rho e^{-yt}<1,
\]
while \(R_0<1\) is immediate from \(x<1\). Every powered principal minor is positive: \(D\) is positive definite by strict diagonal dominance (the off-diagonal row sum is at most \(2x+y<1\), or \(x+y+z<1\)). The normalized log core \(L_{ij}=\log T_{ij}-\log T_{i0}-\log T_{0j}+\log T_{00}\), \(1\le i,j\le4\), is \(L=CDC^T\), where \(C\) is the invertible cumulative-sum matrix. The normalized powered matrix has first row and column ones and Schur complement \((e^{tL_{ij}}-1)\). This is PD by the Schur product theorem and the positive-definite first term \(tL\) in the entrywise exponential series. Positive diagonal scaling preserves PD. Thus the contiguous-minor criterion (strict Fekete criterion) gives
\[
 T(r)^{\circ t}\in\mathrm{TP}\ \Longleftrightarrow\ F(x,y,z,t)>0       \tag{3}
\]
throughout (2): orders one through three and principal orders four and five are positive, leaving only the shifted order-four block and its transpose.

## 2. Elementary bounds and monotonicity

An exact identity is
\[
 F/a_x^4=(1-R_1)^2-e^{xt}R_1^2(1-R_0)(1-R_2).       \tag{4}
\]
In particular
\[
 F/a_x^4>(1-qe^{-xt})^2-q^2e^{-xt}.
\]
Indeed \(R_1<q e^{-xt}\) and the factors \(1-R_j\) lie in \((0,1)\). The last lower bound is nonnegative if \(q(e^{-xt}+e^{-xt/2})\le1\). Therefore \(q\le1/2\) is sufficient for ETP, and every parameter in (2) is TP at every \(t\ge (2/x)\log\varphi\), \(\varphi=(1+\sqrt5)/2\).

At fixed \(x,\rho\in(0,1]\), increasing \(y\) decreases \(F\) strictly for every \(t>0\): \(b_1\) decreases strictly, whereas \(b_2\), with \(z=\rho y^2/x\), has derivative
\[
 2t e^{-2yt}\left[e^{yt}-1+a_xa_z-(\rho y/x)a_x e^{-zt}\right]>0.
\]
Here \(e^{yt}-1>yt\) and \(a_x\le xt\). At fixed \(x,y\), increasing \(z\) increases \(F\) strictly. These comparisons do not assume any TP criterion beyond (2).

## 3. Analytic frontier and control of the entire positive axis

Take a fixed compact interval \(I=[1/3,5/12]\) for \(d\), take \(0\le e\le2\), and set
\[
 y=(1-xd)x^2,\qquad z=(1-ex^2)(1-xd)^2x^3,\qquad t=xs.
                                                               \tag{5}
\]
Here \(d,e\) are dimensionless defect parameters, not matrix entries. For \(x>0\) sufficiently small this is in (2).

**Global localization.** We show \(F>0\) for \(t\ge40x\), uniformly in \(d,e\) above. By the reverse exponential estimate and \(a_y\le yt\),
\[
 R_2\ge \rho\exp(-[2y+(x+z)/2]t).
\]
Since \(\rho=1-ex^2\), we have \(1-R_2\le 2x^2+3xt\) (use \(y\le x^2,z\le x^3,x\le1/3\)). Also \(R_1\le q e^{-xt}a_1/t\), so \(e^{xt}R_1^2\le (a_1/t)^2\). For \(0<t\le1\),
\[
1-a_1/t=t^{-1}\int_0^t(1-e^{-u})du\ge t/3.
\]
Consequently (4) gives \(F/a_x^4\ge t^2/9-2x^2-3xt>0\) for \(40x\le t\le1\). For \(t\ge1\), \(a_1/t\le1-e^{-1}\) and \(a_1/t\le 1/t\), whence (4) gives \(F/a_x^4\ge e^{-2}-2x^2-3x>0\) for small enough \(x\). In particular all these matrices are TP at \(t=1\).

**Scaled expansion.** The function
\[
 G(x,d,e,s)=\frac{F(x,(1-xd)x^2,(1-ex^2)(1-xd)^2x^3,xs)}{x^{10}s^4}
\]
extends analytically at \(x=s=0\). To see the factors, each \(a_u\) contains \(s\) after substituting \(t=xs\), each \(b_j\) contains \(s^2\), and their exact series at \(x=0\) start in orders 2,5,8, respectively. Their first two coefficients are
\[
\begin{aligned}
 b_0&=x^2s^2-x^3s^3+O(x^4),\\
 b_1&=x^5(ds^2+s^3/2)+x^6(-ds^3/2-s^4/6+s^3)+O(x^7),\\
 b_2&=x^8(es^2+s^3/2)+x^9(-2des^2-ds^3+s^3)+O(x^{10}).
\end{aligned}
\]
Consequently
\[
 G=(d+s/2)^2-e-s/2+xG_1+O(x^2),
\]
\[
G_1=-\frac{6d^2s-12de+5ds^2-18ds-6es+s^3-9s^2+6s}{6}.
\]
All Taylor statements are analytic and uniform, with derivatives, on the compact box \(d\in I,e\in[0,2],s\in[0,40]\). The displayed coefficients follow from the finite exponential Taylor expansion; the companion symbolic script checks them exactly.

For sufficiently small \(x>0\), \(G_{ss}>0\), \(G_e<0\), \(G_s(x,d,e,0)<0\), and \(G_s(x,d,e,40)>0\) throughout the box. These follow from the strict corresponding bounds at \(x=0\) and compactness. Thus the minimum in \(s\in[0,40]\) is unique and interior, with value strictly decreasing in \(e\). At \(x=0\) its value is \(d-1/4-e\); at \(e=0\) this is uniformly positive and at \(e=2\) negative. The implicit-function theorem (the Jacobian of \((G,G_s)\) in \((e,s)\) is invertible) gives an analytic threshold \(e_*(x,d)\) and critical point \(s_*(x,d)\), extending to \(x=0\), with
\[
 e_*(0,d)=d-1/4,\quad s_*(0,d)=1-2d.
\]
Uniform existence follows by compactness, and uniqueness glues the local analytic solutions. The actual expansions are
\[
 e_*=d-\tfrac14+x(4d^2+2d+1)/12+O(x^2),\quad
 s_*=1-2d-x(4d^2-20d+15)/6+O(x^2).
\]
For \(e<e_*\), \(G>0\) on the box and the global tail is positive, so ETP holds. For \(e=e_*\), exactly one positive \(t=xs_*\) has \(F=0\), of order two by \(G_{ss}>0\); all others are strictly positive. For \(e>e_*\) sufficiently close to the boundary, \(G(0)>0\) and \(G(40)>0\); strict convexity gives precisely two simple roots with a strictly negative interval between them. The strict Fekete criterion yields TP outside that closed interval and failure inside; no other failure exponents exist. At \(e=e_*\) all powers are TN by continuity from \(e<e_*\).

**Strict log cores on the patch.** At \(e=e_*\), the shifted contiguous order-three minor of \(D\) is
\[
 x^3-2xy+xy^2+(1-x^2)z
 =x^5\{d^2-(1-x^2)(1-xd)^2e\}>0
\]
since its normalized limit is \(d^2-d+1/4=(d-1/2)^2\), uniformly bounded away from zero on \(I\). The nonprincipal contiguous order-two determinants are \(x^2-y>0\) and \(y^2-xz>0\); the principal minors of \(D\) are positive by diagonal dominance. The strict contiguous-minor criterion therefore gives strictly TP \(D\) throughout a neighborhood of the patch. Every logarithmic core determinant is then positive by interval sums of the consecutive differences (see the companion strict-core obstruction). In particular the patch is wholly within the strict-core TP locus, not a degeneracy at its edge.

## 4. Functional transcendence of the frontier

We use Ax's proved functional version of Schanuel's conjecture, not the unproved number-field conjecture: for convergent power series \(w_1,\ldots,w_n\) in \(m\) complex variables, Q-linearly independent modulo constants,
\[
 \operatorname{trdeg}_{\mathbb C}\mathbb C(w_1,\ldots,w_n,e^{w_1},\ldots,e^{w_n})
 \ge n+\operatorname{rank}(\partial w_i/\partial p_j).
\]
See J. Ax, *On Schanuel's conjectures*, Ann. Math. 93 (1971), 252–268, [DOI](https://doi.org/10.2307/1970774); the formal multivariable formulation is also explicitly given as Theorem 2 in [Dongryul Kim's notes](https://web.stanford.edu/~dkim04/sags-2409/2024-12-11/). Work in the field of meromorphic germs at an interior point of the real-analytic graph, with holomorphic extensions furnished by the analytic IFT. Identities of germs extend on the connected real parameter rectangle by analyticity.

Let \(r_i\) be the four logs on the frontier, \(t=xs_*(x,d)>0\), \(v_i=e^{-r_it}\). Two exact algebraic relations follow from the double zero. With \(A=v_1,B=v_2,C=v_3\),
\[
 f=P(A,B,C)-v_4 D_3(A,B)=0,
\]
\[
\begin{aligned}
D_3&=1-2A^2+2A^2B-B^2,\\
P&=A^4-3A^2B+2A^2B^2+B^2-B^4\\
 &\quad+2AC(1-B+B^2-A^2)+(A^2-B)C^2.
\end{aligned}
\]
Here \(D_3\) is the principal order-three minor and is positive by Section 1. The derivative condition \(f_t=0\) differentiates in \(t\) holding \(r_i\) fixed, not along the boundary. Writing \(\mathcal L=r_1 A\partial_A+r_2 B\partial_B+r_3 C\partial_C\), eliminate \(v_4=P/D_3\) to obtain
\[
 Q:=D_3\mathcal L P-P\mathcal L D_3-r_4 PD_3=0.           \tag{6}
\]
This polynomial in \(A,B,C\) is not formally zero over the field generated by the \(r_i,t\). Its coefficient of \(C^2\), specialized to \(A=0\), is
\[
 -B[(r_2+2r_3-r_4)(1-B^2)+2r_2B^2],
\]
which cannot vanish identically because \(r_2>0\). Hence adjoining all four powered entries to any field containing \(r_i,t\) adds transcendence degree at most two.

Apply Ax to the **seven** functions
\[
 -r_2,\ -r_3,\ -r_4,\ -r_1t,\ -r_2t,\ -r_3t,\ -r_4t.
\]
Their Q-linear independence modulo constants follows even with complex coefficients. Any constant linear relation can be rewritten, using the linear transformation between \(r_i\) and \(1,x,y,z\), as
\[
 a+b x+c y+h z+t(k+l x+m y+n z)=0.
\]
As \(x\downarrow0\) with \(d\in(1/3,5/12)\), we have \(y/x^2\to1,\ z/x^3\to1,\ t/x\to1-2d\). First \(a=0\); dividing by \(x\) gives \(b+k(1-2d)=0\) for every \(d\), hence \(b=k=0\). Dividing by \(x^2\) then gives \(c=l=0\); by \(x^3\) gives \(h=m=0\); finally \(ntz=0\) gives \(n=0\). The transformation from the seven coefficients plus constant is invertible, so there is no nontrivial relation. The rank is two: \(r_2=1+x\) and \(r_3=3/2+2x+x^2-dx^3\) recover the two free variables \(x,d\) rationally for \(x>0\), with Jacobian determinant \(-x^3\ne0\).

Ax therefore gives transcendence degree at least nine for the field generated by these seven functions and their exponentials. Let
\[
 K=\mathbb C(r_2,r_3,r_4,e^{-r_2},e^{-r_3},e^{-r_4}).
\]
Adjoining \(t\) adds at most one to its transcendence degree; adjoining the powered entries then adds at most two by (6). The resulting field contains precisely the generators needed for Ax (and \(t\) is recoverable from \(-r_1t\)), so
\[
 9\le \operatorname{trdeg}_{\mathbb C}K+3\le 6+3=9.
\]
Thus all six generators of \(K\) are **algebraically independent over \(\mathbb C\)**. In particular no nonzero polynomial in the three logs and three ordinary entries vanishes on this frontier patch, even as a germ at an interior point. This also proves separately the transcendence of \(r_4\) over \(\mathbb C(r_2,r_3)=\mathbb C(x,d)\) and of \(e^{-r_4}\) over the other ordinary entries.

## 5. Nonsemialgebraicity

For \(x>0\) small and \(d\) interior to \(I\), the map \((x,d,e)\mapsto(r_2,r_3,r_4)\) is a local diffeomorphism: solve for \(x\) from \(r_2\), then \(d\) from \(y\), then \(e\) from \(z\). The entrywise exponential map is another diffeomorphism. The patch \(e=e_*(x,d)\) is therefore a genuine separating boundary in an open three-dimensional TP region, in either coordinate system, and also the boundary of the all-powers-TN locus there. 

Suppose finitely many polynomial sign conditions in the six mixed coordinates characterized ETP relative to TP (or characterized all-powers TN). Discard identically zero polynomials. At a boundary point where none of the remaining polynomials vanishes, all signs are constant on a neighborhood by continuity; membership would be constant in that neighborhood, contrary to Section 3. Hence the product of those nonzero polynomials vanishes along the entire patch. This contradicts the algebraic independence just established. In particular the loci in log coordinates and in entry coordinates are not semialgebraic. The proof permits strict/non-strict inequalities, equalities, disjunctions and arbitrary real coefficients; by Tarski–Seidenberg it also excludes quantified polynomial formulations with finitely many purely algebraic auxiliary real variables in either coordinate system (or in the six mixed coordinates, by elimination).

The result does not contradict Proposition 11.8's exponential critical-point test. It explains why elimination into finite polynomial sign conditions cannot succeed even on the strongest strict-log-core subregion. It is unconditional, relying only on Ax's established functional theorem, elementary matrix identities, and analytic compactness. It does not settle whether a more explicit nonpolynomial transcendental criterion is available globally.

## Review checklist

- Reconstruct both condensation steps and the uniform large-\(s\) estimate (essential; a local expansion alone would not prove a global ETP boundary).
- Check uniform strictness of the difference minors and the real analytic IFT.
- Check the second algebraic relation after eliminating \(v_4\); the coefficient test proves it nonzero over the entire germ field.
- Check Ax's precise independence modulo constants and Jacobian rank; verify the six-generator transcendence degree argument.
- Verify source scope and current external novelty. No review count or verified-original increment is asserted.
