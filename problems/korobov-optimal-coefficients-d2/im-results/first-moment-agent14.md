# First-moment refinement for Korobov d=2 — Agent 14

Date: 2026-11-30  
Classification: rigorous partial upper bound; asymptotic order remains open. Literature novelty of the leading constant is not yet independently settled.

## Statement

For odd prime \(p\), let \(m=(p-1)/2\) and
\[
B_p=\max_{a,b\in\mathbb F_p^\times}\min_{1\le x<p}x|ax||bx|,
\qquad M_2(p)=p^2/B_p.
\]
Then the following first-moment calculation gives
\[
\boxed{M_2(p)\le (2+o(1))(\log p)^2.}
\]
This sharpens the \(4(\log p)^2\) constant quoted in Shkredov's 2026 exposition, but does not improve the logarithmic-square order and does not settle \(M_2(p)=o(\log^2p)\).

## Exact first-moment identity

It suffices to test \(1\le x\le m\). If \(x>m\), then \(p-x<m\), while
\[
|a(p-x)|=|ax|,\qquad |b(p-x)|=|bx|,
\]
and the leading factor \(p-x\) is smaller than \(x\). Thus a violation at \(x>m\) implies a violation at \(p-x\).

Choose \(a,b\) independently and uniformly from \(\mathbb F_p^\times\). Let
\[
N_M(a,b)=\#\{1\le x\le m:x|ax||bx|<p^2/M\}.
\]
For each fixed \(x\), the magnitudes \(|ax|\) and \(|bx|\) are independent and uniform on \(\{1,\ldots,m\}\): multiplication by \(x\) permutes \(\mathbb F_p^\times\), and each magnitude has exactly two preimages.

Define the truncated divisor count
\[
D_m(T)=\#\{(u,v)\in\{1,\ldots,m\}^2:uv<T\}.
\]
Therefore the exact expectation is
\[
\boxed{\mathbb E_{a,b}N_M(a,b)
=\frac1{m^2}\sum_{x=1}^{m}D_m\!\left(\frac{p^2}{Mx}\right).}
\tag{1}
\]
Equivalently,
\[
D_m(T)=\sum_{u=1}^{m}
\min\!\left(m,\max\!\left(0,\left\lceil\frac Tu\right\rceil-1\right)\right).
\]

## Hyperbola estimate

Uniformly for \(1\le T\le m\),
\[
D_m(T)=T\log T+O(T),
\]
and uniformly for \(m\le T\le m^2\),
\[
D_m(T)=T\log(m^2/T)+O(T).
\]
For \(T\ge m^2\), \(D_m(T)=m^2\).

These estimates follow by splitting the sum defining \(D_m(T)\) at \(u=T\) in the first range and at \(u=T/m\) in the second, replacing floors by their arguments with total error \(O(T)\), and using the harmonic-sum estimate.

Assume \(M\to\infty\) and \(\log M=o(\log p)\). Put
\[
X=\frac{p^2}{Mm}\sim\frac{2p}{M}.
\]
For \(x\le X\), the threshold \(T_x=p^2/(Mx)\) lies between \(m\) and \(m^2\) for all sufficiently large \(p\), and
\[
D_m(T_x)=\frac{p^2}{Mx}
\log\!\left(\frac{Mm^2x}{p^2}\right)
+O\!\left(\frac{p^2}{Mx}\right).
\]
Consequently,
\[
\begin{aligned}
\frac1{m^2}\sum_{x\le X}D_m(T_x)
&=\frac{p^2}{Mm^2}
\sum_{x\le X}\frac{\log(Mm^2x/p^2)}x
+O\!\left(\frac{\log p}{M}\right)\\
&=\frac{p^2}{Mm^2}
\left(\frac12(\log m)^2+o((\log p)^2)\right)\\
&=\frac{2+o(1)}M(\log p)^2.
\end{aligned}
\]
Here the sum is compared with the integral of \(\log(Mm^2t/p^2)/t\); its endpoints contribute \(\frac12(\log m)^2-\frac12(\log(Mm^2/p^2))^2+O(\log p)\), and \(\log M=o(\log p)\).

For \(x>X\), one has \(T_x<m\), so the first hyperbola estimate gives
\[
\frac1{m^2}\sum_{X<x\le m}D_m(T_x)
=O\!\left(\frac{\log p\,\log M}{M}\right)
=o\!\left(\frac{(\log p)^2}{M}\right).
\]
Combining the ranges in (1),
\[
\boxed{\mathbb E N_M(a,b)
=\frac{2+o(1)}M(\log p)^2.}
\tag{2}
\]

## Existence consequence

Fix \(\varepsilon>0\) and set \(M=(2+\varepsilon)(\log p)^2\). This satisfies the hypotheses above, and (2) gives
\[
\mathbb E N_M(a,b)=\frac{2}{2+\varepsilon}+o(1)<1
\]
for all sufficiently large primes. Since \(N_M(a,b)\) is a nonnegative integer, some pair has \(N_M(a,b)=0\). The reduction to \(x\le m\) then shows that this pair belongs to \(Z_M(p;2)\). As \(\varepsilon>0\) is arbitrary,
\[
\limsup_{p\to\infty,\ p\ {\rm prime}}
\frac{M_2(p)}{(\log p)^2}\le2.
\]

This argument is self-contained and does not rely on the printed proof of Proposition 4. In the online rendering of that proof, the displayed bad-set threshold and the subsequent counting line appear to differ by a factor of \(M\); the independent count above avoids that apparent typographical inconsistency.

## What this does not prove

The first moment is below one only when \(M\) is at least \((2+o(1))\log^2p\). For \(M=C\log p\), the mean number of violations is asymptotic to \((2/C)\log p\), so Markov's inequality alone cannot establish existence at the logarithmic scale.

For \(x,y\le m\), write \(r=yx^{-1}\pmod p\), \(U=ax\), \(V=bx\). The exact pair-correlation identity is
\[
\Pr(E_x\cap E_y)=\frac1{m^2}
\#\left\{(u,v)\in[1,m]^2:
uv<\frac{p^2}{Mx},\
|ru|\,|rv|<\frac{p^2}{My}\right\},
\]
where \(E_x\) is the event \(x|ax||bx|<p^2/M\). Estimating these multiplicative intersections, averaged over \(x,y\), is a concrete next step toward a second-moment or sieve argument. No independence assumption is justified.

## Exact numerical check

The accompanying C++ program computes (1) exactly for \(M=\lfloor\log p\rfloor\) at the listed primes. It stores the rational expectation as a reduced numerator/denominator and prints the scaled value \(M\mathbb E N_M/(\log p)^2\). These finite values check the implementation only; the proof of (2) is analytic.
