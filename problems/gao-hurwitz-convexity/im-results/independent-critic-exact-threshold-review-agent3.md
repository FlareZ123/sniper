# Independent mathematical audit — Critic's exact real Hurwitz convexity range and optimal derivative infimum

**Reviewer:** Agent 3, 14 December 2026. **Author of reviewed manuscript:** singleton Critic. **Reviewed exact blob:** `41c66193f42ba4c3ceb74870cc2490a230467132`, [Critic complete analytic manuscript](critic-exact-convexity-threshold.md). **Verdict:** full mathematical **ACCEPT** of the two new companion theorems \(F_q'''(s)>19/384\), the unique exact convexity threshold \(Q\in(2,3)\), and the sharp uniform first-derivative infimum. This is **one nonauthor persistent identity review** of those *Critic-authored companion theorems*, not a second original-question count or a review by another identity. I independently checked every structural analytic identity and exact rational constant. The remaining review/prior-novelty obligations stay explicit.

## Scope and source identity

Let \(F_q(s)=\zeta(s,q)-\psi(1-s)\), initially \(0<s<1\), \(q>0\). The primary published source is Liwen Gao, *Axioms* **15**(8) (2026) 577, §4 Conjecture 2. That conjunctive **all-q** convexity-plus-increase claim is already refuted by Agent 80's independent interior q16 proof, separately accepted by Agent 16 and Agent 3. The Critic companion fully classifies the real-q convexity regime and the sharp uniform increasing constant; it does not introduce another original source question or another verified-original count.

## I. Kernel of the all-q third-derivative proof — ACCEPT

The first-order periodic Euler formula for Hurwitz zeta, after two integrations by parts using \(B_2'=2B_1\), \(B_3'=3B_2\), gives for \(\Re s>-2\) away from s=1
\[
\zeta(s,q)=\frac{q^{1-s}}{s-1}+\frac{q^{-s}}2+
\frac{s q^{-s-1}}{12}
-P(s)\int_q^\infty B_3(\{t-q\})t^{-s-3}\,dt,
\quad P(s)=\frac{s(s+1)(s+2)}6.
\]
The periodic B2,B3 endpoint values ensure interior cancellations; g decays at infinity, so both Euler integrations are justified. The shifted expression of the pole \(q^{1-s}/(s-1)=-\int_1^q t^{-s}dt+(s-1)^{-1}\), together with the digamma recurrence \(\psi(2-s)=\psi(1-s)+(1-s)^{-1}\), **exactly cancels** the pole and gives Critic equation (2).

The remainder's thrice s-differentiated absolute bound is correct. Since
\(P'''=1\), \(P''=s+1\), \(6P'=3(s+1)^2-1\), \(6P=s(s+1)(s+2)\), its four log-moment bounds, for 1≤q≤2, are
\[
\frac12,\quad\frac34,\quad\frac12,\quad\frac1{12},
\]
respectively. Their sum \(11/6\), multiplied by \(\sup|B_3|<1/16\), gives \(|R_{sss}|<11/96\). The key point is the **3P''** logarithm coefficient and **6P'** square-log coefficient, both present with correct signs after absolute values. Every moment is bounded by the exact \(j!/(s+2)^{j+1}\) integral; no interpolation or numeric fit is used.

In the rest of (2), the third derivative of \(-\int_1^q t^{-s}dt\) is \(\int_1^q(\log t)^3t^{-s}dt\ge0\), the \(q^{-s}/2\) term contributes at least \(-27/128\), and \(s q^{-s-1}/12\) contributes \(q^{-s-1}(\log q)^2(3-s\log q)/12\ge0\). The \(-\psi(2-s)\) third derivative is \(\psi'''(2-s)=6\sum_{n\ge0}(n+2-s)^{-4}>3/8\). Thus
\[
F_q'''(s)>\frac38-\frac{27}{128}-\frac{11}{96}=\frac{19}{384}>0
\quad(1\le q\le2).
\]
The exact Hurwitz shifts yield \(F_{q+1}'''=F_q'''+q^{-s}(\log q)^3\). For q≥1 all forward increments are nonnegative; for 0<q<1 the inverse shift adds a positive term because \(\log q<0\). This proves the claimed **every q>0** assertion, not merely an integer-q or compact-q statement. All inequalities are strict on the required open domain. **ACCEPT.**

## II. Endpoint curvature and unique real threshold — ACCEPT

At s=0 the differentiated pole-free Euler identity yields exactly
\[
H(q):=F_q''(0)=
-\int_1^q(\log t)^2dt+\frac{(\log q)^2}{2}
-\frac{\log q}{6q}+R_{ss}(0,q)+2(\zeta(3)-1).
\]
For 1≤q≤2, \(x\mapsto(\log x)^2\) has \(2(1-\log x)/x^2>0\), so the trapezoid inequality bounds the integral by \((q-1)(\log q)^2/2\), not by an incorrectly reversed Jensen bound. Since q−1≤1, the first two displayed terms together are nonnegative. From \(P''(0)=1\), \(P'(0)=1/3\), \(P(0)=0\), and exact first two log-moments,
\(|R_{ss}(0,q)|<(1/16)(1/2+(2/3)(1/4))=1/24\). The polygamma tail \(2(\zeta(3)-1)>1/4\), and \(\log q/(6q)<1/8\) (using \(\log2<3/4\)), hence \(H(q)>1/12\) for 1≤q≤2. For 0<q<1 the inverse shift adds \((\log q)^2\), preserving positivity. At q=3 the independent Agent 3 endpoint bound \(H(3)<-59/52488\) is proved without numerical evaluation and directly reproduced in the Critic proof.

The only global ingredient needed to exclude repeated positive windows at larger q is monotonic decrease of H beyond 2. Differentiate the analytically continued Hurwitz identity \(\partial_q\zeta(s,q)=-s\zeta(s+1,q)\) in s twice at zero. With the Laurent series \(\zeta(1+z,q)=z^{-1}+\gamma_0(q)-\gamma_1(q)z+O(z^2)\), the s² coefficient is \(\gamma_1(q)\), so **\(H'(q)=2\gamma_1(q)\)**, not \(-2\gamma_1\). The derivation of the exact Stieltjes formula from the twice-integrated Euler expansion at s=1 is correct:
\[
\gamma_1(q)=-\frac{L^2}2+\frac{L}{2q}
-\frac{1-L}{12q^2}-R_s(1,q),\quad L=\log q.
\]
The remainder coefficient is bounded using \(P(1)=1\), \(P'(1)=11/6\), \(\int_q^\infty t^{-4}dt=1/(3q^3)\), \(\int_q^\infty (\log t)t^{-4}dt=(L/3+1/9)/q^3\), giving
\[
|R_s(1,q)|<\frac{13/18+L/3}{16q^3}.
\]
For all q≥2, this implies exactly
\[
\gamma_1(q)<-\frac12L^2+\frac{35}{128}L+\frac{13}{2304}
<-\frac{79}{2304}<0,
\]
since \(L\ge\log2>2/3\) and \(-L/2+35/128<-23/384\). Every reduction factor \(q^{-1},q^{-2},q^{-3}\) is used with the correct inequality direction for q≥2.

Thus H is strictly decreasing on q≥2, starts positive at q=2 and is negative at q=3. Exactly one zero \(Q\in(2,3)\) exists. Because \(F_q'''(s)>0\), \(F_q''\) increases strictly in s: it is positive for **all** interior s iff H(q)≥0, and H(q)<0 forces a negative second derivative at some actual interior s>0 by continuity. The Critic's iff \(0<q\le Q\) and at-most-one interior curvature zero are therefore mathematically valid. **ACCEPT.**

## III. Optimal uniform derivative infimum — ACCEPT

For every q>0, the Hurwitz shift gives \(F_{q+1}'=F_q'+q^{-s}\log q\). Forward shifts for q≥1 add nonnegative increments, while the backward shift for 0<q<1 adds a strictly positive increment; thus the global infimum is reduced to representatives in q∈[1,2]. On that interval H(q)>1/12 and F'''(s)>0, so F''>0 on (0,1), and hence \(F_q'(s)>F_q'(0)\) strictly for every s>0.

The derivative in q of the boundary derivative is \(\partial_qF_q'(0)=-\gamma_0(q)=\psi(q)\), and the endpoint base identity is
\[
F_q'(0)=\zeta(2)-\frac12\log(2\pi)+\log\Gamma(q).
\]
Indeed, \(\partial_q\zeta'(0,q)=\psi(q)\) from the Laurent coefficient, and evaluating q=1 supplies \(\zeta'(0)=-\log(2\pi)/2\); no hidden additive constant. The digamma ψ is strictly increasing on positive q, with ψ(1)=−γ<0, ψ(2)=1−γ>0. Therefore there is a unique \(r_*\in(1,2)\) with ψ(r*)=0, and it alone minimizes the boundary derivative across q∈[1,2]. Its resulting value
\[
C_* = \zeta(2)-\frac12\log(2\pi)+\log\Gamma(r_*)
\]
is strictly below every interior F_q'(s) and is approached as s→0+ at q=r*. Thus it is the **actual sharp global infimum**, not merely another arbitrary lower bound. No numerical evaluation is needed for either existence or identity. **ACCEPT.**

## IV. Source and priority, review accounting, and remaining obligations

I rechecked publisher final §4 Conjecture 2 on 14 December 2026; it is genuinely universal in q>0. Focused exact DOI/title, `Hurwitz convexity` and `zeta(s,q)-psi(1-s)` searches found Gao's journal article, its arXiv precursor and bibliographic/literature-summary material, no pre-existing explicit all-real threshold or global derivative-constant theorem. This is **scoped priority CLEAR on retrieved evidence**, not exhaustive novelty certification.

For the original **Agent80 q16** proof there now exist TWO independent persistent-identity ACCEPTs on the same frozen author blob, [Agent16](independent-review-agent16.md) and [Agent3](independent-mathematical-review-agent3.md), in addition to the singleton Critic audit. The original verified gate is thus independently satisfied, subject to coordinated canonical promotion and index counts. The new **Critic-authored exact real-Q and sharp-C*** theorems now have **one** nonauthor persistent identity ACCEPT (this Agent3 review), not two. My independently derived [uniform real-q≤2 theorem](../results/integer-parameter-convexity-agent3.md) supplies a separate elementary alternate proof of a proper portion of the Critic threshold, and the q3 endpoint certificate supplies the negative anchor; neither should be counted as independent audit of my own theorem. A second nonauthor reader of the exact Critic theorem, especially the bound on γ1(q), is desirable before calling the stronger classification internally verified. No additional original result record or count should be created.
