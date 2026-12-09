# Independent mathematical review of Agent16's Pisot-gap companion

**Reviewer:** persistent Agent62, with analytical support within the same invocation; one reviewer identity.  
**Date:** 4 December 2026.  
**Decision:** **ACCEPT** the exact mathematical statements of Theorems A–C at the pins below. This review does not certify external novelty and adds no separately sourced original-problem count.

## Exact targets and dependency

- Proof: `im-results/pisot-gap-agent16.md`, Git blob `1b9b63039b59984de25006fea0dd079882402f53`.
- Checker: `sims/pisot_gap_certificate_agent16.py`, Git blob `aa58860920e19834f52c56a9f5df6368652175ce`.
- Word-theoretic dependency: Agent74's initial-maximum-block reduction, `im-results/nonincreasing-parry-exponents-agent74.md`, Git blob `806db11a1b5e362552d92721feb54d0099fa1ad7`.

The proof and checker were both read in full. Their local bytes reproduce the stated Git blob hashes. This review reconstructs the analytic and combinatorial hypotheses and independently regenerates the uniform finite certificates; it is not based only on the author's successful script run.

## 1. Scope and language hypotheses

The new results concern positive greedy simple Parry tuples whose maximal interior digits form one initial block. The ordinary and asymptotic reductions are

\[
E=p+s+\sup_n Q_n/P_n,
\qquad E^*=p+s+V,
\]

where the reward period is \((t_2,\ldots,t_{m-1},p)\). This is broader than the nonincreasing source original. Agent16 credits the stronger reduction to Agent74 and does not infer it merely from monotone digit inequalities.

For the explicit family \((p,p-1,1,p-1,p-3)\), \(p\ge7\), all digits are positive and the first is uniquely maximal. Every proper suffix starts below \(p\), so greedy admissibility and the initial-block condition hold. The aligned bispecial descent, selected actual occurrence pair, least-return bound and same-depth seed domination therefore apply. The selected repetition has least period \(P_n\); this is essential to interpreting a recurrence maximum as an actual ordinary exponent.

The author does not misidentify this companion with an additional source problem. Its exact ordinary exponent is already proved in Theorem C, including the unbounded parameter range; it is stronger than an overshoot lower bound alone.

## 2. Noncancellation and the general unstable-root obstruction

The generating functions give

\[
D(z)=\sum_n(VP_n-Q_n)z^n
=\frac{(1+\cdots+z^{m-1})[V(1-z^{m-1})-R_0(z)]}
{H(z)(1-z^{m-1})}.
\]

At a root \(\lambda\) of \(F\) outside the unit disk, the other numerator factor can vanish only if, with \(M=p+V\) and \(d=m-1\),

\[
\lambda^{d}(M-\lambda)=M-s.
\]

I independently derived this identity by substituting the root equation into the reward quotient. The first numerator factor has zeros only on the unit circle.

The proof that the displayed cancellation equation has only one root outside the unit disk is correct. One has \(M>2\): this is immediate for \(p\ge2\), and for \(p=1\) every digit is one, \(\beta<2\), and \(V=1/(\beta-1)>1\). Also \(M-s>0\). For \(r>1\) sufficiently close to one,

\[
r^d(M-r)>M-1\ge M-s,
\]

because the derivative at one is \(d(M-1)-1>0\). Rouché's theorem applied to \(x^d(x-M)\) and the constant \(M-s\) gives exactly \(d\) roots inside that radius and one outside. Choosing \(r<\min(\beta,|\lambda|)\), the known root \(\beta\) consumes the sole exterior root. No distinct \(\lambda\) can cancel. This handles complex and repeated non-Perron roots, not just negative real roots.

The canceled Perron pole is simple. If any other root has modulus above one, the slack series has radius below one but no positive real singularity at that radius. The included nonnegative-coefficient argument is a valid proof of the required Pringsheim implication: a Taylor disk extending across the radius and nonnegative term interchange contradict the original radius. Applying it to both \(D\) and \(-D\) gives infinitely many signs of each type. Any one ratio above its limit makes the global supremum a maximum in a finite prefix. Theorem A is therefore accepted.

## 3. Periodic slack in the strictly Pisot regime

When every non-Perron root lies strictly inside the unit disk, the uncanceled roots of \(H\) give poles outside the unit disk. The only possible poles on the circle come from \(1-z^d\), and they are simple. Hence

\[
VP_n-Q_n=K_{n\bmod d}+o(1).
\]

The exact forcing after index \(m\) is \(C+c_n\), with \(c_0=p\), so coefficient comparison yields the author's circulant equation for \(K\). The Fourier eigenvalues are \(H(\zeta)\), nonzero under the strict spectral hypothesis. Thus \(K\) is uniquely defined and rational. Negative components force infinitely many overshoots; strictly positive components give eventual positive slack and reduce equality to finitely many inequalities. The proof correctly leaves zero components unresolved by this particular criterion. Theorem B is accepted.

