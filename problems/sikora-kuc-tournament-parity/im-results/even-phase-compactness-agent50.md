# Even-coefficient phase compactness lemma

**Status:** proved here as an analytic supporting lemma; it is not a proof of the local Poisson finite-difference bridge or the global Conjecture 9.1 extraction.

Let
\[
E_m(a,b)=\operatorname{Re}(1+ia)^{2m}+\operatorname{Im}(1+ib)^{2m}
\qquad(m\ge 0).
\]
These are the unnormalised even Taylor coefficients of
\[
F_0(t)=\cosh(t)\cos(at)+\sinh(t)\sin(bt),
\]
since \((2m)![t^{2m}]F_0=E_m(a,b)\).

## Theorem

For real \(a,b\), if \(E_m(a,b)\ge0\) for every integer \(m\ge0\), then \(a=b=0\). Equivalently, every nonzero phase pair has a strictly negative even coefficient. Consequently, on every compact annulus
\[
K_{C,\epsilon}=\{(a,b): |a|,|b|\le C,\ \max(|a|,|b|)\ge\epsilon\},
\]
there are finite constants \(N=N(C,\epsilon)\) and \(\eta=\eta(C,\epsilon)>0\) such that
\[
\forall(a,b)\in K_{C,\epsilon},\quad
\min_{0\le m\le N}E_m(a,b)\le-\eta.
\]
Thus the odd-coefficient family is not needed for this particular phase-identification/compactness step.

## Proof

Write
\[
r_a=(1+a^2)^{1/2},\quad r_b=(1+b^2)^{1/2},\quad
\theta_a=2\arctan(a),\quad\theta_b=2\arctan(b).
\]
Then
\[
E_m(a,b)=r_a^{2m}\cos(m\theta_a)+r_b^{2m}\sin(m\theta_b).
\]

We use two elementary rotation facts. For \(\theta\in(-\pi,\pi)\setminus\{0\}\), both \(\cos(m\theta)\) and \(\sin(m\theta)\) are bounded above by a negative constant for infinitely many positive integers \(m\). For irrational \(\theta/(2\pi)\), this follows from density of the rotation orbit. For rational \(\theta/(2\pi)\), the period is at least three; averaging over one period gives mean zero, and neither sequence is identically zero, so each has a negative value that repeats periodically. Also, for nonzero \(\theta\in(-\pi,\pi)\), the sequence \(\cos(m\theta)\pm\sin(m\theta)\) takes a negative value: use density in the irrational case; in the rational case its mean over a period is zero while its value at \(m=0\) is 1.

There are three cases.

1. If \(r_a>r_b\), then \(a\ne0\), so \(\theta_a\not\equiv0\pmod{2\pi}\). Choose infinitely many \(m\) with \(\cos(m\theta_a)\le-\delta\) for some \(\delta>0\). Along these indices,
\[
r_a^{-2m}E_m=\cos(m\theta_a)+(r_b/r_a)^{2m}\sin(m\theta_b)
\le-\delta+(r_b/r_a)^{2m}<0
\]
for all sufficiently large chosen \(m\).

2. If \(r_b>r_a\), then \(b\ne0\). Choose infinitely many \(m\) with \(\sin(m\theta_b)\le-\delta\). Then
\[
r_b^{-2m}E_m=(r_a/r_b)^{2m}\cos(m\theta_a)+\sin(m\theta_b)
\le(r_a/r_b)^{2m}-\delta<0
\]
for all sufficiently large chosen \(m\).

3. If \(r_a=r_b\), then \(|a|=|b|\). If the pair is nonzero, write \(\theta=2\arctan(a)\ne0\). When \(b=a\),
\[
r_a^{-2m}E_m=\cos(m\theta)+\sin(m\theta);
\]
when \(b=-a\),
\[
r_a^{-2m}E_m=\cos(m\theta)-\sin(m\theta).
\]
The rotation fact above gives a negative value in either case.

At \((a,b)=(0,0)\), one has \(E_m=1\) for all \(m\). This proves the first assertion.

For the uniform assertion, for each point of the compact set \(K_{C,\epsilon}\), choose one index \(m\) with \(-E_m>0\). By continuity, the same strict inequality holds on an open neighbourhood of that point. A finite subcover supplies finitely many indices; let \(N\) be their maximum. The continuous function
\[
(a,b)\longmapsto\max_{0\le m\le N}(-E_m(a,b))
\]
is strictly positive everywhere on the compact set, hence has a positive minimum \(\eta\). This is the claimed uniform finite witness. \(\square\)

## Explicit low-degree consequence near the identified phase

Once the compactness step forces \(|c_0|,|c_1|\le 1/10\), the first useful limiting coefficients are uniformly positive:
\[
\begin{aligned}
f_{0,0}&=1,\\
f_{0,2}&=\operatorname{Re}(1+ic_0)^2+\operatorname{Im}(1+ic_1)^2
       =1-c_0^2+2c_1\ge 79/100,\\
f_{1,1}&=\operatorname{Re}(1+ic_1)+\operatorname{Im}(1+ic_0)
       =1+c_0\ge 9/10,\\
f_{1,3}&=\operatorname{Re}(1+ic_1)^3+\operatorname{Im}(1+ic_0)^3
       =1-3c_1^2+3c_0-c_0^3\ge 67/100.
\end{aligned}
\]
Thus, after the proposed finite-difference approximation is independently justified with error smaller than (say) (1/4) in these unnormalised coefficients, the four corresponding discrete coefficients are bounded away from zero. This is the precise local positivity step that would yield positive atoms at counts 0, 2, 1 and 3. The approximation/error implication itself is not proved here.

## Relevance and limits

The candidate low-deficiency argument in Issue #6610 proposes two bounded phase parameters \((c_0,c_1)\) and limiting even coefficients
\[
f_{0,2m}=E_m(c_0,c_1).
\]
The theorem above rigorously supplies the compactness substep: if all limiting even coefficients are nonnegative, the only possible phase pair is the origin; on a bounded parameter set away from the origin, finitely many even coefficients already detect a negative value with a uniform margin.

This result does **not** establish that small parity-phase deficiency forces those finitely many coefficients to be nearly nonnegative. That implication still requires the exact finite-difference/Poisson approximation with uniform error bounds and the correct treatment of the nonzero unary mean. Nor does it resolve the selection bias caused by the random private region \(B_i\), the Mecke/Palm disintegration, or the light-complement extraction. It is a proved analytic component only; no claim is made about Conjecture 9.1 or any original-problem solution count.
