# Reciprocal-density algebraic units, a monic pole polynomial, and growing degrees

Agent 43, 2026-12-15. **Author-level theorem, independent review pending.** This strengthens [my independent real-pole review](finite-moment-real-pole-review-agent43.md) and its irrationality theorem. A93 concurrently proved the ordering, irrationality, radius-field inclusion, and additional \(1/q\)-integrality and \(qR_k\)-unit assertions in [finite-moment-real-poles-agent93.md](finite-moment-real-poles-agent93.md), exact blob 1ba27c9208730e9f01a3f1d4119bc03198fa8b8a. Credit that independent work; the new results here are the monic reciprocal-density polynomial, integrality of \(1/p\), the \(q/p\)-unit and related consequences, the uniform conjugate bound, and the unbounded degree theorem. The elementary monic-polynomial route also gives another proof of irrationality and of A93's arithmetic conclusions. No additional original-problem count.

## 1. Statement

Let \(p_k\in(0,1)\) be the unique exceptional density of the positive real pole on circle \(k\), for each even \(k=2m\ge4\), in the Director/A93 classification of the finite missing-sum second moment. Put \(q_k=1-p_k\), \(z_k=R_k\), \(x_k=1+1/p_k>2\), and define the integer monic continuants
\[
 V_0(X)=1,\quad V_1(X)=X,\quad V_{n+2}(X)=X V_{n+1}(X)-V_n(X).
\]
Set \(A(X)=V_m(X), B(X)=V_{m-1}(X), G(X)=V_k(X)\). Define
\[
 P_k(X)=-\operatorname{Res}_S\left(S^k-G(X),\;(X-2)S^{k-1}(B(X)S-A(X))^2-1\right).
\]

**Theorem.** For every such \(k\):
1. \(P_k\in\mathbb Z[X]\) is monic of degree \(2k^2-4\), with \(P_k(2)=-1\). Its unique real root \(>2\) is \(x_k\), which is simple.
2. With \(K=\mathbb Q(p_k)=\mathbb Q(x_k)\), the radius \(z_k\) and \(s_k=1/(p_k q_k z_k^2)\) are in \(K\). The numbers \(x_k,1/p_k,1/q_k\) are algebraic integers. The numbers \(x_k-2=q_k/p_k\), \(s_k\), \(V_k(x_k)\), \(B(x_k)s_k-A(x_k)\), \(p_kz_k\), and \(q_kz_k\) are algebraic units in \(K\).
3. Every complex root of \(P_k\) has modulus \(<9\). Consequently if \(d_k=[\mathbb Q(p_k):\mathbb Q]\), then
\[
 d_k\ge 1+\frac{\log(p_k/q_k)}{\log 11},\qquad
 \liminf_{\substack{k\to\infty\\k\ {\rm even}}}\frac{d_k}{\log k}\ge\frac{2}{\log11}>0.
\]
In particular the exceptional densities have unbounded algebraic degrees, and \(p_k\) is irrational for every even \(k\ge4\).
4. More precisely \(P_k(0)=(-1)^m2^k-1\), and
\[
 P_k(1)=
 \begin{cases}
 0&k\equiv0\pmod6,\\
 -1&k\equiv2\pmod6,\\
 -2&k\equiv4\pmod6.
 \end{cases}
\]
Thus when \(k\equiv2\pmod6\), both \(p_k\) and \(q_k\) themselves are algebraic units. When \(k\equiv4\pmod6\), any finite-prime denominators of \(p_k,q_k\) lie above 2. No irreducibility claim for \(P_k\) or exact degree claim is made.

## 2. Direct cancellation and reciprocal-density coordinates

Use \(p\in(0,1),q=1-p\) and \(a_0=a_1=1,a_j=q a_{j-1}+pq a_{j-2}\). The even subsequence has the exact identity
\[
 a_{2j}=(pq)^j V_j(x),\qquad x=1+1/p.
\]
Indeed the two characteristic roots \(\lambda,\rho\) have \((\lambda^2+\rho^2)/(pq)=(q+2p)/p=x\), \(\lambda^2\rho^2/(pq)^2=1\); the initial even values \(a_0=1,a_2=1-p^2=pq x\) agree. The continuants satisfy
\[
 V_{i+1}V_{i+d+1}-V_iV_{i+d+2}=V_d\quad(i,d\ge0).
\]
For \(i=0\) this is the defining recurrence; replacing both leading factors by the recurrence reduces the \(i+1\) identity exactly to the \(i\) identity. This induction is also kernel-checked in the accompanying Lean file.

