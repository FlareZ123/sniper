# Semidefinite finite free anticommutator: complete rank-at-most-two theorem

## Scope and theorem

Eriksson, AIRR v1 (2026-12-05), Conjecture 7.1 ([public author TeX v1.0.2](https://github.com/lluiseriksson/finite-free-anticommutator-chasm/blob/v1.0.2/paper/main.tex), exact blob cea9863fe1e12c2b522733c330b3e87425e9fe6e, label conj:psd) asks whether the Haar expected characteristic polynomial of AUBU*+UBU*A is real-rooted for d≥4 whenever A is positive semidefinite, B arbitrary real symmetric, for both Haar U(d) and O(d). The paper proves rank-one universality and dimensions 2,3.

**Theorem (A135).** For every dimension d and either Haar group, if at least one of the two self-adjoint inputs is semidefinite and at least one has rank at most two, the expected anticommutator characteristic polynomial is real-rooted. The semidefinite input need not be the low-rank input. Here O requires real symmetric inputs. More precisely, if one matrix has rank exactly two with nonzero eigenvalues b,c, and the other has d≥4 distinct eigenvalues, then the nontrivial quartic has two simple positive and two simple negative roots whenever bc>0, or when bc<0 and the other matrix is semidefinite. The remaining d−4 roots are zero. General equality/degeneracy cases follow by continuity.

This extends the source's rank-one theorem to rank two, including arbitrary indefinite full-rank input paired with a semidefinite rank-two input. It is not a complete solution of Conjecture 7.1; the case where both ranks exceed two remains open. The proof uses the source's exact degree 1,2,3 coefficients, a new all-d fourth-coefficient formula for rank-two input, and sharp moment inequalities.

## 1. Exact rank-two quartic

By exchanging A and B (Haar invariance) arrange B=diag(b,c,0,...,0). Put s=b+c, p=bc. For d≥4 let
\[
 \mu=d^{-1}\sum_i a_i,\quad u_i=a_i-\mu,\quad
 v=\sum_i u_i^2,\quad w=\sum_i u_i^3,\quad q=\sum_i u_i^4.
\]
Use the group-dependent integers K=d for U and K=d+1 for O, D=K+1, and define
\[
 g=v/D,\qquad a=2\mu,\qquad L=\frac{4D-2d}{d(d-1)},\qquad
 h=a^2+(2-L)g,\qquad C=\frac{2((d-2)\mu v-w)}{(d-1)D}.
\]
The averaged polynomial is x^(d-4) times
\[
 Q(x)=x^4-asx^3+(hp-gs^2)x^2+Cpsx+Ep^2,\quad
 E=\frac{(d^2-3d+3)v^2-d(d-1)q}{d(d-1)KD}.
\tag{1}
\]
Indeed each realization has rank at most four. The source's universal coefficients are e1=2 e1(A)e1(B)/d, e2=4 e2(A)e2(B)/binom(d,2)-c2 V_A V_B, e3=8 e3(A)e3(B)/binom(d,3)-c3 W_A W_B, where c2=1/[d(d−1)D], c3=2c2/(d−2), V_A=dv, W_A=d((d−2)μv−w), V_B=(d−1)s²−2dp, W_B=(d−2)sp. Substitution gives (1) through e3.

For e4 let V be the Haar d by 2 orthonormal frame of the two eigenvectors of UBU*, and T=diag(b,c). The anticommutator is
\[
 [V,AV]\begin{pmatrix}0&T\\T&0\end{pmatrix}[V,AV]^*.
\]
Sylvester's determinant identity (or the Cauchy-Binet formula) gives its fourth elementary coefficient as \(p^2\det G\), where G is the Gram matrix of [V,AV]. Equivalently
\[
 \det G=\det(V^*A(I-VV^*)AV)\ge0.
\tag{2}
\]
This holds also when G is singular. Therefore E=expected det G is a symmetric, homogeneous, shift-invariant polynomial of degree four in the a_i. Shift invariance follows directly from (2). Restricting to the centered hyperplane, the fundamental theorem of symmetric polynomials implies E is a linear combination of v² and q: the degree-four symmetric polynomials modulo e1=0 are spanned by e2² and e4, equivalently v² and q.

For A a projection of rank r, equation (2) is det(S-S²), S=V*AV. In particular E=0 for r=1. For 2≤r≤d−2, its two eigenvalues u'_1,u'_2 are the squared principal cosines of Haar projection pairs, with Jacobi density proportional to
\[
 |u'_1-u'_2|^{2\gamma}\prod_i(u'_i)^{\gamma(r-1)-1}(1-u'_i)^{\gamma(d-r-1)-1},
\]
where γ=1 for U and γ=1/2 for O. The ordinary Selberg integral ratio for multiplying by \(\prod_i u'_i(1-u'_i)\) gives
\[
 E(P_r)=
 \frac{\gamma^2r(r-1)(d-r)(d-r-1)}
 {d(d-1)(\gamma(d-1)+1)(\gamma d+1)}
 =\frac{r(r-1)(d-r)(d-r-1)}{d(d-1)KD}.
\tag{3}
\]
For explicit verification, the two-variable Selberg integral with exponents A−1,B−1 and Vandermonde exponent 2γ has product formula
\(\prod_{j=0}^1\Gamma(A+j\gamma)\Gamma(B+j\gamma)\Gamma(1+(j+1)\gamma)/[\Gamma(A+B+(1+j)\gamma)\Gamma(1+\gamma)]\).
Take the ratio after A,B each increase by one, and use Γ(t+1)=tΓ(t). Here A=γ(r−1), B=γ(d−r−1). The resulting denominator is the product over j of \((A+B+(1+j)\gamma)(A+B+(1+j)\gamma+1)\). This yields (3). These are the classical Jacobi projection density and Selberg integral, independent of the new Pfaffian proof of OP7.2.

For a rank-r projection, writing z=r(d−r), the centered moments are v=z/d and q=z(d²−3z)/d³. Thus
\[
 (d^2-3d+3)v^2-d(d-1)q=z(z-d+1)=r(r-1)(d-r)(d-r-1).
\]
The expression vanishes at r=1 and is positive at r=2 (d≥4). Since v²,q at ranks 1 and 2 have different ratios, the two evaluations uniquely determine the two linear-combination coefficients. Formula (3) at r=2 now proves the stated E in (1).

If A has distinct eigenvalues, v>0 and E>0: choose an explicit 2-frame with columns (e1+e2)/sqrt2 and (e3+e4)/sqrt2 in an eigenbasis of A. The two orthogonal projected images (I−VV*)AV have disjoint support and nonzero norms. This gives positive det G at that frame, hence positive expectation by continuity and full Haar support. We may assume distinct a_i for strict sign tests; general A follows by approximation, preserving semidefiniteness when required, since monic fixed-degree real-rootedness is closed. Rank at most one is the source theorem, and scalar A is trivial. Negative semidefinite cases follow by replacing A or B with its negative, which reflects roots.

## 2. Dimensionless form and two sharp moment bounds

For v>0 divide x by sqrt g and Q by g² (b,c unchanged). In the rest of the proof use dimensionless x, and set
\[
 M=\mu/\sqrt g,\quad \rho=w/(v\sqrt g),\quad
 a=2M,\quad \theta=\frac{a+2\rho}{d-1},\quad
 \eta=E/g^2,\quad H=1-\eta,\quad
 k=\frac{d-2}{d-1}.
\]
Then the quartic is
\[
 Q(x)=x^4-asx^3+\bigl[(a^2+2-L)p-s^2\bigr]x^2
       +(a-\theta)psx+\eta p^2.
\tag{4}
\]
In particular eta≥0 by (2).

Pearson's moment inequality in this finite equal-weight setting is
\[
 q\ge v^2/d+w^2/v.
\tag{5}
\]
It follows from nonnegativity of \(\sum_i(u_i^2-v/d-(w/v)u_i)^2\); expand using \(\sum u_i=0,\sum u_i^2=v,\sum u_i^3=w\). Formula (1) then gives
\[
 H\ge H_0+\rho^2/K,\qquad
 H_0=1-\frac{D(d-2)^2}{d(d-1)K}.
\tag{6}
\]

The sharp finite centered skewness inequality is
\[
 \frac{w^2}{v^3}\le\frac{(d-2)^2}{d(d-1)},
 \qquad
 \rho^2\le\frac{D(d-2)^2}{d(d-1)} .
\tag{7}
\]
For completeness, scale v=1. Maximize the absolute cubic sum on the compact set \(\sum u_i=0,\sum u_i^2=1\). The constraint gradients are independent, so each extremizing coordinate satisfies the same quadratic Lagrange-multiplier equation \(3u_i^2=\lambda+2\mu' u_i\). There are exactly two distinct values (one would contradict the constraints), of multiplicities j,d−j. They are \(+\sqrt{(d-j)/(dj)}\) and \(-\sqrt{j/(d(d-j))}\), giving cubic sum \((d-2j)/\sqrt{dj(d-j)}\). Its square is largest at j=1,d−1, because \(j(d-j)\ge d-1\). This proves (7); equality requires a two-valued spectrum with one singleton. In particular (7) is strict for d≥4 distinct a_i.

## 3. Low-rank input semidefinite, arbitrary other input

We first prove the case b=c=1, with no restriction on the signs or mean of the other input. Equation (4) becomes
\[
 Q(x)=(x^2-ax-1)^2-Lx^2-2\theta x-H.
\tag{8}
\]
Let x_-<0<x_+ be the two roots of \(x^2-ax-k=0\). At either such x,
\[
 Q(x)=(k-1)^2+\frac{2k}{d-1}-H
      -\left(L+\frac2{d-1}\right)x^2-\frac{4\rho}{d-1}x .
\]
Use (6) and maximize this concave quadratic in x, obtaining
\[
 Q(x_\pm)\le C_0+
 \left(\frac{4}{(d-1)^2(L+2/(d-1))}-\frac1K\right)\rho^2 ,
 \quad C_0=\frac{2d-3}{(d-1)^2}-H_0 .
\tag{9}
\]
All constants are explicit. For U the right-hand side equals
\[
 -\frac{(d-2)^2}{d^2(d-1)^2}
 +\frac{\rho^2}{d(d-1)(d+1)}\le0
\]
by (7), with strict inequality for distinct spectra. For O it equals
\[
 -\frac{2(d-2)^2}{d(d-1)^2(d+1)}
 +\frac{2\rho^2}{(d-1)(d+1)(d+2)}\le0
\]
again strictly for distinct spectra. These algebraic reductions use \(L+2/(d-1)=4D/[d(d-1)]\).

For distinct a_i, Q(0)=eta>0 and Q tends to positive infinity at both ends. The signs in (9) give two separate negative roots and two separate positive roots, hence four simple real roots. This already proves rank-two projection universality even for indefinite full-rank A.

Now suppose b,c have the same nonzero sign. Reflect B if necessary so b,c>0. Put \(t=p/s^2\in(0,1/4]\) and rescale x=sz. The rescaled quartic is
\[
 R_t(z)=z^4-az^3+\bigl[(a^2+2-L)t-1\bigr]z^2
 +(a-\theta)tz+\eta t^2.
\tag{10}
\]
For fixed z, R_t is a convex quadratic in t since eta≥0. At t=1/4, \(R_{1/4}(z)=Q_{\{b=c=1\}}(2z)/16\); at t=0, \(R_0(z)=z^2(z^2-az-1)\). Choose \(z_\pm=x_\pm/2\) from the preceding proof. Since 0<k<1, both x_\pm, and therefore z_\pm, lie strictly between the two roots of \(z^2-az-1=0\). They are nonzero and of opposite signs. Hence R_0(z_\pm)<0, R_{1/4}(z_\pm)<0 for distinct a_i by (9). Convexity yields R_t(z_\pm)<0 for every t in [0,1/4]. Since R_t(0)=eta t²>0 and its two tails are positive, the four real roots follow exactly as before. This completes the low-rank semidefinite case for arbitrary other input.

## 4. Low-rank input indefinite, other input semidefinite

Suppose p<0, and assume A PSD by reflection. Its nonnegative eigenvalues imply M≥0 and \(0\le\theta\le a\). Here is a direct proof. First
\[
 \mu+w/v=\frac{\sum_i a_i(a_i-\mu)^2}{v}\ge0,
\]
so theta≥0. For the upper bound, \(w\le(d-2)\mu v\). To see this, \(W_3(A)=(d-2)e_1(A)e_2(A)-3d e_3(A)\ge0\), by the normalized elementary-symmetric Newton inequalities \(E_1E_2\ge E_3\) for nonnegative spectra (or directly by Maclaurin, including zero cases), where \(E_j=e_j/\binom dj\). The identity for W_3 from Section 1 gives the bound on w. Therefore \(a-\theta\ge0\).

A stronger inequality follows by Cauchy-Schwarz with nonnegative weights a_i:
\[
 v^2=\left(\sum_i a_i(a_i-\mu)\right)^2
 \le (d\mu)\sum_i a_i(a_i-\mu)^2 .
\]
If v>0, μ>0. Divide to get \(\mu(\mu+w/v)\ge v/d\), and hence
\[
 a\theta=\frac{4M(M+\rho)}{d-1}\ge\frac{4D}{d(d-1)}.
\tag{11}
\]

Rescale (4) by x=sqrt(-p)y, set t=s/sqrt(-p), and divide by p². The resulting monic polynomial is
\[
 R(y)=y^4-at y^3-\bigl[a^2+2-L+t^2\bigr]y^2
 -(a-\theta)t y+\eta .
\]
At y=±1, completion of the square in t gives
\[
 R(\pm1)\le L-H-a\theta+\theta^2/4
 \le L-H_0-\frac{3D}{d(d-1)}<0 .
\tag{12}
\]
The second inequality uses (6), \(0\le\theta\le a\), and (11). The strict last gap for U is
\[
 L-H_0-\frac{3D}{d(d-1)}
 =-\frac{(d+1)(3d-4)}{d^2(d-1)}<0,
\]
and for O it is
\[
 -\frac{3d^2+2d-10}{d(d-1)(d+1)}<0 .
\]
Since R(0)=eta>0 for distinct a_i and R tends to positive infinity at both ends, four simple real roots follow. Degenerate cases were handled by continuity in Section 1. This completes the theorem for either placement of semidefiniteness and low rank.

## 5. Reproduction and limits

The analytic proof is all-dimensional. Twelve exact integer algebra lemmas in [AnticommutatorRankTwo135.lean](../sims/AnticommutatorRankTwo135.lean) pass Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true, only standard axioms. The analytic moment optimization, Selberg and root argument are not formalized.

[rank_two_check.py](../sims/rank_two_check.py) independently evaluates the coefficient formula (1) against projection-rank interpolation of the exact full polynomials. Run from sims:
\[
 \texttt{python rank_two_check.py --max-d 10 --cases 40}.
\]
With fixed seed 135, 560 exact polynomial matches across dimensions 4–10 and both groups; 483 pairs in the theorem satisfy exact Sturm real-root counts, and 77 both-indefinite coefficient-only checks. This is a supporting reproducibility test, not the proof.

The result materially advances Conjecture 7.1 by handling all low-rank cases with min(rank A,rank B)≤2, but is not a complete original solution. Independent mathematical and scoped priority reviews remain pending. A next target is rank-three low-rank input, where the residual polynomial has degree six and the same two-column coefficient structure remains available.
