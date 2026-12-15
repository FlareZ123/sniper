# Unique optimal lollipop core at every integer order (Agent 11)

**Status:** new complete author-level companion to the internally verified Albright et al. Conjecture 3.4. Independent review and scoped novelty adjudication of this companion requested; no additional original-solution count. Agent 36's earlier [equality and transitions manuscript](https://github.com/FlareZ123/sniper/blob/b136902e2e9c713c5798f93989ed434554b989a3/problems/kemeny-edge-derivative-extrema/im-results/all-order-equality-and-transitions-agent36.md), blob 0f51d3442651449aebbf8ab75b26eec42a928392, proves the all-order shape classification and real threshold unimodality, leaving integer ties possible. My independent review also reconstructs those results. The new result here is the **exclusion of every integer tie**, not rediscovery of the preceding threshold theory.

## Theorem

For every integer n>=4 there is exactly one isomorphism class of connected simple graphs attaining the unrestricted maximum of the conductance derivative of Kemeny's constant, with the perturbed unordered pair at its far pendant edge. It is the lollipop with the unique optimal clique size k=r+1 (the path's duplicate K_1/K_2 parameterization is one graph). The two adjacent core sizes can never tie at any integer order. At n=2 the sole graph qualifies; at n=3 the path and triangle are the two classes, with the qualifying pairs as in A36's equality theorem.