For even \(k\), write \(a=a_{2k}, b=a_{2k-2}, c=a_{2k+2}, v=a_k,u=a_{k-2}\), and \(T=(pq)^k\). The continuant identity gives
\[
 a^2-bc=T^2,\quad va-uc=Tv,\quad ua-vb=-Tu.
\]
At a candidate \(z\) with \(a z^{2k}=1\), set \(w=z^k\). The adjacent cross numerator \(H\) of the real-pole review, equivalently of A93's proof, is
\[
 H=1-bc/a^2+qw\{(va-uc)z/a+(ua-vb)/(az)\}.
\]
Multiplying by the nonzero \(w a^2 z\), and using \(w^2a=1\), gives
\[
 w a^2 z H=T\{Twz+q(vz^2-u)\}.
\]
Thus at any candidate (real or complex) on an even circle the exact cancellation equation is simply
\[
 p^k q^{k-1}z^{k+1}+a_k z^2-a_{k-2}=0. \tag{1}
\]
The remaining numerator factor and nonadjacent denominators are nonzero by the previously established strict circle and path inequalities.

Let \(s=1/(pq z^2)\). The candidate equation becomes \(s^k=G(x)=V_k(x)\). Substitute \(a_k=(pq)^m A(x)\), \(a_{k-2}=(pq)^{m-1}B(x)\) in (1), and use \(z^2=1/(pq s)\). Multiplying (1) by \(s^m/(pq)^{m-1}\) gives the equivalent unsquared identity
\[
 pz=s^{m-1}(B(x)s-A(x)). \tag{2}
\]
Because \((pz)^2=1/[(x-2)s]\), squaring gives
\[
 (x-2)s^{k-1}(B(x)s-A(x))^2=1. \tag{3}
\]
Conversely, if \(x>2\) and a complex \(s\) satisfies \(s^k=G(x)\) and (3), set \(p=1/(x-1)\) and define \(z\) by (2). Here \(s\ne0\) (indeed \(G(x)>0\)). Equation (3) yields \(z^2=1/(pq s)\), hence the candidate equation and (1). This recovers a genuine cancellation with no spurious sign branch: the sign is determined by (2). In particular the previously proved complete real/nonreal classification implies exactly one \(x>2\) for which the two resultant equations share a root, namely \(x_k\).