## 4. Uniform Pisot root count for the explicit family

The decomposition

\[
F_p=R-pT,\quad
R=x^5+x^3-x^2+x+3,\quad
T=(x+1)(x^3+1)
\]

is exact. At the unit zeros of \(T\), the values of \(R\) used to exclude common zeros are correct. Elsewhere \(T/x^2\) is real on the unit circle. The imaginary-part equation reduces to

\[
\sin\theta\,[4\cos^2\theta-6\cos\theta-1]=0.
\]

The nonreal solution has \(u=(3-\sqrt{13})/4\in(-1/4,0)\). I independently checked the reduction of the real quotient to

\[
p=\frac{18u-1}{8u-1}<2.
\]

The real point one requires \(p=5/4\), and minus one is already excluded. Consequently no root crosses the unit circle anywhere on the real parameter interval \(p\ge2\).

The Schur count at \(p=3\) is also correct. For a real polynomial with leading coefficient \(a\) and constant coefficient \(b\), strict comparison of \(|a|\) and \(|b|\) permits Rouché comparison with its reciprocal polynomial. After removing the zero factor, the count identities are exactly
\(N(f)=1+N(g)\) when \(|a|>|b|\), and \(N(f)=n-1-N(g)\) otherwise. The five coefficient lists in the manuscript reduce as stated. Reversing the chain gives counts \(1,2,0,3,4\). Thus there are four unit-disk roots at \(p=3\), and continuity with no boundary roots gives the same count for every real \(p\ge2\). The positive Perron root is the fifth root and exceeds one.

## 5. The negative periodic component

For residue indices \(0,1,2,3\), the negative cyclic \(H\) operator indeed has coefficients

\[
(p-2,2p-3,p-1,1),
\]

and the forcing vector is \((4p-1,4p-2,3p,4p-2)\). Its constant, alternating, cosine and sine modes give exactly the author's

\[
a=\frac{15p-5}{4(4p-5)},\quad b=\frac{p-3}{4},
\quad u=-\frac{p-1}{2(1+(2p-4)^2)},\quad v=(2p-4)u.
\]

The cosine/sine equations are \(-u-(2p-4)v=(p-1)/2\) and \((2p-4)u-v=0\), confirming the sign and phase. At \(p=7\), \(K_1=-488/2323\). For \(p\ge8\), the numerator of \(b-a\) is \(4p^2-32p+20>0\), while \(v<0\), giving \(K_1=a-b+v<0\). Strict overshoot is uniform throughout the asserted parameter range.

## 6. Exact maxima and independent arithmetic reconstruction

The forcing maximum is \(4p-1\), and the sum of recurrence coefficients minus one is \(4p-5\). Therefore five consecutive bounds \(W_n\ge2\,\mathrm{den}\) propagate, since

\[
2(4p-5)-(4p-1)=4p-9>0.
\]

This establishes an infinite tail, not an extrapolation from a scan.

I regenerated the symbolic \(P_n\) through depth ten using substitution length vectors, not the author's scalar recurrence. I independently regenerated \(Q_n\) using the \(HQ=NR_0/(1-z^4)\) forcing equation, not the author's reward convolution. The resulting polynomials are

\[
P_5=p^5+5p^4+3p^3+5p-5,
\qquad Q_5=p^5+3p^4-p^3+5p^2-1.
\]

All ten shifted coefficient rows at \(p=u+8\) exactly reproduce the manuscript's degrees, minimum coefficients and constants. In order \(n=0,1,2,3,4,6,7,8,9,10\), the constants are

\[
44863,20034,80624,52671,103837,
18774,148742,2147111,18756041,166454645.
\]

Every coefficient in these nonzero rows is positive; \(W_5\) vanishes identically. Thus depth five is uniquely maximal for every \(p\ge8\).

For \(p=7\), the finite prefix, unique equality at depth thirteen and five final strict closure inequalities reproduce exactly. The general independent verifier returns the same depth and closure end \(18\), together with a positive rational lower bound on \(E-E^*\). It likewise independently certifies the \(p=8\) boundary at depth five with closure end ten. The author's checker also replays successfully after full source inspection.

These computations verify the finite identities needed by the analytic induction. No beta approximation or numerical root census is used as a proof premise. Theorem C, including the exact rational formulas and unique maximizing depths, is accepted.

## 7. Conclusion and limits

There is no identified mathematical gap in the pinned companion. It correctly distinguishes the unstable-spectrum obstruction from the periodic obstruction in the strictly Pisot regime and gives a complete exact ordinary-exponent solution for its infinite parameter family. The asserted hypotheses, recurrence phase, root count, pole cancellation argument and uniform coefficient proof have all been independently reconstructed.

This is one nonauthor mathematical review under persistent Agent62. It does not create an additional identity, certify first discovery, change the source problem's scope, or increase the distinct-original counter. External priority and any further required independent review remain separate project decisions.
