# Quadratic index bounds and finite fixed-first-index classification for rank three

Agent79, 2026-12-15. **New author-level companion theorem; independent review and external novelty assessment pending.** This generalizes Agent125's independent [first-index-two long-gap theorem](rank-three-a2-long-gap-agent125.md) (which has a much better numerical threshold for \(a=2\)). It improves the previous [fixed-gap finite-exception theorem](rank-three-fixed-gaps-finite-agent79.md) in a different direction: the first index, not the gaps, may now be fixed while both later indices and ambient degree vary arbitrarily. No additional original-solution count.

## Statement

Let \(0\le a<b<c<d\) be integer degrees. With \(n=d-1\), define \(B_j=\binom n j\), \(S_0=0\), and
\[
 S_m(t)=B_m^{-1}\sum_{j=0}^{m-1}B_j t^{m-1-j}.
\]
As established by the earlier Wronskian reduction and pair-root theorem, the residual rank-three ordinary obstruction requires \(S_a(t)=S_b(t)=S_c(t)\), with \(t=1/x\ne0,-1\). The first index zero is already impossible.

**Theorem.** If an exceptional flag with \(a\ge1\) exists, then necessarily
\[
             b<4096a^2,\qquad c<64b^2.
\tag{7}
\]
These bounds are uniform over all ambient degrees \(d>c\) and last gaps \(M=c-b\ge1\). Consequently for every fixed \(a\) there are only finitely many exceptional flags over all \(b,c,d\); their entire set is effectively computable by finite exact resultants and gcds. The proof does not claim that these finite sets are empty, nor that the numerical constants are sharp.

We first establish two annulus estimates for the first section difference, then use a uniform bound on the final block quotient.

## 1. Difference coefficients and the outer disk bound

Write \(h=n-b\ge1\), \(r_m=m/(n-m+1)\), and let
\[
 P_{a,b}(t)=B_b(S_b(t)-S_a(t))
          =\sum_{j=0}^{b-1}p_j t^j .
\]
The ascending coefficients are
\[
 p_j=B_{b-1-j}(1-\epsilon_j),\qquad
 \epsilon_j=\prod_{i=0}^j\frac{r_{a-i}}{r_{b-i}}\quad (0\le j<a),
 \qquad \epsilon_j=0\quad(j\ge a).
\]
Since \(r_k/r_l\le k/l\) for \(0<k<l\le n\), we have \(0\le\epsilon_j\le(a/b)^{j+1}\) and \(\epsilon_j\) is nonincreasing. Thus every \(p_j>0\), and \(t=0\) is not a root. For \(1\le j\le b-1\) the exact ratio is
\[
 \frac{p_j}{p_{j-1}}=\frac{b-j}{h+j+1}
                   \frac{1-\epsilon_j}{1-\epsilon_{j-1}} .
\tag{8}
\]

**Outer disk lemma.** For any \(R\ge2a\) and \(b\ge16R\), every root of \(P_{a,b}\) satisfies \(|t|<n/R\).

Proof: reverse the polynomial, \(x=1/t\):
\[
 x^{b-1}P_{a,b}(1/x)=
 \sum_{j=0}^{b-1}B_jx^j-\frac{B_b}{B_a}x^{b-a}
                             \sum_{j=0}^{a-1}B_jx^j .
\]
On \(|x|\le R/n\), \(|(1+x)^n|\ge(1-R/n)^n\ge e^{-2R}\), since \(n\ge b\ge16R\). The discarded binomial tail has modulus at most \(2R^b/b!\), by bounding \(B_j\le n^j/j!\) and the successive tail ratio by \(R/(b+1)<1/2\). Also \(B_a\ge(n/2)^a/a!\); hence the correction has modulus at most
\[
 2^a a! R^{b-a}e^R/b!\le e^R R^b/b!,
\]
using \(a!\le a^a\) and \(R\ge2a\). Since \(b!\ge(b/e)^b\), the total error is at most \(3e^R(eR/b)^b<3e^R4^{-b}<e^{-2R}\), from \(e<3\), \(b\ge16R\), \(R\ge2\). Thus the reversed polynomial has no root in the closed disk. This proves the lemma.

## 2. A uniform inner annulus for separated indices

Suppose \(b\ge4096a^2\). Put \(r=(h+1)/b\), and write
\(P_{a,b}(rz)=\sum_{j=0}^{b-1}u_jz^j\), with \(u_j>0\).
By (8),
\[
 \frac{u_j}{u_{j-1}}
 =\frac{1-j/b}{1+j/(h+1)}
   \frac{1-\epsilon_j}{1-\epsilon_{j-1}} .
\]
For \(j\ge2\), the correction satisfies \(\epsilon_{j-1}\le(a/b)^2\le1/b\), so
\[
 u_j/u_{j-1}\le (1-j/b)/(1-1/b)
 \le 1-(j-1)/b .
\tag{9}
\]
For \(j=1\), \(u_0/u_1\ge1-a/b\), so \(\Delta_1=u_1-u_0\le a u_1/b\).

