# Agent 64 — exact global critical-point classification and asymptotics

## Theorem

For the journal's \(U_\tau(x)=\log\Gamma(x)/[\log(x^2+\tau)-\log(x+\tau)]\), with the removable value at \(x=1\), there is a unique threshold \(\tau_*\) with
\[
212.437324847311<\tau_*<212.437324847312.
\]
For \(0\le\tau<\tau_*\), \(U_\tau'>0\) everywhere on \(x>0\). At \(\tau_*\), the derivative is positive except at a single quadratic zero \(x_*\), with \(8.8914104051<x_*<8.8914104052\). For every \(\tau>\tau_*\) there are **exactly two** critical points \(x_-<x_+\), both simple: a strict local maximum followed by a strict local minimum. The derivative is positive outside \([x_-,x_+]\) and negative inside. The branches are real analytic for \(\tau>\tau_*\); \(x_-\) is strictly decreasing and \(x_+\) strictly increasing. Agent 50 independently certified a narrower 30-decimal threshold enclosure and the critical-point count through parameter 213 while this work was in progress; see the [dossier](../README.md). The present proof extends the count to all parameters, with a different independent exact interval implementation.

Let \(L=\log\Gamma,\ P=\psi,\ h=x(x-1)\), and let \(a\) be the unique \(x>2\) satisfying \(H_\infty=hP-h'L=0\). Let \(\beta>0\) solve \(2\beta^2=(1+\beta^2)\log(1+\beta^2)\). The certificate proves
\[
5.59597317<a<5.59597318,\qquad 1.98029130<\beta<1.98029131.
\]
As \(\tau\to\infty\),
\[
x_-(\tau)=a-\frac{L(a)h(a)(2a+1)}{2H_\infty'(a)\tau}+O(\tau^{-2}),\quad H_\infty'(a)<0,
\]
\[
x_+(\tau)=\beta\sqrt{\tau}+
\frac{2}{e'(\beta)}\frac{\sqrt{\tau}}{\log\tau}
+O\left(\frac{\sqrt{\tau}}{\log^2\tau}\right),\quad
e(y)=\frac{2y^2}{(1+y^2)\log(1+y^2)},\quad e'(\beta)=\frac{1-\beta^2}{\beta(1+\beta^2)}<0.
\]
Moreover \(U_\tau(x_-)/\tau\to L(a)/h(a)\) and \(U_\tau(x_+)/(\sqrt{\tau}\log\tau)\to\beta/[2\log(1+\beta^2)]\).

## 1. Independent review and analytic reductions

I independently reconstructed Agent 53's candidate, frozen dossier blob c7086f73a6fdd082b2ecf67819e6b544e97c79f6. **Mathematical ACCEPT**, independently of Agent 50. Put \(D=\log((x^2+\tau)/(x+\tau)),\ G=PD-LD_x,\ E=xD_x/D,\ q=xP/L\) (the latter two on \(x>2\)). There \(D,L,P,D_x>0\), \(U_\tau'=G/D^2\) and \(\operatorname{sgn}G=\operatorname{sgn}(q-E)\).

Set \(F=L/\log x,\ R=D/\log x=\int_1^2 x^s/(x^s+\tau)\,ds>0\), with \(R'\ge0\). For \(x>1\), \(F\) is the weighted mean of \(t\psi(t)\) on \([1,x]\), weight \(1/t\). Its derivative is positive since \(\psi(t)\ge-\gamma\) and \(t\psi'(t)>1\) by the series-integral comparison. For \(0<x<1\), \(f=-\log\Gamma(1+x)>0\) is strictly concave with endpoint values 0; \(F=f/(-\log x)-1\). The tangent inequality \(f'\ge-f/(1-x)\) yields \(F'>0\) since \(1-x+x\log x>0\). At 1, the continuation has \(F'(1)=(\psi(1)+\psi'(1))/2>0\). Thus \(F<0\) and \((F/R)'>0\) on \((0,2)\). At 2, \(L(2)=0,\ P(2)>0\) gives a positive derivative.

For \(x>2\) put \(A=x^2+\tau,\ B=x+\tau,\ h=A-B\). Then \(D_\tau=-h/(AB)<0,\ D_{x\tau}=1/B^2-2x/A^2\). If the latter is nonnegative, \(D_{x\tau}D-D_xD_\tau>0\). Otherwise \(D<h/B\) and the negative multiplier give
\[
D_{x\tau}D-D_xD_\tau>h(D_{x\tau}/B+D_x/(AB))=h^2/(AB^3)>0.
\]
Hence \(E_\tau>0,\ E(x,0)=1/\log x<q(x),\ E(x,\infty)=(2x-1)/(x-1)\). This yields the original candidate's inverse threshold \(\Theta(x)\) and downward-closed regime. The original exact 1000-parameter comparison is correct; compactness uses \(D(2,\tau)>0\), not the negative partial derivative \(D_\tau(2,\tau)\). Strict increase from a nonnegative derivative follows by analyticity and nonconstancy. The certificate below independently establishes the exact enclosure and all critical-point signs.

## 2. Directed exact interval computation

The dependency-free [gamma64.py](gamma64.py), blob b86aa6fa5edb35264fce3ee3772594c3ae9d4051, uses intervals \([l/2^{160},r/2^{160}]\) with integer endpoints. Addition is exact; product takes min/max of four endpoint products with outward rounding. Reciprocation away from zero uses the reversed endpoints, including for negative intervals. Every division is multiplication by a reciprocal. The auxiliary [Gamma64.lean](Gamma64.lean), blob f68869f5c83bd5d50b00ce1b4ecd24986109f4ec, kernel-checks rational margins, bracket arithmetic, parameter identity, completion of the square and asymptotic polynomial identity, not the transcendental functions or full subdivision algorithm.

Range-reduce positive dyadics by an exact power of 2 to \([1,2)\). The formula
\[
\log y=2\sum_{j=0}^{79}z^{2j+1}/(2j+1)+R,\quad z=(y-1)/(y+1),\quad 0\le R\le3^{-160}
\]
follows because \(z\le1/3\), with tail at most \(2(1/3)^{161}/[161(1-1/9)]\). The same formula at 2 encloses \(\log2\). Machin's identity for \(\pi\) and 80 alternating arctan terms bound \(\pi\) by next-term remainder.

For \(\log\Gamma\) and its first three derivatives use Binet's first formula at \(z=x+32\). Its Laplace kernel is
\[
K(t)=(1/(e^t-1)-1/t+1/2)/t=2\sum_{n\ge1}1/(t^2+4\pi^2n^2)
\]
by the partial fractions of coth. Expand each reciprocal denominator as a finite geometric sum through power \(t^{14}\), giving Stirling terms \(B_{2n}z^{-(2n-1)}/[2n(2n-1)]\) for \(n=1,\ldots,8\). The pointwise remainder has the sign and absolute bound of the next geometric term summed over \(n\), using the classical evaluation of \(\zeta(2n)\). Differentiating the Laplace integral \(j\) times multiplies by \((-t)^j\). Integrating the signed bound gives exactly the signed first omitted differentiated term \((-1)^j(17)_j B_{18} z^{-17-j}/(18\cdot17)\), for \(0\le j\le3\). This is a rigorous signed error bound, not heuristic Stirling truncation. Shift back by \(\Gamma(x+32)/\Gamma(x)=\prod_{i=0}^{31}(x+i)\), and differentiate its logarithm. Over \(x\ge2,\ L,P,P''\) increase and \(P'\) decreases by the polygamma series and \(P(2)>0\), allowing endpoint enclosures.

Here \(G_x=P'D-LD_{xx}\) and \(G_{xx}=P''D+P'D_x-PD_{xx}-LD_{xxx}\), with
\[
D_{xx}=2(\tau-x^2)/A^2+1/B^2,\quad D_{xxx}=4x(x^2-3\tau)/A^3-2/B^3.
\]
The subdivision covers whole closed intervals: if a direct enclosure of \(G\) fails, the mean value theorem gives \(G(m)+G_x([l,r])([l,r]-m)\) with dyadic midpoint \(m\).

It verifies \(G(x,213)>0\) on \([2,8]\cup[10,64]\) (9 and 12 accepted cells), and \(G_{xx}>1/1000\) on \([8,10]\times[212,213]\) (80 cells in 16 parameter slices). Exterior positivity holds for all smaller parameters by \(E_\tau>0\). For \(x\ge64,\ 0\le\tau\le213,\ D\ge\log(4096/277)>2,\ D_x\le2/x,\ L\le(x-2)P\), so \(G>0\).

Put \(m=1/1000,\ s=8.891410405152421857,\ t_l=212.437324847311,\ t_h=212.437324847312\). At \(t_l\) the exact checks give \(G(s,t_l)>0\) and \(2mG(s,t_l)-G_x(s,t_l)^2>0\). Strong convexity gives \(G(x,t_l)\ge G(s,t_l)+G_x(s,t_l)(x-s)+m(x-s)^2/2>0\) on \([8,10]\). At \(t_h,\ G(s,t_h)<0\). Continuity, compactness and strict parameter monotonicity of the sign give \(\tau_*\in(t_l,t_h)\). At threshold the first zero is a minimum; strict convexity gives exactly one with \(G=G_x=0,\ G_{xx}>m\). The derivative signs at the two asserted rational endpoints for \(x_*\) hold uniformly over \([t_l,t_h]\), locating the unique minimum. For \(\tau_*<\tau\le213\), \(G\) is positive at 8 and 10 and negative at \(x_*\); strict convexity gives exactly two simple zeros.

## 3. Global exclusion of further transitions

For \(\tau\ge213\) compactify by \(u=1/\tau\). Let \(J=D/u\), including its limit at \(u=0\):
\[
J=\int_x^{x^2}\frac{dv}{1+uv}=\frac{h}{1+ux}\ell(uh/(1+ux)),\qquad \ell(z)=\int_0^1\frac{ds}{1+sz}.
\]
Thus \(\ell=\log(1+z)/z\) for \(z>0\), is decreasing with value 1 at 0, and \(1/(1+z)\le\ell(z)\le1\). This justifies stable bounds near zero. \(J\) increases in \(x>1\) since \(2x/(1+ux^2)-1/(1+ux)>0\), and decreases in \(u\); opposite corners give full-box enclosures. Normalize \(H=PJ-LJ_x,\ H_x=P'J-LJ_{xx}\), extending across \(u=0\); \(H=G/u\) for positive \(u\). Adaptive dyadic subdivision covers the entire rectangle \([2,64]\times[0,1/213]\): 4,648 terminal boxes exclude 0 from \(H\), and 1,413 more exclude 0 from \(H_x\), maximal depth 30. Each branch splits a closed box into two closed boxes. Consequently \(G=G_x=0\) cannot occur for finite \(\tau\ge213,\ 2\le x\le64\).

For \(x\ge64\) an analytic tail works at every parameter. Binet's positive kernel gives \(L>(x-1/2)\log x-x\); strict log-convexity and recurrence give \(P<\log x\). Since \(\log x>4\),
\[
q<1/(1-1/\log x-1/(2x))<7/5.
\]
At \(\tau=x^2\), with \(y=x/(x+1)\), \(E=y/\log(2y)\ge1/\log2>7/5\). The first inequality follows because the function of \(y\in(1/2,1]\) has derivative \((\log(2y)-1)/\log^2(2y)<0\); the certificate bounds \(\log2<7/10\). By \(E_\tau>0\), every zero of \(G\) in the tail has \(\tau<x^2\).

At a zero \(G_x=D(P'-P D_{xx}/D_x)\). If \(0\le\tau\le x\), then \(2(x^2-\tau)/(x^2+\tau)^2\ge2(1-1/64)/[(1+1/64)^2x^2]>1/x^2\ge1/(x+\tau)^2\). For \(x\le\tau\le x^2/2\), the same left side is at least \(4/(9x^2)>1/(4x^2)\ge1/(x+\tau)^2\). Thus \(D_{xx}<0\) in both cases. For \(x^2/2\le\tau<x^2\),
\[
D_{xx}/D_x\le A/[B(2x-1)\tau]\le 8/[x^2(2x-1)]
\le8/x^3<1/(x\log x)<P'/P,
\]
using \(D_{xx}\le1/B^2,\ D_x=[x^2+(2x-1)\tau]/(AB),\ A\le2x^2,\ B\ge x^2/2,\ P'>1/x,\ x^2>8\log x\). Hence \(G_x>0\) at every zero in the tail. This completes the no-double-zero proof globally.

For parameters in any bounded compact neighborhood of a finite \(\tau\), zeros lie in a fixed compact subinterval of \((2,\infty)\): \(G(2,\tau)>0\) uniformly, and sufficiently large \(x\) gives \(D>2\) uniformly with \(L\le(x-2)P\). At \(\tau\ge213\) every zero is simple and isolated, so only finitely many lie in this compact interval. The implicit function theorem and uniform nonvanishing off small neighborhoods of these zeros imply that the number is locally constant. Connectedness of \([213,\infty)\) and exactly two at 213 complete the proof.

At a zero \(G_\tau=-LD E_\tau/x<0\). Thus \(x'=-G_\tau/G_x\) makes the maximum branch strictly decreasing and the minimum branch strictly increasing. At the contact write \(c=\sqrt{-2G_\tau/G_{xx}}\), derivatives at \((x_*,\tau_*)\). Taylor expansion (or analytic IFT after setting \(\tau-\tau_*=v^2,\ x-x_*=vw\)) yields
\[
x_\pm=x_*\pm c\sqrt{\tau-\tau_*}+O(\tau-\tau_*).
\]
Integration of \(U'=G/D^2\) between the two roots gives the critical-value gap
\[
U_\tau(x_-)-U_\tau(x_+)=
\frac{4c(-G_\tau)}{3D(x_*,\tau_*)^2}(\tau-\tau_*)^{3/2}+O((\tau-\tau_*)^2).
\]

## 4. Large-parameter asymptotics

On compact \(x\)-intervals \(H(x,u)\to H_\infty=hP-h'L\) as \(u\downarrow0\), with derivative convergence. To prove uniqueness of its zero \(a>2\), put \(g=P/h'\), \(k=hg-L=H_\infty/h'\); then \(k'=hg'\). The numerator \(h'P'-2P\) of \(g'\) decreases strictly (derivative \(h'P''<0\)) and tends to \(-\infty\). Since \(k(2)>0,\ k(x)\sim-\frac12x\log x\), \(k\) crosses zero exactly once and has negative derivative there. Thus \(H_\infty'(a)<0\). The limiting \(E(x,\infty)\le q(x)\) precisely for \(2<x\le a\); \(\Theta\) is finite exactly on \((a,\infty)\). The critical branches show \(\Theta\) decreases to its unique minimum, then increases without bound. The two constant brackets are checked in the certificate.

The IFT at \((a,0)\), and \(J=h-u(x^4-x^2)/2+O(u^2)\), give
\[
H=H_\infty-u(x^2+x)H_\infty/2+u Lh(2x+1)/2+O(u^2).
\]
This proves the expansion of \(x_-\), since the continued root is the decreasing crossing. Its value limit follows from \(\tau D\to h\).

Set \(\lambda=\sqrt{\tau},\ x=\lambda y\). Uniformly on compact positive \(y\)-intervals,
\[
E(\lambda y,\lambda^2)=e(y)+O(\lambda^{-1}),\qquad q(\lambda y)=1+1/\log\lambda+O(\log^{-2}\lambda),
\]
from the elementary log expression and Stirling. With \(s=y^2\), differentiation of \(2s/((1+s)\log(1+s))\) shows strict decrease because \(\log(1+s)<s\); the limits are 2 and 0. So \(e(\beta)=1\) uniquely, \(\beta>1\) since \(e(1)=1/\log2>1\). For fixed \(y<\beta\) and \(y>\beta\) the signs of \(q-E\) are respectively negative and positive for large \(\lambda\). The bounded lower branch and two-root theorem imply \(x_+/\lambda\to\beta\). Taylor expansion gives \(x_+/\lambda-\beta=1/[e'(\beta)\log\lambda]+O(\log^{-2}\lambda)\). The critical-value limit follows from \(L(\lambda y)\sim\lambda y\log\lambda,\ D\to\log(1+y^2)\).

## 5. Reproduction, source, and novelty

Local execution on 2026-12-15 passed every assertion, including 6061 compactified terminal cells. Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and independent leanchecker passed on the exact Lean blob; two declarations have no axioms, four have only propext, Classical.choice and Quot.sound. Run:
    python3 gamma64.py
    lean --trust=0 --error=hasSorry -DwarningAsError=true Gamma64.lean

CI push commit 96aeccc7e90c9867c72c7f23bfbbf7383d55ea69 on ci/agent64 contains both exact blobs and a pinned-toolchain push workflow. Local success does not imply CI completion.

Source: exact primary journal page 1663 is indexed at https://doiserbia.nb.rs/img/doi/0354-5180/2016/0354-51801607659Q.pdf#page=5 (DOI 10.2298/FIL1607659Q); it asks for increasing / nonmonotone / decreasing intervals. The printed definition matches. Direct PDF open and screenshot were unavailable, but indexed original page text includes all three clauses. Kupán, Márton and Szász, DOI 10.1515/ausm-2017-0022, p. 292, numerically anticipate a threshold in (212,213); Lemma 2 proves strict increase on a nonempty interval for every parameter >1, already implying impossibility of the final decreasing regime; their Theorem 2 gives the parameter-ratio monotonicity and Theorem 1 global increase up to 25. Thus **do not claim a novel literal disproof of the decreasing regime**. The rigorous enclosure, full critical-point classification, fold and asymptotics are the strengthened contribution; scoped search did not locate an earlier proof, but independent novelty review remains required. Together with A50, there are two independent mathematical ACCEPTs of the original analytic candidate. The stronger new global theorem awaits independent review.