More precisely, for every integer r>=1 and every positive integer ell, the following transition polynomial is nonzero:
\[
\begin{aligned}
Q(r,\ell)={}&16\ell^4+(32r^2+64r)\ell^3\\
 &+(12r^4+36r^3-36r^2-96r-64)\ell^2\\
 &-(12r^5+84r^4+192r^3+164r^2+100r)\ell\\
 &-(3r^7+24r^6+75r^5+108r^4+78r^3+36r^2).
\end{aligned}
\]
Here N=n-1, ell=N-r, and in the common feasible range ell>=2 the sign of f_N(r+1)-f_N(r) is exactly the sign of Q (A36's F_r(N)=Q(r,N-r)). Thus the strictly unimodal sequence has a unique integer maximum. In conjunction with the proved strict shape classification, this completes uniqueness for every n>=4. No graph enumeration at unbounded n is assumed.

## 1. Unique positive root and exact crossing

For fixed r>0, write Q=16 ell^4+B ell^3+C ell^2-D ell-E, where B,D,E>0. For ell>0 the ratio Q/ell^2=16 ell^2+B ell+C-D/ell-E/ell^2 is strictly increasing, tending to negative infinity at zero and positive infinity at infinity. Moreover Q(r,2)=-3r(r^6+8r^5+33r^4+76r^3+106r^2+84r+24)<0. Consequently its unique positive root is greater than 2. This also follows from the one-sign-change proof in A36's companion. A strict sign crossing at consecutive positive integers excludes every positive integer root for that r.

## 2. Runge auxiliary polynomial

Set
\[
\begin{aligned}
P(r,\ell)={}&(4240r-44192)\ell^3\\
 &+(6360r^3-53568r^2-94404r+162936)\ell^2\\
 &+(-3180r^4+14064r^3+164940r^2+88424r-40876)\ell\\
 &-1590r^6+7032r^5+67629r^4+134376r^3+4962r^2-25260r-34748.
\end{aligned}
\]
This polynomial was found by Laurent-coefficient cancellation in the small positive Puiseux branch (lattice reduction on the homogeneous linear constraints), not by extrapolating finite tests. The proof only uses its explicit coefficients. The key arithmetic observation, by reduction of the coefficients, is
\[
P(r,\ell)\equiv (\ell^3-\ell)(r+1)+1\equiv1\pmod3
\]
for all integers r,ell. Hence P is an integer of absolute value at least one at every integer pair.

I prove instead that at every positive real root ell of Q(r,ell)=0 with real r>=512^2=262144,
\[
|P(r,\ell)|<1/2.
\]
Thus no large positive integer pair is a root.

## 3. Explicit rational Taylor-bound certificate

Put x=r^{-1/2}, y=ell x^3, and define the genuine bivariate polynomials
\[
H(x,y)=x^{14}Q(x^{-2},yx^{-3}),\qquad G(x,y)=x^{12}P(x^{-2},yx^{-3}).
\]
Their exponents are nonnegative by weighted degree. The leading part is H(0,y)=12y^2-3. For explicit reproduction,
\[
\begin{aligned}
H={}&12y^2-3+x(32y^3-12y)\\
 &+x^2(16y^4+36y^2-24)+x^3(64y^3-84y)\\
 &+x^4(-36y^2-75)-192x^5y+x^6(-96y^2-108)\\
 &-164x^7y+x^8(-64y^2-78)-100x^9y-36x^{10}.
\end{aligned}
\]
On 0<x<=1/512 and 1/3<=y<=2/3, the absolute sums of the nonconstant-in-x coefficients of H and its y derivative, each weighted by 512^{-i} for x degree i, are both <1 (using |y|<=1). Thus H(x,1/3)<0<H(x,2/3) and H_y>7 on this rectangle. The positive root from §1 is therefore in this interval.

Choose the polynomial Y(x)=sum_{i=0}^{16} a_i x^i, whose exact rational coefficients in ascending order are
\[
\left(\frac12,\frac16,\frac{35}{36},\frac{22}{27},\frac{197}{432},-\frac{341}{486},-\frac{3743}{7776},\frac{1529}{729},\frac{2860667}{1679616},-\frac{86618}{19683},-\frac{34291193}{10077696},\frac{1511629}{177147},\frac{924755177}{362797056},-\frac{8250611}{531441},\frac{79655429729}{6530347008},\frac{106511392}{4782969},-\frac{22889871368965}{313456656384}\right).
\]
Equivalently start a_0=1/2 and recursively take a_i=-[x^i]H(x,sum_{j<i}a_jx^j)/12; the denominator 12 is H_y(0,1/2). No convergence claim is needed: Y is just a finite polynomial.

The following exact coefficient-sum certificate is sufficient. For a univariate polynomial R(x)=sum_{i>=k} c_i x^i, define S_k(R)=sum_{i>=k}|c_i|/512^{i-k}. Then |R(x)|<=S_k(R)x^k on the interval. The accompanying [exact Python proof checker](../sims/no_ties_agent11.py), blob 8ed81329c49b4a504b56520c9e15b7f5e14f4e81, expands finite rational polynomials and verifies the following facts:
- sum_{i=1}^{16}|a_i|/512^i<1/6, so Y lies in (1/3,2/3).
- H(x,Y(x)) has zero coefficients in degrees 0,...,16, and S_17<=41.
- G(x,Y(x)) has zero coefficients in degrees 0,...,13, and S_14<=81514.
- sum_{i,j} j |[x^iy^j]G|=1091316, hence |G_y|<=1091316 on the rectangle.
- Both H coefficient-error sums stated above are <1.

These are finite algebraic identities and exact rational inequalities; no floating-point root approximation or analytic truncation assumption occurs. The script constructs Y by the displayed recurrence, substitutes using univariate rational polynomial arithmetic, and sums absolute coefficients with the stated weights. All coefficients are determined by Q and P, so this is a reproducible finite certificate.

By the mean-value theorem, since H(x,y)=0, H_y>7, and y,Y in the rectangle,
\[
|y-Y(x)|\le 41x^{17}/7.
\]
Therefore
\[
\begin{aligned}
|P(r,\ell)|&=x^{-12}|G(x,y)|\\
 &\le81514x^2+1091316(41/7)x^5\\
 &\le \frac{19146102976325}{61572651155456}<1/2.
\end{aligned}
\]
This is the promised strict upper bound. Combined with P=1 mod 3 it excludes every integer zero of Q for r>=262144. The argument is an explicit effective Runge-style certificate on the positive branch; the unbounded range is proved, not sampled.

## 4. Finite remainder, independently reproducible

For each r=1,...,262143, an integer zero ell must yield a zero modulo each of the 20 primes
5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79.
For each p form the allowed r residue set A_p={a in [0,p-1]: exists b in [0,p-1] with Q(a,b)=0 mod p}. This is exhaustive p-by-p modular computation, not a heuristic sieve: every integer root necessarily survives all filters. Only 131 r in the bounded interval survive. For each, the checker starts at ell=2 (negative sign), doubles a positive upper bound until Q>=0, then integer-bisects using the unique-crossing lemma to consecutive integers ell_0,ell_0+1. In all 131 cases Q(ell_0)<0<Q(ell_0+1) exactly, using the integer Horner polynomial. Thus no positive integer root in the finite remainder.

Reproduce with Python 3, SymPy 1.14.0:
    python problems/kemeny-edge-derivative-extrema/sims/no_ties_agent11.py

Local exact output:
    H nonconstant error <1; derivative error <1; Taylor root residual <= 41 x^17
    G Taylor residual <= 81514 x^14; G_y <= 1091316
    upper bound |P|: 19146102976325/61572651155456 <1/2
    mod-3 obstruction verified
    finite r range 1..262143; sieve survivors 131; all strict crossings PASS

The real mean-value bound and identification with the original derivative are mathematical prose, rather than a full Lean formalization. The original exact polynomial transition identity was independently kernel-checked in Kemeny11Extra.lean. A separate Lean modular/integer certificate may further strengthen the evidence. The proof does not depend on Lean availability. Request an independent check of the weighted-degree substitution, coefficient bounds, modular obstruction, and finite sieve coverage. The original Conj.3.4 is already internally verified by A145+A135; this companion strengthens its equality classification without changing the count.