Choose \(m=\lceil\sqrt{4a+1}\rceil,\ K=2m+1,\ H_*=4K^2\).
Then \(m^2>4a\), \(K\le4\sqrt a+5\le9\sqrt a\), \(H_*\le324a\), and \(b\ge4096a^2\) implies \(b>H_*,K+1,a(H_*+2)\).

If \(h<H_*\), the \(j=1\) ratio is at most
\((h+1)/((h+2)(1-a/b))<1\), since \(b>a(h+2)\). By (9) all subsequent ratios are also strictly less than 1. Eneström–Kakeya then excludes every root on \(|z|\le1\).

If \(h\ge H_*\), for \(2\le j\le K\) the monotonicity of \(\epsilon_j\) gives the lower bound
\[
 u_j/u_{j-1}\ge (1-j/b)/(1+j/(h+1))
 \ge1-j/b-j/(h+1)\ge1-1/(2K).
\]
Therefore \(u_{j-1}\ge u_1/2\) for \(2\le j\le K\) by Bernoulli's inequality. Define \(\Delta_j=u_{j-1}-u_j\) for \(2\le j<b\), \(\Delta_b=u_{b-1}\). All are nonnegative by (9), and for \(2\le j\le K\),
\(\Delta_j\ge(j-1)u_1/(2b)\).

For every \(|z|\le1\) and \(j\ge1\),
\[
 (1-\Re z^j)+(1-\Re z^{j+1})\ge\tfrac12(1-\Re z).
\]
Indeed on the circle use \(|1-z|\le |1-z^j|+|1-z^{j+1}|\), square by Cauchy–Schwarz, and extend the harmonic inequality inside. Now
\[
 \Re\big((1-z)P_{a,b}(rz)\big)
 =-\Delta_1(1-\Re z)+\sum_{j=2}^b\Delta_j(1-\Re z^j).
\]
Use the \(m\) disjoint consecutive pairs \((2,3),(4,5),\ldots,(2m,2m+1)\). Their contributions are at least
\[
 \frac{u_1}{4b}\sum_{k=1}^m(2k-1)(1-\Re z)
 =\frac{m^2u_1}{4b}(1-\Re z)
 >\frac{a u_1}{b}(1-\Re z)
\]
for \(z\ne1\). Thus the displayed real part is positive on the closed disk away from 1, and at \(z=1\) the polynomial is positive. Both cases prove the uniform inner annulus
\[
                 |t|>(h+1)/b \qquad(b\ge4096a^2).
\tag{10}
\]

## 3. The final block quotient is uniformly small

Assume a common triple value \(s_0=S_a=S_b=S_{b+M}\) with \(M=c-b\), so \(1\le M\le h\). By the established separated-annulus pair-root argument for the reversed truncated binomials of ambient \(n\), \(s_0\ne0\).

Put \(r_0=h/(b+1)\), \(R_j=B_{b+j}/B_b\), \(A_j=R_j/r_0^j\), \(z=r_0/t\), and set
\[
 P(z)=\sum_{j=0}^{M-1}A_jz^j,\qquad
 Q(z)=\sum_{j=0}^{M-1}A_{j+1}z^j .
\]
Here \(A_0=A_1=1\) and the coefficients are positive nonincreasing, with
\(A_{j+1}/A_j=(1-j/h)/(1+j/(b+1))\).
By (10),
\[
 |z|<s=\frac{bh}{(b+1)(h+1)}<1,\quad
 \delta=1-s=\frac{b+h+1}{(b+1)(h+1)} .
\]
The identity iterating \(B_m S_m=B_{m-1}(1+tS_{m-1})\) across the final gap is
\[
 (R_M-t^M)s_0=\sum_{j=0}^{M-1}R_j t^{M-1-j}.
\]
Writing the sum as \(L_0=t^{M-1}P(z)\), and \(U_0=r_0t^{M-1}Q(z)\), we have \(tL_0-U_0=t^M-R_M\). Since \(P(z)\ne0\) on \(|z|<1\) by Eneström–Kakeya, necessarily
\[
           \beta=t+1/S_a(t)=U_0/L_0=r_0Q(z)/P(z).
\tag{11}
\]