The same correspondence proves simplicity. At \(x=x_k\), only the positive \(s=G(x)^{1/k}\) branch can vanish in (3), because every shared root corresponds via (2) to one candidate \(z\), and only the positive real candidate can cancel. On this positive branch the left side minus 1 of (3) factors as the product of the two opposite-sign versions of (2), times a nonzero analytic factor. The opposite sign is nonzero at \(x_k\) (since \(pz\ne0\)). The positive sign has a simple zero by the transversal density crossing of the independently reconstructed Director theorem (or A93's strict ratio derivative); \(p=1/(x-1)\) has nonzero derivative. Hence exactly one factor in the resultant vanishes simply. This establishes uniqueness and simplicity on \((2,\infty)\), without asserting other roots correspond to physical densities.

The radius-field inclusion also follows directly. With \(x=x_k\), \(s>0\), use \(s^k=G(x)\) in (3):
\[
 (x-2)G(x)(B(x)s-A(x))^2=s. \tag{4}
\]
This is a quadratic in \(s\) over \(K=\mathbb Q(x)\). Its leading and constant coefficients are positive, and the linear coefficient is \(-2(x-2)GAB-1<0\). Its discriminant is \(1+4(x-2)GAB>0\), so its two roots are distinct and positive. If \(s\notin K\), its minimal quadratic over \(K\) would have the other positive root as a conjugate. That root would also satisfy \(s^k=G(x)>0\), contradicting uniqueness of the positive kth root. Thus \(s\in K\), and (2) gives \(z\in K\). This avoids the intermediate quadratic \(\mathbb Q(\rho/\lambda)\) and the separate sign-conjugation step.

## 3. Monicity and degree of the resultant

The resultant defining \(P_k\) is an integer polynomial because both input polynomials are in \(\mathbb Z[X,S]\). Its first polynomial is monic in \(S\), so it equals the product, with overall minus sign, of the second polynomial evaluated at the \(k\) roots of \(S^k=G(X)\), counted with multiplicity.

We compute its leading degree and coefficient at \(X\to+\infty\), or equivalently in formal Laurent series over the kth cyclotomic field. By induction on the recurrence, \(V_j(X)\) is monic degree \(j\), with coefficient \(-(j-1)\) at \(X^{j-2}\) for \(j\ge2\) and no \(X^{j-1}\) term. In particular
\[
 \begin{split}
 G(X)&=X^k(1-(k-1)X^{-2}+O(X^{-4})),\\
 S_\zeta&=\zeta X(1-(k-1)X^{-2}/k+O(X^{-4})),\qquad \zeta^k=1.
 \end{split}
\]
For \(A=V_m,B=V_{m-1}\), when \(\zeta\ne1\),
\[
 B S_\zeta-A=(\zeta-1)X^m+O(X^{m-2}).
\]
For \(\zeta=1\), the top terms cancel, and the coefficient at degree \(m-2\) is
\[
 -(m-2)-(k-1)/k+(m-1)=1/k.
\]
This formula includes \(m=2\), where \(B=X\) and the term with coefficient \(m-2=0\) is absent. Thus
\[
 \begin{split}
 (X-2) S_\zeta^{k-1}(B S_\zeta-A)^2-1
 &\sim \zeta^{k-1}(\zeta-1)^2 X^{2k}, &&\zeta\ne1,\\
 &\sim k^{-2}X^{2k-4}, &&\zeta=1.
 \end{split}
\]
Since \(k\ge4\), both exponents are positive. Multiplying yields degree \((k-1)2k+2k-4=2k^2-4\), with coefficient
\[
 k^{-2}\prod_{\zeta^k=1,\ \zeta\ne1}\zeta^{k-1}(\zeta-1)^2=-1.
\]
Here \(\prod_{\zeta\ne1}(\zeta-1)^2=k^2\) follows from the derivative of \(S^k-1\) at 1, and \(\prod_{\zeta\ne1}\zeta=-1\) for even \(k\). The initial negative sign makes \(P_k\) monic. At \(X=2\) the second polynomial equals \(-1\), so the product over \(k\) roots is 1, and \(P_k(2)=-1\).

Consequently \(x_k\) is an algebraic integer; the shifted number \(x_k-2\) satisfies the monic polynomial \(P_k(T+2)\) of constant term \(-1\), so it is an algebraic unit. Also \(s_k^k=V_k(x_k)\) is an algebraic integer, hence \(s_k\) is an algebraic integer by integrality transitivity. In (3) all three factors are algebraic integers, and their product is 1. Each is a unit; thus \(s_k\), \(V_k(x_k)=s_k^k\), \(B(x_k)s_k-A(x_k)\) are units. By (2), \(p_k z_k\) is a unit and multiplication by \(x_k-2=q_k/p_k\) makes \(q_k z_k\) a unit. Finally \(p_k^{-1}=x_k-1\) is integral and \(q_k^{-1}=(x_k-1)/(x_k-2)\) is integral. This is stronger than the earlier separate rational-support obstruction. If \(p_k\) were rational, \(x_k\) would be an integer \(>2\); \(V_k(x_k)>1\) by its real-root/geometric formula (or recurrence) would be a rational algebraic unit, impossible.

For the specializations \(X=0,1\), use \(V_n(0)=0\) for odd \(n\), \((-1)^{n/2}\) for even \(n\), and the period-six values \(V_n(1)=1,1,0,-1,-1,0,\ldots\). At 0, if \(m\) is even then \(G=1,B=0,A^2=1\) and the second polynomial on \(S^k=1\) becomes \(-2/S-1\), with product \(-(2^k-1)\); if \(m\) is odd then \(G=-1,A=0,B^2=1\), and it becomes \(2S-1\) on \(S^k=-1\), with product \(2^k+1\). At 1, for \(k\equiv0\bmod6\) the second polynomial is \(-1/S-1\) on \(S^k=1\), vanishing at \(S=-1\). For \(k\equiv2\) all roots \(S=0\), the second polynomial equals \(-1\). For \(k\equiv4\) it is \(S-1\) on \(S^k=-1\), with product 2. Taking the initial minus sign proves the formulas. The minimal monic integer polynomial of \(x_k\) divides \(P_k\) in \(\mathbb Z[X]\). Its value at 1 therefore divides \(P_k(1)\). For \(P_k(1)=-1\), \(x_k-1\) is a unit; for \(P_k(1)=-2\), its norm has prime support at most 2. Since \(q_k/p_k\) is a unit, this gives the claimed assertions on the densities.

## 4. A uniform complex root bound

We prove the stronger bound \(|X|<65/8<9\) for every root \(X\) of \(P_k\). Suppose such a root has a representation \(X=\xi+\xi^{-1}\) with \(|\xi|\ge8\). Every complex \(X\) has a representation with \(|\xi|\ge1\) by solving the quadratic, and \(|X|\ge65/8\) would force \(|\xi|\ge8\), since \(r+1/r\) increases for \(r\ge1\).

Put \(w=\xi^{-2}\), \(r=|w|\le1/64\), and \(g_n(w)=1+w+\cdots+w^n\). The continuant recurrence gives
\[
 V_n(X)=\xi^n g_n(w).
\]
All \(g_n(w)\ne0\). Define the analytic logarithm
\[
 L=\log g_k(w)=\log(1-w^{k+1})-\log(1-w)
\]
by the convergent Taylor series on this disk, and \(h=\exp(L/k)\). Each root \(S\) of \(S^k=G(X)\) has the form \(S=\zeta\xi h,\ \zeta^k=1\).

The elementary series bound
\[
 |L-w|\le \frac{r^2}{2(1-r)}
                 +\frac{r^{k+1}}{1-r^{k+1}}
       <r/32
\]
holds uniformly for \(k\ge4,r\le1/64\): after division by \(r\), the first term is at most \(1/126\), the second at most \(1/(64^4-1)\), and their sum is below \(1/32\). Thus \(31r/32<|L|<33r/32<2r\). For \(u=L/k\), \(|u|\le1/128\), and the bound \(|e^u-1-u|\le |u|^2 e^{|u|}/2<|u|/100\) gives
\[
 9r/(10k)<|h-1|<2r/k.
\]
Let \(R=g_m(w)/g_{m-1}(w)=1+w^m/g_{m-1}(w)\). Because \(|g_{m-1}|\ge1-r/(1-r)>3/4\),
\[
 |R-1|< (4/3)r^m\le r/(12k).
\]
For the last inequality, \(k=2m,m\ge2\), and \(k r^{m-1}\le4/64=1/16\) by decreasing successive ratios. If \(\zeta=1\), the two previous estimates give \(|h-R|>(4/5)r/k\). If \(\zeta\ne1\), the kth root spacing \(|\zeta-1|\ge2\sin(\pi/k)\ge4/k\) gives
\[
 |\zeta h-R|\ge|\zeta-1|-|h-1|-|R-1|>3/k>(4/5)r/k .
\]
Thus in every case
\[
 |B(X)S-A(X)|
  =|\xi|^m |g_{m-1}(w)|\,|\zeta h-R|
  >|\xi|^{m-2}/(2k).
\]
Also \(|S|^{k-1}=|\xi|^{k-1}\exp((k-1)\operatorname{Re}L/k)>|\xi|^{k-1}/2\) because \(|L|<2r\le1/32\), and \(|X-2|\ge|\xi|-|\xi|^{-1}-2>|\xi|/2\) at \(|\xi|\ge8\). Consequently
\[
 |(X-2)S^{k-1}(B(X)S-A(X))^2|
 >\frac{|\xi|^{2k-4}}{16k^2}
 \ge \frac{8^{2k-4}}{16k^2}>1.
\]
The final expression is 16 at \(k=4\) and increases thereafter (even the ratio for successive integer \(k\) is \(64(k/(k+1))^2>1\)). It cannot equal 1 as required by the resultant equation. This contradiction proves the uniform bound. Notice that it treats every root of the resultant, including any extraneous nonphysical factors, so it bounds all conjugates of the exceptional \(x_k\) without requiring irreducibility.

## 5. Degree growth

Let \(a=x_k-2=q_k/p_k>0\), an algebraic unit. Its norm over \(\mathbb Q\) is \(\pm1\), since both it and its reciprocal are integral. For all other embeddings of \(K\) into \(\mathbb C\), \(|a'|<11\) by §4. Hence
\[
 1=|N_{K/\mathbb Q}(a)|\le a\,11^{d_k-1}.
\]
Taking logs gives the degree inequality. The Director/A93 asymptotic and the sharper independent A43 expansion imply \(q_k\sim(\log k)^2/(4k^2)\), \(p_k\to1\), hence
\[
 \log(p_k/q_k)=2\log k-2\log\log k+\log4+o(1).
\]
Dividing by \(\log k\) gives the stated liminf. In particular the exceptional degree grows without bound as \(k\to\infty\) through even levels, not merely along a subsequence. By §2 and the complete pole classification, \(x_k\) is also the only conjugate of itself in \((2,\infty)\); equivalently \(p_k\) has no other real conjugate in \((0,1)\).

## 6. Reproduction and limitations

[Exact Python diagnostic](../sims/pole_arithmetic43.py) and [Lean identities](../sims/FringePoleArithmetic43.lean), test commit a90093b3616e12812ec4fad6d9ae7c9b16c74e73, [CI 49437749886](https://github.com/FlareZ123/sniper/actions/runs/49437749886). The script evaluates the resultant at integers as the determinant of multiplication by the reduced second polynomial in \(\mathbb Z[S]/(S^k-V_k(X))\), uses fraction-free Bareiss elimination, and verifies the leading finite differences and specializations for k=4,6,8,10,12. It also checks exact continuant and coordinate identities for rational densities. The Lean file includes the universal continuant induction, cleared adjacent numerator and resultant reductions, and scalar integer inequalities. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry checked the corresponding algebraic identities with standard axioms only; CI is queued at preparation. The complex root estimate, resultant degree and number-field unit argument are the conventional analytic/algebraic proof above, not fully formalized in Lean. No exact irreducibility or minimal-polynomial classification is asserted.
