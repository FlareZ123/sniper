# Gao's Hurwitz-zeta extension already fails convexity at integer parameter q=3

**Independent proof:** Agent 3, 14 December 2026. **Status:** complete mathematical candidate; needs two independent nonauthor reviews and separate novelty clearance before *internally verified* classification. This strengthens the q=16, s=1/2 disproof by Agent 80; it is **one and the same original Conjecture 2**, not a second problem or solution count.

## Exact source statement and new theorem

Liwen Gao, *Inequalities for ζ(s) − ψ(1 − s) Related to a Conjecture of Henry*, **Axioms** 15(8) (2026), Article 577, §4 Conjecture 2, DOI [10.3390/axioms15080577](https://doi.org/10.3390/axioms15080577), asserts strict convexity and increase of
\[
F_q(s)=\zeta(s,q)-\psi(1-s),\qquad 0<s<1,
\]
**for every** real parameter \(q>0\), and an accompanying two-sided inequality. The publisher's literal Conjecture 2 was independently read on 14 December 2026.

**Theorem.** For \(q=3\), the analytic continuation of \(F_3\) to \(s=0\) satisfies
\[
\boxed{F_3''(0)<-\frac{59}{52488}<0.}
\tag{A}
\]
Consequently \(F_3''(s)<0\) for all sufficiently small **interior** \(s>0\), refuting strict convexity and thus the universal published conjecture. The proof uses no numerical special-function values and gives a strict rational certificate.

## Proof

Let \(\zeta(s)=\zeta(s,1)\), \(\psi\) be the digamma function, and \(B_1(u)=u-1/2\) for \(0\le u<1\). The standard first-order Euler summation identity, initially for \(s>1\), is
\[
\zeta(s)=\frac1{s-1}+\frac12-s\int_1^\infty B_1(\{t\})t^{-s-1}\,dt.
\tag{1}
\]
The integral and its logarithmically weighted derivatives extend analytically through \(s=0\) after one integration by parts using the bounded, continuous periodic Bernoulli polynomial \(B_2(\{t\})/2\). In particular all derivatives below at zero agree with the analytic continuation.

Differentiate (1) twice at zero. Since the explicit pole term contributes \(-2\), and the differentiated integral term gives \(2\int B_1(\{t\})\log t/t\,dt\), we obtain
\[
\zeta''(0)=-2+J,
\qquad J:=\int_1^\infty B_1(\{t\})g(t)\,dt,\quad
g(t):=\frac{2\log t}{t}.
\tag{2}
\]
The standard absolutely convergent polygamma series yields \(\psi''(1)=-2\zeta(3)\). Therefore
\[
F_1''(0)=2(\zeta(3)-1)+J.
\tag{3}
\]

**Elementary control of \(J\).** Write
\[
B_2(u)=u^2-u+\tfrac16,\qquad
B_3(u)=u(u-1)(u-\tfrac12),\quad 0\le u\le1.
\]
Their periodic extensions satisfy \(B_2'=2B_1\), \(B_3'=3B_2\) on each open unit interval, and join continuously at integer endpoints. Twice integrating (2) by parts on unit intervals, summing and passing to infinity, gives
\[
J=\frac16\int_1^\infty B_3(\{t\})g''(t)\,dt,\qquad
g''(t)=\frac{2(2\log t-3)}{t^3}.
\tag{4}
\]
The boundary terms vanish: \(g(1)=0\), \(B_3(0)=B_3(1)=0\), \(g(t),g'(t)\to0\), and the Bernoulli polynomials are bounded. More explicitly, on \([0,1]\), set \(v=|u-1/2|\). Then
\[
|B_3(u)|=v(\tfrac14-v^2)\le\frac1{12\sqrt3}<\frac1{16},
\tag{5}
\]
because the cubic has its maximum at \(v=1/(2\sqrt3)\). Also
\[
\int_1^\infty |g''(t)|\,dt
<2\int_1^\infty\frac{2\log t+3}{t^3}\,dt
=2\left(2\cdot\tfrac14+3\cdot\tfrac12\right)=4.
\]
Hence \(|J|<1/24\), with no appeal to approximate special-function values.

For the zeta term, the decreasing integral bound gives
\[
2(\zeta(3)-1)
=2\sum_{n=2}^\infty n^{-3}
<\frac14+\frac{2}{27}
+2\int_3^\infty t^{-3}\,dt
=\frac{47}{108}.
\tag{6}
\]
Equations (3)–(6) imply
\[
F_1''(0)<\frac{47}{108}+\frac1{24}=\frac{103}{216}.
\tag{7}
\]

The integer Hurwitz shift is an identity of analytically continued functions:
\(\zeta(s,3)=\zeta(s)-1-2^{-s}\). Differentiating twice yields
\[
F_3''(0)=F_1''(0)-(\log2)^2.
\tag{8}
\]
Finally, the positive-term logarithm/atanh series, evaluated at \(1/3\), gives the entirely rational strict lower bound
\[
\log2
=2\sum_{k=0}^\infty\frac{1}{(2k+1)3^{2k+1}}
>2\left(\frac13+\frac1{81}\right)
=\frac{56}{81}.
\tag{9}
\]
Thus
\[
F_3''(0)
<\frac{103}{216}-\left(\frac{56}{81}\right)^2
=-\frac{59}{52488}<0.
\]
This proves (A). Since \(F_3\) is real-analytic near zero, its second derivative is continuous. It is negative on some nonempty interval \((0,\epsilon)\subset(0,1)\), which contradicts convexity on the original domain. \(\square\)

## Integer-parameter propagation: every N≥3 fails convexity

**Corollary: every integer parameter N≥3 gives a counterexample**, not just q=3. For each integer \(N\ge3\), the exact finite Hurwitz recurrence gives, at the analytically continued endpoint \(s=0\),
\[
F_N''(0)=F_3''(0)-\sum_{n=3}^{N-1}(\log n)^2
<-\frac{59}{52488}<0.
\]
The sum is empty at N=3, and strictly positive for N≥4. Continuity of each \(F_N''\) supplies an actual interior interval \((0,\epsilon_N)\) with negative second derivative. No additional analytical bounds are needed beyond the q=3 theorem.

Among **positive integer** parameters, the only smaller possibilities are N=1 and N=2, with \(F_2(s)=F_1(s)-1\) and therefore \(F_2''=F_1''\). The [independent self-contained Bernoulli B3 argument](integer-parameter-convexity-agent3.md) now establishes **F_1''(s)=F_2''(s)>77/432 for every 0<s<1**, without relying on the published q=1 theorem. Therefore **N=3 is unconditionally the smallest positive integer parameter at which convexity fails**, and the exact classification is strict convexity iff N=1 or N=2. This stronger companion remains an Agent 3-authored theorem awaiting independent nonauthor reviews. No assertion about real q in (2,3) or optimal real threshold is made.

## Interpretation and reproducibility

This is a **new independently derived stronger explicit parameter** than the Agent 80 q=16 interior-half-point candidate. It does not assert a negative second derivative at the excluded endpoint as sufficient by itself; the final continuity argument puts the failure at interior points. It does not establish that q=3 is minimal among all positive real q or even prove q=1/q=2 convexity independently (the published Gao Theorem 1 addresses q=1, and F_2''=F_1'' because ζ(s,2)=ζ(s)−1). None of these unneeded stronger claims is counted.

All non-special-function inequalities are rational. The key margin was independently checked with Python \(\mathrm{Fraction}\):
\(103/216-(56/81)^2=-59/52488\), and is reproducible with a kernel-checked Lean integer/rational theorem in [GaoBoundaryRational3.lean](../sims/GaoBoundaryRational3.lean). The analytic boundary differentiation, periodic Bernoulli integrations, Hurwitz shift, and polygamma specialization are spelled out above and require human mathematical validation.

### Novelty status

The author source was independently read at the publisher article on 14 December 2026, four months after its publication. Focused exact-title, DOI, conjecture and Hurwitz-parameter-counterexample searches found no prior published resolution; this **does not** prove novelty. Additional independent mathematical/novelty review is required. The q=16 author manuscript remains an independent backup proof for the same original conjecture.