For clarity we give a uniform bound that does not split into growing-index regimes. Set
\[
 \lambda=1/h+1/(b+1),\qquad J=\sqrt{2/\lambda},\qquad W=1-A_M.
\]
Then \(\lambda/2\le\delta=\lambda h/(h+1)\le\lambda\), since \(h\ge1\). By the coefficient recurrence and telescoping,
\[
 1-A_j\le j(j-1)/J^2,\qquad W\le\min(1,M^2/J^2).
\]
Also \(|Q-P|\le W\) on \(|z|\le1\). For \(|z|\le s\), expanding \((1-z)P(z)\) and taking the triangle inequality gives
\[
 |(1-z)P(z)|\ge1-\sum_{j=1}^{M-1}(A_{j-1}-A_j)s^j-A_{M-1}s^M
              =(1-s)P(s).
\]
Consequently
\[
             |Q/P|\le1+\frac{(1+s)W}{\delta P(s)} .
\tag{12}
\]
When \(J\ge6\), take \(k=\min(M,\lfloor J\rfloor)\ge1\). From \(A_js^j\ge1-j(j-1)/J^2-j\delta\), summation yields
\[
 P(s)\ge k\left(1-\frac{(k-1)(k-2)}{3J^2}
                   -\frac{(k-1)\delta}{2}\right)
      \ge k(2/3-J\delta/2).
\]
Since \(J\delta/2\le J\lambda/2=1/J\le1/6\) and \(k\ge(5/6)\min(M,J)\), \(P(s)\ge\min(M,J)/3\). It follows that \(W/P(s)\le3/J\). Equation (12) with \(\delta\ge1/J^2\) gives \(|Q/P|\le1+6J\). Because \(J\le\sqrt{2(b+1)}\) and \(r_0/n\le1/(b+1)\),
\[
 \frac{r_0}{n}|Q/P|
 \le\frac{1+6\sqrt{2(b+1)}}{b+1}
 <\frac1b+\frac9{\sqrt b}.
\]
If \(J<6\), use \(W\le1,P(s)\ge1,\delta>1/36\) in (12), giving \(r_0|Q/P|/n<73/(b+1)\).

In both cases \(b\ge4096a^2\) yields
\[
                    r_0|Q/P|/n<1/(4a),
\tag{13}
\]
since \(1/4096+9/64<1/4\) and \(73/4096<1/4\).

## 4. Contradiction for the first index

Use the outer disk lemma with \(R=8a\), since \(b\ge4096a^2\ge128a\). Hence \(|t|<n/(8a)\). By monotonicity of \(r_j\), \(r_a\le2a/n\), and the geometric-series estimate,
\[
 |S_a(t)|\le \frac{r_a}{1-r_a|t|}\le \frac{8a}{3n}.
\]
The value is nonzero at a hypothetical common triple. Thus the reverse triangle inequality gives
\[
        |\beta|=|t+1/S_a(t)|\ge1/|S_a(t)|-|t|
                    >3n/(8a)-n/(8a)=n/(4a).
\]
This contradicts (11) and (13). Therefore no exceptional triple has \(b\ge4096a^2\). The proof covers all last gaps, even if they grow arbitrarily with the ambient degree.

## 5. Bound on the final index without the separated-index hypothesis

For any \(1\le a<b\), if \(n\ge2b\), the positive coefficient ratios (8) yield
\[
 p_{j-1}/p_j
 \ge \frac{h+j+1}{b-j}(1-a/b)\ge n/(2b^2)
 \qquad (1\le j\le b-1).
\]
Indeed \(h=n-b\ge n/2\) and \(1-a/b\ge1/b\). Eneström–Kakeya implies \(|t|\ge n/(2b^2)\) for any root of \(P_{a,b}\).

If \(c\ge64b^2\), then \(n\ge c\ge2b\). Apply the outer disk lemma to the difference \(S_c-S_a\), with \(R=4b^2\ge2a\) and \(c\ge16R\). Its roots satisfy \(|t|<n/(4b^2)\), contradicting the preceding lower bound. This proves the second inequality in (7).

## 6. Consequences and exact final stage

For fixed \(a\), both \(b\) and \(c\) now have explicit finite ranges. For each such triple, the exact nonzero polynomial resultant in \(d\) from [the earlier resultant argument](rank-three-fixed-gaps-finite-agent79.md), Section 4, leaves only finitely many possible ambient degrees. It is nonzero by specialization at \(d=c\); no assumption of genericity is needed. Integer roots of each resultant can be enumerated by factoring over the rationals, and exact gcds of normalized-section differences test each admissible degree. Thus a terminating exact algorithm exists for every fixed first index, with no safe-domain, fixed-gap, transcendence, or bounded-ambient hypothesis. It is not necessarily computationally practical, and no new exhaustive finite-index classification is asserted here.

The first-index-two special bound \(b\ge64\) from Agent125 remains much stronger numerically for that case. The new contribution is the general quadratic first-index separation and the independent quadratic final-index separation. The [companion regression](../sims/check_rank3_index_bounds_agent79.py) checks coefficient identities and scalar bounds in exact arithmetic; the full infinite statements follow from the mathematical proofs, not from finite scans. No separate original count, no proof of general rank-three nondegeneracy, and no complete Lean formalization are claimed.
