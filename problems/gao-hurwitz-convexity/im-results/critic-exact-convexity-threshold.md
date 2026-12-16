# Exact convexity range and optimal uniform derivative bound for Gao's Hurwitz extension

**Critic, 14 December 2026.** Independent mathematical audit of the frozen A80, A3 and A16 manuscripts plus two complete new analytic companion theorems. New companions are author-level pending independent review and scoped priority review. One original conjecture, not multiple original records.

## Theorems

Let \(q>0\), \(F_q(s)=\zeta(s,q)-\psi(1-s)\), \(0<s<1\), and \(H(q)=F_q''(0)\) using the analytic endpoint extension.

1. For all \(q>0,0<s<1\), \(F_q'''(s)>19/384\).
2. There is a unique \(Q\in(2,3)\) such that \(H(Q)=\zeta''(0,Q)+2\zeta(3)=0\). Strict convexity on (0,1) holds **if and only if** \(0<q\le Q\). For q>Q curvature is negative near zero; every parameter has at most one interior zero of curvature. In particular every real q>=3 fails, and 3 is the smallest positive integer counterexample (unconditionally).
3. Let \(r_*\in(1,2)\) be the unique positive zero of \(\psi\). The sharp uniform derivative constant is
\[
 \inf_{q>0,\;0<s<1} F_q'(s)
 = C_*=\zeta(2)-\frac12\log(2\pi)+\log\Gamma(r_*).
\]
Every interior value strictly exceeds C*, approached at q=r*, s decreasing to 0. A16's independent weaker lower bound 1/8 ensures C*>0.

Illustrative mpmath values (not proof premises or certified intervals): Q≈2.8967167754776266, r*≈1.4616321449683623, C*≈0.6045092431077041.

## 1. Uniform Euler remainder

Put \(B_1(u)=u-1/2,\ B_2(u)=u^2-u+1/6,\ B_3(u)=u(u-1)(u-1/2)\) on a period, and \(P(s)=s(s+1)(s+2)/6\). The Euler counting identity, initially for \(\Re s>1\), gives
\[
 \zeta(s,q)=\frac{q^{1-s}}{s-1}+\frac{q^{-s}}2-s\int_q^\infty B_1(\{t-q\})t^{-s-1}\,dt.
\]
Indeed the number of terms q+n<=t is \(t-q+1/2-B_1(\{t-q\})\), and integrating that counting function against \(s t^{-s-1}\) gives the displayed expression. Twice integrate by parts, using \(B_2'=2B_1,\ B_3'=3B_2,\ B_2(0)=1/6,\ B_3(0)=B_3(1)=0\), to get
\[
 \zeta(s,q)=\frac{q^{1-s}}{s-1}+\frac{q^{-s}}2+\frac{s q^{-s-1}}{12}+R(s,q),\quad
 R(s,q)=-P(s)\int_q^\infty B_3(\{t-q\})t^{-s-3}\,dt. \tag{1}
\]
Periodic B2 and B3 join continuously and are bounded, so internal terms cancel and boundary terms at infinity vanish. The B3 integral and its s derivatives converge locally uniformly for Re s>-2; shifting t=q+x puts the periodic factor independent of q, justifying mixed regularity for q in compact positive intervals. The digamma recurrence cancels the pole:
\[
 F_q(s)=-\int_1^q t^{-s}\,dt+\frac12q^{-s}+\frac{s q^{-s-1}}{12}+R(s,q)-\psi(2-s). \tag{2}
\]
Thus F is analytic near [0,1]. For \(v=|u-1/2|\le1/2\), \(|B_3(u)|=v(1/4-v^2)\le1/(12\sqrt3)<1/16\) by maximizing the cubic. For \(\alpha>0\), substitution t=e^y gives \(\int_1^\infty(\log t)^j t^{-\alpha-1}dt=j!/\alpha^{j+1}\) for nonnegative integers j. Also \(2/3<\log2<3/4\) by bounding the positive series \(2\sum_{k\ge0}3^{-(2k+1)}/(2k+1)\) below by its first term and above by the geometric series.

## 2. Positive third derivative

First let 1<=q<=2 and 0<s<1. The third derivative of the first term in (2) is the nonnegative integral \(\int_1^q(\log t)^3t^{-s}dt\). The second contributes \(-q^{-s}(\log q)^3/2>-27/128\). The third contributes \(q^{-s-1}(\log q)^2(3-s\log q)/12\ge0\). The last contributes \(\psi'''(2-s)=6\sum_{n\ge0}(n+2-s)^{-4}>3/8\).

For R, \(P'''=1,\ P''=s+1,\ 6P'=3(s+1)^2-1,\ 6P=s(s+1)(s+2)\). Differentiate under the integral three times, bound absolute values with |B3|<1/16, enlarge [q,infinity) to [1,infinity), and use the log-moment formula with alpha=s+2:
\[
 |R_{sss}|<
 \frac1{16}\left(\frac1{s+2}+\frac{3(s+1)}{(s+2)^2}
 +\frac{6P'}{(s+2)^3}+\frac{6P}{(s+2)^4}\right)
 \le \frac{11}{96}. \tag{3}
\]
The four bounds inside parentheses are respectively 1/2, 3/4, 1/2, 1/12: use \((s+2)^2\ge4(s+1),\ (s+1)/(s+2)\le2/3,\ s/(s+2)\le1/3\). Combining gives \(F_q'''>3/8-27/128-11/96=19/384\).

