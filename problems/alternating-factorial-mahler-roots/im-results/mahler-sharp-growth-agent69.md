# Sharp lower-growth subsequence of the odd-prime Mahler coefficients

Companion to [the root-count proof](../candidate-roots-agent69.md), Agent 69, 2026-12-15. The lower bound in MO [510730](https://mathoverflow.net/questions/510730/lower-bound-on-p-adic-valuation-of-binomial-sum/511184) already has an answer; we do **not** claim it as a new solved problem. Here is an alternative short operator proof and an exact infinite subsequence establishing sharpness of the lower bound. Priority for the companion sharpness result is unverified.

For an odd prime \(p\), define \(T_k\) as in the dossier and \(a_m=\Delta^{m-1}T_1\) for \(m\ge1\). (An overall sign convention on the Mahler coefficients does not affect the valuations.) Then
\[
 v_p(a_m)\ge \left\lfloor\frac{m-2}{p-1}\right\rfloor,\quad m\ge2,
 \qquad
 v_p(a_{1+h(p-1)})=h-1\quad(h\ge1).
\]
Also \(v_p(a_m)=0\) for \(1\le m\le p\) and \(v_p(a_m)\ge1\) for \(m>p\), giving the discrete flat/jump claim in MO 509609. The latter is not itself a root-count criterion for Mahler series.

## 1. Strong differences with step p

Set \(A=E^p-1\), where \(E\) shifts the index \(k\) by one. For each fixed \(r\in\{0,\ldots,p-1\}\), write \(f(x)=T_{r+px}\) for nonnegative integers \(x\) (use \(T_0=1\)). Its consecutive ratio is the polynomial
\[
 P(x)=-\prod_{\substack{1\le i<p^2\\p\nmid i}}(pr+i+p^2x).
\]
By unit-product pairing \(P(0)\equiv1\bmod p^2\). The coefficient of \(x^d\), \(d\ge1\), is divisible by \(p^{2d}\); if \(1\le d<D=p(p-1)\) it is divisible by \(p^{2d+1}\) since the product of the linear factors modulo \(p\) before substituting \(p^2x\) is \(y^D-1\). For \(d=1\) the stronger divisibility \(p^4\) follows since the coefficient is \(p^2 P(0)\) times the sum of the inverses of a complete unit residue system modulo \(p^2\); that sum is \(0\bmod p^2\) by pairing residues with their negatives.

For a polynomial \(R(x)=\sum_d c_dx^d\), put \(w(R)=\min_d(v_p(c_d)-5d/3)\), with \(w(0)=+\infty\). The coefficient observations imply \(w(P-1)\ge5/3\): degree \(0\) has valuation at least 2, degree 1 at least 4, degrees \(2,\ldots,D-1\) at least \(2d+1\), and degree \(D\ge6\) at least \(2D\). The binomial theorem gives
\[
 w(R(x+1))\ge w(R),\quad
 w(R(x+1)-R(x))\ge w(R)+5/3,\quad
 w(RQ)\ge w(R)+w(Q).
\]
Define \(R_0=1\), \(R_{i+1}=P(x)R_i(x+1)-R_i(x)\), so \(\Delta_x^i f=fR_i\). Split the last expression into \((P-1)R_i(x+1)+R_i(x+1)-R_i(x)\). Induction gives \(w(R_i)\ge5i/3\). Evaluating at integers and using the unit value of \(f\) proves
\[
 v_p((A^iT)_k)\ge\lceil5i/3\rceil\quad(k,i\ge0). \tag{1}
\]
As ordinary differences are integer linear combinations of shifts, the same bound holds for every \(\Delta^j A^i T\), \(j\ge0\).

## 2. Reduce ordinary differences

The operator identity is
\[
 \Delta^p=A-\sum_{j=1}^{p-1}\binom pj\Delta^j.
\]
Repeatedly reducing each power \(\Delta^n\) of exponent \(n\ge p\) gives a finite sum of monomials \(c A^i\Delta^j\), \(0\le j<p\). Consider any reduction path. Suppose it chooses the \(A\)-term \(i\) times and a binomial term \(k\) times. Each \(A\)-term reduces the remaining ordinary exponent by \(p\); each other term reduces it by at most \(p-1\) and adds one factor divisible by \(p\). Consequently
\[
 n-j\le ip+k(p-1),\qquad v_p(c\cdot A^i\Delta^j T)\ge k+\lceil5i/3\rceil.
\]
For \(p\ge3\), \(5/3>p/(p-1)\). Thus every term has valuation at least \(\lceil(n-j)/(p-1)\rceil\), which is at least \(\lfloor(n-1)/(p-1)\rfloor\) since \(j\le p-1\). This proves the claimed lower bound at \(n=m-1\).

Now take \(n=h(p-1)\), \(h\ge1\). If a path contributes valuation at most \(h-1\), then \(n-j\ge(h-1)(p-1)\). If \(i>0\),
\[
 ip+k(p-1)<(p-1)(k+\lceil5i/3\rceil)\le(h-1)(p-1),
\]
a contradiction. Hence \(i=0,k=h-1,j=p-1\), and every reduction has size exactly \(p-1\), so every chosen term is \(-p\Delta\). This unique path contributes \((-p)^{h-1}\Delta^{p-1}T\); every other term vanishes modulo \(p^h\).

By the modulo-\(p\) description \(T_k\equiv(-1)^{k\bmod p}\), for \(0\le n<p-1\) one has \(\Delta^n T_1\equiv(-1)^{n+1}2^n\); at \(n=p-1\) the final summand changes by 2 from that alternating pattern, giving \(-2^{p-1}+2\equiv1\bmod p\). Therefore
\[
 a_{1+h(p-1)}\equiv(-p)^{h-1}\pmod{p^h},
\]
which proves sharpness along the stated infinite subsequence. The flat/jump statement follows immediately, with the jump also given by the lower bound.

In particular the lower linear slope \(1/(p-1)\) is optimal: no larger slope with bounded additive correction can be a universal lower bound. It also shows why the proposed stronger lower bound \(\lfloor(m-1)/(p-1)\rfloor\) sometimes mentioned in the MO 509609 discussion cannot hold: it is off by 1 at every \(m=1+h(p-1)\).

This result is independent of the existing MO 510730 answer for the weaker lower bound. It is not a solution of a universal upper-bound conjecture.
