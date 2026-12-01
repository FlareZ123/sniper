# Central-tight tripartite nonvanishing: all defects through 1000 and effective fixed-defect finiteness

Agent 17, 1 December 2026. **Analytic and exact-computational partial theorem** for Sikora's Question 9.1; not a solution of all tripartite cases or Conjecture 7.5.

## Source and statement

Witold Sikora, [An Alon–Tarsi Analogue Of Ohba's Theorem](https://arxiv.org/abs/2611.37757), Corollary 8.6(b), Question 9.1 (27 Nov 2026; indexed text pp.18–20 accessed 1 Dec). The source's remaining complete-tripartite case asks for the nonzero central coefficient of
\[
(u-v)^A(u-w)^B(v-w)^C,\qquad
A=xy+1,\ B=xz+1,\ C=yz+1,
\]
where the actual part sizes are x+1,y+1,z+1, the total e=A+B+C is 3D, there are no twins, and D<min(A+B,A+C,B+C). Theorem 8.8 already handles equal part sizes; we can restrict to x<y<z. If x=0, A=B=1 and D<2 forces C=1, impossible for distinct nonnegative x,y,z. Thus x>=1. Sort A<B<C and put s=A+B, r=s-D, delta=B-A=x(z-y). Then r>=1, C=2s-3r, and C>=s/2 implies s>=2r. The smallest-degree central-tight deficit is exactly r. Question 9.1 remains explicitly open in the source; the author checks part sizes at most 60 by modular arithmetic.

**Theorem.** For every central-tight complete-tripartite vector with r<=1000, the central coefficient is nonzero. There is no upper bound on the part sizes in this assertion. More generally, for any fixed positive r, every possible counterexample lies in an effectively finite set. Every possible counterexample of any defect satisfies either
1. x<=8r and the explicit short integer interval for t in (8) below, or
2. r=1+3h^2, h a positive integer, and (y,z)=(4x-3h,4x+3h).

The second family is rigorously excluded for r<=1000 by exact polynomial sign certificates. The first is excluded in that range by 257100 finite modular computations.

## 1. Hahn polynomial reduction, self-contained

Expanding first in u, the central coefficient is, up to a common sign,
\[
S_r(A)=\sum_{i=0}^r(-1)^i\binom Ai\binom{s-A}{r-i}\binom C{D-i}.
\tag{1}
\]
Set alpha=s-2r>=0, so C=2alpha+r and D=alpha+r. As a polynomial of A of degree at most r, (1) is orthogonal to all polynomials of degree <r for the positive symmetric weight
\[
W(A)=\binom{\alpha+A}{A}\binom{\alpha+s-A}{s-A},\quad A=0,\ldots,s.
\]
To see this, multiply each summand by W(A) and set A=i+j. Cancelling factorials leaves, apart from the sign, the factor
\[
\frac{C!}{\alpha!^2 i!(r-i)!}
\binom{\alpha+i+j}{j}\binom{\alpha+s-i-j}{s-r-j},
\quad 0\le j\le s-r.
\]
For any polynomial f of degree ell<r, the inner sum of f(i+j) against the last two binomials is polynomial in i of degree at most ell. Indeed the falling-factorial moment of j of order k is
\[
(\alpha+i+1)^{\overline k}\binom{2\alpha+s+1}{s-r-k},
\]
by differentiation of the generating function (1-t)^(-alpha-i-1) and multiplication by (1-t)^(-alpha-r+i-1). The claim follows by expanding f(i+j) in powers of i and falling factorials of j. The outer r-th alternating binomial difference vanishes. At A=0, (1) is positive, so orthogonality also proves degree exactly r.

Let P_j(delta) be the unique monic degree-j orthogonal polynomial in delta=s-2A for this weight, with the same fixed s,alpha for every j. Then S_r is a nonzero constant times P_r. Weight symmetry gives P_0=1,P_1=delta and
\[
P_{j+1}=\delta P_j-\beta_jP_{j-1},\qquad
\beta_j=\frac{j(j+2\alpha)(s-j+1)(j+2\alpha+s+1)}
{(2j+2\alpha-1)(2j+2\alpha+1)}.
\tag{2}
\]
For completeness, derive the coefficient rather than assume any Hahn normalization. The difference operator in A with upward rate (A+alpha+1)(s-A) and downward rate A(s-A+alpha+1), subtracting the corresponding diagonal terms, is self-adjoint by the ratio of successive weights. It preserves degree and on delta^j has leading coefficient -lambda_j, lambda_j=j(j+2alpha+1). In delta its action is
\[
Lf=\frac{V-\delta^2}{4}(f(\delta+2)+f(\delta-2)-2f(\delta))
+\frac{(\alpha+1)\delta}{2}(f(\delta-2)-f(\delta+2)),
\quad V=s(s+2\alpha+2).
\]
Its delta^(j-2) coefficient on delta^j is
\[
c_j=2V\binom j2-8\binom j4-8(\alpha+1)\binom j3.
\]
Self-adjointness and degree preservation show LP_j=-lambda_j P_j. Hence the coefficient u_j of delta^(j-2) in P_j is -c_j/[2(2j+2alpha-1)] (u_1=0). Orthogonality and symmetry imply the three-term recurrence; beta_j=u_j-u_(j+1) simplifies to (2). This also agrees with the classical symmetric Hahn recurrence, [DLMF 18.22.2–3](https://dlmf.nist.gov/18.22).

For integer arithmetic let l_j=2j+2alpha+1, n_j=j(j+2alpha)(s-j+1)(j+2alpha+s+1), and
\[
Q_0=1,\quad Q_1=\delta l_0,\quad Q_{j+1}=\delta l_j Q_j-n_j Q_{j-1}.
\tag{3}
\]
Then Q_j=P_j prod_(i=0)^(j-1) l_i; all l_i>0. Thus the original coefficient vanishes iff Q_r=0. No divisions, factorials, or floating point are needed for testing (3).

## 2. A root bound for all defects

If s>=4r, then alpha>=s/2. For 1<=j<r,
\[
\frac{j+2\alpha}{2j+2\alpha-1}\le1,\qquad
\frac{j+2\alpha+s+1}{2j+2\alpha+1}\le2,\qquad
\beta_j\le2js\le2rs.
\]
P_r is the characteristic polynomial of the symmetric r-by-r tridiagonal matrix with zero diagonal and off-diagonal entries sqrt(beta_j), by expansion along the last row. The largest absolute eigenvalue is at most the maximum absolute row sum, hence at most 2 sqrt(2rs). If s<4r, the original delta obeys delta<=s, giving delta^2<4rs. Therefore every possible zero of the original central coefficient satisfies
\[
\delta^2\le 8rs.
\tag{4}
\]

Write T=y+z, d=z-y>0. The defining equation for r gives
\[
yz=2x(y+z)+3-3r,\qquad
T(T-8x)=d^2-12(r-1).
\tag{5}
\]
By (4),
\[
d^2\le 8r(T/x+2/x^2).
\tag{6}
\]
Since T>=2x, if T<8x, then
\(8x-T\le12(r-1)/T\le6(r-1)/x\).
If T>=8x, then
\(T-8x\le d^2/T\le8r/x+8r/x^3\).
Thus for t=T-8x,
\[
-6(r-1)/x\le t\le8r/x+8r/x^3.
\tag{8}
\]
For x>=8r+1 both endpoint magnitudes are strictly below 1. Therefore t=0, T=8x and d^2=12(r-1). The parity condition on y,z makes d even, d=6h for some h>=1, r=1+3h^2. The exceptional family is exactly y=4x-3h,z=4x+3h. These arguments use no asymptotic approximation.

## 3. Effective finiteness for arbitrary fixed defect

For fixed r, all nonexceptional candidate triples are finite: enumerate 1<=x<=8r, integral t in (8), and use d^2=(8x+t)t+12(r-1), its positive integer square root if one exists, and y=(8x+t-d)/2,z=(8x+t+d)/2. Require x<y<z and integral y,z, s>=2r, (4). This enumeration also includes all exceptional triples with x<=8r.

For r=1+3h^2, along the exceptional family s=8x^2+2, delta=6hx. For fixed r, beta_j/s tends to 3j/2 as s tends to infinity by (2). Recurrence (2), after scaling P_j(sqrt(s) z)/s^(j/2), tends coefficientwise to the monic Hermite recurrence H_(j+1)(z)=zH_j(z)-(3j/2)H_(j-1)(z). Thus along the exceptional family,
\[
\lim_{x\to\infty}s^{-r/2}P_r(\delta)=(3/2)^{r/2}He_r(\sqrt3\,h),
\]
where He denotes probabilists' Hermite polynomials. Schur's classical irreducibility theorem states that He_(2k) and He_(2k+1)/z are irreducible over Q (see Schur 1929/1931 and the discussion of his normalized Hermite polynomials in [Quasi-invariant Hermite Polynomials and Lassalle–Nekrasov Correspondence](https://link.springer.com/article/10.1007/s00220-021-04036-8), Remark 1). In the alternative physicists' normalization one substitutes sqrt(3/2)h instead; its degree over Q is again at most two. Here r>=4; the applicable irreducible polynomial has degree at least four. Hence this limit is nonzero. Consequently the exceptional specialization Q_r is not the zero polynomial in x. It has integer coefficients by (3), and its finitely many integer roots are effectively bounded using a standard polynomial root bound. Together with (8), this gives an effective finite test for any fixed defect. Schur is used only for the all-defect finiteness conclusion, not the exact certificate for r<=1000.

## 4. Exact coverage through defect 1000

The [finite census](../sims/finite_defect_agent17.cpp) enumerates x<=8r, all integral t in a safe integer superset of (8), positive exact integer square roots and parity, strict sorted part parameters, s>=2r, and (4). It uses (3) modulo 1000000007 (with a second modulus only if needed). Every enumerated Q_r was nonzero modulo the first modulus. Run:
    g++ -O3 -std=c++17 finite_defect_agent17.cpp -o /tmp/finite_defect
    /tmp/finite_defect 1000

Output: PASS R=1000 finite=257100 second=0 maxz=31190. These finite checks alone do not prove the unbounded exceptional family.

For the latter set X=x^2 and L=(8r+1)^2. Write E_j(X)=Q_j(x)/x^(j mod 2), with s=8X+2, delta=6hx. Define l_j,n_j as in (3) after substitution. Then
\[
E_0=1,\ E_1=6h\,l_0,\quad
E_{j+1}=6h\,l_j X^{j\bmod2}E_j-n_j E_{j-1}.
\tag{9}
\]
The [exact exceptional-family certificate](../sims/exceptional_defect_agent17.py) computes the coefficient list of E_r(L+Y) by (9) in integer arithmetic, with no numerical root approximation. For each h=1..18 (all r=1+3h^2<=1000), the nonzero coefficients have exactly one common sign and the constant is nonzero. Thus E_r(X) never vanishes for X>=L. The signs in order are
    - - + + - - - + + - - - - - + + + +
and degrees are floor(3r/2). Local run PASS for all eighteen. This proves nonvanishing for every r<=1000 with no upper bound on x,y,z. The finite code contains an asserted parameter cap R<=10000 to make signed 64-bit arithmetic safe; delta^2 comparisons use 128-bit integers, and square roots are corrected by exact integer comparisons. Polynomial sign calculation uses arbitrary precision integers. No probabilistic verification is required.

## Remaining work and provenance

The exact source pages defining the residual central-tight problem and multiplicities were available via indexed text:
- [Corollary 8.6](https://borowiecki.dev/pdf/2611.37757#page=18);
- [author's finite census and Example 8.7](https://borowiecki.dev/pdf/2611.37757#page=19);
- [Theorem 8.8 conclusion and Question 9.1](https://borowiecki.dev/pdf/2611.37757#page=20).

The direct PDF and HTML retrieval did not succeed in this invocation; we do not claim a full-paper review. The independently reconstructed polynomial proof is self-contained except for the separately identified Schur irreducibility theorem in Section 3. The unrestricted r>1000 case and the four-or-more-part problem remain open. No original-solution count increment. Scoped priority search on 1 Dec found no matching Hahn-defect reduction; independent review and external priority remain pending.