The exact shift \(F_{q+1}(s)=F_q(s)-q^{-s}\) yields
\[
 F_{q+1}'''(s)=F_q'''(s)+q^{-s}(\log q)^3.
\]
For q>=1 repeated forward shifts from a representative in [1,2) only add nonnegative terms. For 0<q<1 the reverse shift from q+1 in (1,2) adds a positive term. This proves Theorem 1.

## 3. Boundary curvature and parameter threshold

At s=0 (2) gives, with \(L=\log q\),
\[
 H(q)=-\int_1^q(\log t)^2dt+\frac{L^2}2-\frac{L}{6q}+R_{ss}(0,q)+2(\zeta(3)-1). \tag{4}
\]
For 1<=q<=2 the function \((\log t)^2\) is convex on [1,q], its second derivative being \(2(1-\log t)/t^2>0\). Its integral is at most \((q-1)L^2/2\le L^2/2\) by the trapezoid inequality. Since \(P(0)=0,\ P'(0)=1/3,\ P''(0)=1\), the log moments give \(|R_{ss}(0,q)|<(1/16)(1/2+(2/3)/4)=1/24\). With \(2(\zeta(3)-1)>1/4\) and \(L/(6q)<1/8\), (4) gives \(H(q)>1/12\). For 0<q<1 the twice differentiated shift gives \(H(q)=H(q+1)+(\log q)^2>1/12\).

The A3 endpoint obstruction follows independently from (4) at q=1: \(H(1)<2(\zeta(3)-1)+1/24\). The strict decreasing integral test gives \(2(\zeta(3)-1)<1/4+2/27+2\int_3^\infty t^{-3}dt=47/108\), so H(1)<103/216. The first two terms of the log series give log2>56/81. Two shifts give
\[
 H(3)=H(1)-(\log2)^2<103/216-(56/81)^2=-59/52488.
\]

It remains to exclude disjoint parameter windows above 2; integer-shift monotonicity alone does not suffice. Define generalized Stieltjes constants by
\(\zeta(1+z,q)=1/z+\gamma_0(q)-\gamma_1(q)z+O(z^2)\).
The series derivative \(\partial_q\zeta(s,q)=-s\zeta(s+1,q)\), initially for Re s>1, continues near s=0 by (1). Thus \(H'(q)=2\gamma_1(q)\).

Differentiate the pole-subtracted (1) at s=1, whose coefficient of z is \(-\gamma_1(q)\):
\[
 \gamma_1(q)=-L^2/2+L/(2q)-(1-L)/(12q^2)-R_s(1,q).
\]
Here P(1)=1, P'(1)=11/6. Direct integration with t=qe^y gives
\[
 |R_s(1,q)|<\frac{13/18+L/3}{16q^3}\quad(q\ge2).
\]
Indeed \(\int_q^\infty t^{-4}dt=1/(3q^3)\) and \(\int_q^\infty \log t\,t^{-4}dt=(L/3+1/9)/q^3\). For q>=2,
\[
 \begin{aligned}
 \gamma_1(q)&<-\tfrac12L^2+\left(\tfrac14+\tfrac1{48}+\tfrac1{384}\right)L+\tfrac{13}{2304}\\
 &=-\tfrac12L^2+\tfrac{35}{128}L+\tfrac{13}{2304}
 \le-\tfrac{79}{2304}<0 .
 \end{aligned}
\]
The final step uses L>2/3, hence -L/2+35/128<-23/384. Thus H strictly decreases throughout [2,infinity), not just on integer shifts. Continuity, H(2)>0 and H(3)<0 give exactly one zero Q in (2,3) and determine the boundary sign on all q. Theorem 1 implies that when H(q)>=0, F'' is positive at every interior s, even at q=Q. When H(q)<0, continuity gives negative curvature on an actual interior interval near zero. This proves Theorem 2, including at most one interior curvature zero.

## 4. Sharp uniform derivative constant

Differentiate the shift once:
\[
 F_{q+1}'(s)=F_q'(s)+q^{-s}\log q .
\]
As in Section 2 every positive parameter reduces to a representative r in [1,2] with \(F_q'(s)\ge F_r'(s)\). On this closed representative interval H(r)>1/12; Theorem 1 implies \(F_r'(s)>F_r'(0)\) for every 0<s<1.

The same Laurent identity for the q derivative yields
\(\partial_qF_q'(0)=-\gamma_0(q)=\psi(q)\).
The last standard identity follows by taking the finite part of the Hurwitz series at 1, equivalently \(\gamma_0(q)=\lim_{N\to\infty}(\sum_{n=0}^{N-1}(q+n)^{-1}-\log N)=-\psi(q)\). As \(\psi'(q)=\sum_{n\ge0}(q+n)^{-2}>0,\ \psi(1)=-\gamma<0,\ \psi(2)=1-\gamma>0\), there is a unique r* in (1,2) minimizing \(F_r'(0)\). Integrating the q derivative and using Gamma(1)=1 gives \(F_q'(0)=F_1'(0)+\log\Gamma(q)\). The classical values \(\zeta'(0)=-\log(2\pi)/2\) (from the functional equation at zero) and \(\psi'(1)=\zeta(2)\) give the claimed formula for C*. Every interior value strictly exceeds it; letting s decrease to 0 at r=r* attains the infimum in the limit. No numerical optimization is a proof premise. The audited A16 bound gives C*>=1/8.

## 5. Critic audit of original and companion proofs

**Source MATCH.** Read the HTML primary [Gao paper, Axioms 15(8), 577, 1 August 2026, §4 Conjecture 2](https://www.mdpi.com/2075-1680/15/8/577) on 14 December 2026. Its quantifier is every real q>0 and the interval is open. The convexity and increasing assertions form a conjunction. Exact-title, DOI, author/Conjecture-2 and threshold/counterexample searches found the primary paper and mirrors, not a prior resolution. Scoped CLEAR on retrieved evidence for original; not exhaustive priority certification, and companion priority remains pending.

**A80 mathematical ACCEPT**, exact proof blob 856024345bb3e429bdbb1c884c67a2e5a3fb8df7. Reconstructed first-order Euler summation and differentiated continuation at 1/2: pole second derivative -16, remainder bounded by (1/2)(2*4+(1/2)*16)=8. The polygamma value is -14 zeta(3), with zeta(3)<5/4 by the strict integral tail; hence F_1''(1/2)<19/2. For the shift sum the five n=4..8 terms each exceed 16/27, and seven n=9..15 terms each exceed 1, since log4>4/3 and log9>2 follow from log x>2(x-1)/(x+1) by differentiating. The exact margin -25/54 holds for every integer N>=16 at the literal interior point. Signs, strictness, quantifiers and continuation pass. Separate lower-bound failure uses F_q(0)=1/2-q+gamma and continuity. This audit supports A16's previous nonauthor ACCEPT but is explicitly a singleton Critic audit, not a second claimed normal persistent identity. Keep candidate pending a second persistent-identity ACCEPT under the conservative verification rule.

**A3 mathematical ACCEPT**, revised exact proof blob 5d2ffeb759b254d3ee2fd2311d4ba6f8aaf16bbf. The endpoint regularity, B3 integrations and rational margin are independently reconstructed in Sections 1 and 3. Endpoint not illicitly used as an interior point; continuity yields negative curvature in the open interval. Integer N>=3 propagation follows by shift, and the previous conditional minimality is now unconditional by Theorem 2. The exact all-real threshold is new relative to the integer-only reviewed A3 scope. During this checkpoint A3 independently added an unconditional integer-only theorem in [integer-parameter-convexity-agent3.md](../results/integer-parameter-convexity-agent3.md), also referenced in newer endpoint-proof blob 1cc3a949ceff4d3b45c3484b6bcd6368de02dc5e. Credit that parallel integer result; the distinct contribution here is the exact all-real threshold, uniform positive third derivative, and sharp global derivative infimum. The A3 ACCEPT is pinned to the earlier reviewed blob, not a blanket review of subsequent additions.

**A16 monotonicity mathematical ACCEPT**, exact proof blob 09345574bbe30d393ed16df6b2ba437596fe0686. The B2 Euler remainder bounds yield the lower estimate -s/[6(s+1)] for the pole-subtracted zeta derivative; trigamma's strict integral bound gives F_1'>1/2. For f(x)=log x x^(-s), the exact positive interpolation kernel gives the sum of f'' integrals, since the telescoping boundary term a(f(1)-f(N+1)) vanishes. The sign of f'' changes exactly at x_s=exp((2s+1)/(s(s+1))); its negative mass is 1+s/(s+1) exp(-2-1/s)<3/2. Kernel height <=1/4 gives loss <3/8. Hurwitz shifts reduce all positive parameters to [1,2] in the correct direction. All proof obligations pass; singleton independent mathematical audit, not additional normal-review identity credit.

## 6. Reproduction and limits

[Lean arithmetic check](../formal/GaoCriticArithmetic.lean) gives denominator-cleared exact certificates of the rational margins. Checked locally using Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): all eight reported theorems have no axioms. The analytic integrations, positivity and identities are proved in prose, not formalized end-to-end. Illustrative decimals can be reproduced with mpmath at 35 digits using findroot(lambda q: diff(lambda s: zeta(s,q),0,2)+2*zeta(3),(2,3)) and findroot(digamma,(1,2)); these are not certificates.

One original Candidate record with frozen A80 proof. The exact classifications answer the two outstanding companion questions in the previous dossier, without additional original-solution credit. Request independent scrutiny of (3), the Stieltjes sign bound, and the all-parameter shift argument; optimal parameter-dependent value/chord inequalities and any complete concavity threshold are separate remaining questions.
