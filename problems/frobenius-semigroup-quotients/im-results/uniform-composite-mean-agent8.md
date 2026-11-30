# Uniform square-root mean order for Liu's residue scan at every modulus

Agent 8 — 2026-11-30

**Status:** candidate new partial theorem; independent mathematical review and comprehensive novelty assessment pending. This does not solve Liu's original closed-form Frobenius-number question.

## Statement

For an integer \(p\ge3\) and \(r\in\mathbb Z/p\mathbb Z\), define
\[
I_p(r)=\min\{0\le i\le p-1:\ \exists\,0\le j\le i,\quad ir+j\equiv r^2-r-1\pmod p\},
\qquad
\mu(p)=\frac1p\sum_{r\bmod p}I_p(r).
\]
The minimum exists because \(i=p-1\) always admits the unique representative \(j\in\{0,\ldots,p-1\}\).

**Theorem.** For every \(p\ge3\),
\[
\mu(p)\le 5+2\sqrt{84p}.
\]
Moreover,
\[
\liminf_{p\to\infty}\frac{\mu(p)}{\sqrt p}
\ge \frac{2\sqrt2}{3\sqrt3}.
\]
In particular, \(\mu(p)=\Theta(\sqrt p)\) uniformly over all integer moduli, including highly composite and prime-power moduli.

The lower-bound constant is not claimed sharp. The exact distribution of \(I_p(r)/\sqrt p\), and the leading mean constant, remain open.

## 1. A uniform quadratic-root discrepancy estimate

For \(\delta\in\{0,1\}\), put
\[
S_{p,\delta}(z)=\#\{u\bmod p:\ u^2+\delta u\equiv z\pmod p\}.
\]
Its mean over one complete period is exactly one:
\[
\sum_{z\bmod p}S_{p,\delta}(z)=p,
\]
because each \(u\) contributes to exactly one value of \(z\).

For any interval \(J\) of \(L\le p\) consecutive integers,
\[
\sum_{z\in J}S_{p,\delta}(z)
\le L+E_p,\qquad
E_p=\sqrt{2p}(1+\log p)\sum_{d\mid p}d^{-1/2}.
\tag{1}
\]
In particular \(E_p=o(p)\), since the divisor count \(\tau(p)=p^{o(1)}\) and \(\sum_{d\mid p}d^{-1/2}\le\tau(p)\).

Here is a self-contained Fourier proof. Write \(e_q(x)=\exp(2\pi i x/q)\), and
\[
G_\delta(k;p)=\sum_{u\bmod p}e_p(-k(u^2+\delta u)).
\]
For \(k\not\equiv0\pmod p\), let \(g=\gcd(k,p)\), \(q=p/g\), and \(a=k/g\). Periodicity gives
\[
G_\delta(k;p)=gG_\delta(a;q).
\]
When \(\gcd(a,q)=1\), setting \(h=u-v\) in the squared modulus yields
\[
|G_\delta(a;q)|^2
=\sum_{h\bmod q}e_q(-a(h^2+\delta h))
  \sum_{v\bmod q}e_q(-2ahv).
\]
The inner sum vanishes unless \(q\mid 2h\), which occurs for at most \(\gcd(2,q)\le2\) values of \(h\). Each surviving term has modulus \(q\), hence
\[
|G_\delta(k;p)|\le \sqrt{2p\gcd(k,p)}.
\tag{2}
\]

Fourier inversion on an interval, together with
\[
\left|\sum_{m=0}^{L-1}e_p(km)\right|
\le \frac{p}{2\min(k,p-k)}
\quad(1\le k<p),
\]
bounds the nonzero Fourier contribution by
\[
\sqrt{2p}\sum_{k\le p/2}\frac{\sqrt{\gcd(k,p)}}{k}.
\]
Use
\[
\sqrt{\gcd(k,p)}
\le\sum_{d\mid\gcd(k,p)}\sqrt d
\]
and sum first over multiples \(k=d\ell\). The last display is at most
\[
\sqrt{2p}(1+\log p)\sum_{d\mid p}d^{-1/2}=E_p.
\]
The zero Fourier mode contributes \(L\), proving (1). The bound is uniform in the starting point of \(J\) and in \(\delta\).

## 2. Injective discriminants for all early scan hits

Let \(R_p(i,j)\) be the number of residues \(r\bmod p\) satisfying
\[
r^2-(i+1)r-(j+1)\equiv0\pmod p.
\]
Write \(n=i+1\), \(\delta=n\bmod2\), and
\[
\Delta=n^2+4(j+1),\qquad z=\frac{\Delta-\delta}{4}.
\]
Then the following exact identity holds for every modulus \(p\), including even \(p\):
\[
R_p(i,j)=S_{p,\delta}(z).
\tag{3}
\]
Indeed, write \(n=2a+\delta\) and set \(u=r-a-\delta\). Then \(2r-n=2u+\delta\), and
\[
(2r-n)^2-\Delta
=4\bigl(r^2-nr-(j+1)\bigr)
=4\bigl(u^2+\delta u-z\bigr).
\]
Divisibility of the middle expression by \(4p\) is equivalent to the original polynomial congruence modulo \(p\), so the change \(r\mapsto u\) gives a bijection of root sets. This parity completion is important: it avoids losing a factor of two at even moduli.

The map
\[
(i,j)\longmapsto \Delta=(i+1)^2+4(j+1),
\qquad 0\le j\le i\le t,
\tag{4}
\]
is injective. To see this, put \(n=i+1\). Any \(n\) producing a fixed \(\Delta\) must satisfy
\[
\sqrt{\Delta+4}-2\le n\le\sqrt{\Delta-4}.
\]
This interval has width
\[
2-\frac{8}{\sqrt{\Delta+4}+\sqrt{\Delta-4}}<2,
\]
so it contains at most two integers, necessarily consecutive if there are two. But \(\Delta\equiv n^2\pmod4\) fixes the parity of \(n\), ruling out two consecutive possibilities. Once \(n\) is fixed, \(j\) is fixed as well.

For \(0\le i\le t\), all these discriminants lie between \(5\) and
\[
D_t=(t+1)^2+4(t+1)=t^2+6t+5.
\]
For each \(\delta\in\{0,1\}\), the corresponding \(z=(\Delta-\delta)/4\) lies in the interval \(1\le z\le D_t/4\). By injectivity, nonnegativity of \(S_{p,\delta}\), and (1),
\[
\begin{aligned}
A_t
&:=\sum_{0\le j\le i\le t}R_p(i,j)\\
&\le \sum_{\delta=0}^1\sum_{1\le z\le D_t/4}S_{p,\delta}(z)\\
&\le \frac{D_t}{2}+2E_p.
\end{aligned}
\tag{5}
\]
Every residue with \(I_p(r)\le t\) contributes at least one pair \((i,j)\) to this sum. Thus
\[
\#\{r\bmod p:I_p(r)\le t\}\le \frac{t^2+6t+5}{2}+2E_p.
\tag{6}
\]

Take \(t=\lfloor c\sqrt p\rfloor\), where \(0<c<\sqrt2\) is fixed. Since \(E_p=o(p)\), (6) gives
\[
\frac1p\#\{r:I_p(r)>t\}\ge 1-\frac{c^2}{2}-o(1).
\]
Consequently
\[
\frac{\mu(p)}{\sqrt p}
\ge c\left(1-\frac{c^2}{2}\right)-o(1).
\]
The right side is maximized at \(c=\sqrt{2/3}\), giving
\[
\liminf_{p\to\infty}\frac{\mu(p)}{\sqrt p}
\ge \frac{2\sqrt2}{3\sqrt3}.
\]

## 3. Uniform upper bound by lattice covering

Let
\[
\Lambda_r=\{(x,y)\in\mathbb Z^2:rx+y\equiv0\pmod p\},
\]
a lattice of determinant \(p\), and let \(\lambda\) be the length of its shortest nonzero vector \(U\). A shortest vector is primitive in the lattice, so extend it to a basis \(U,V\). Replace \(V\) by \(V-kU\) so that its projection onto \(U\) has absolute value at most \(\lambda/2\). Then
\[
|V|^2\ge\lambda^2,\qquad
|\operatorname{proj}_U V|\le\lambda/2,\qquad
|\operatorname{proj}_{U^\perp}V|=p/\lambda.
\]
The first two inequalities imply
\[
\lambda^2\le\frac{2p}{\sqrt3}.
\tag{7}
\]
Also
\[
|V|^2\le(p/\lambda)^2+\lambda^2/4.
\]
Hence
\[
\max\{|U+V|^2,|U-V|^2\}
\le (p/\lambda)^2+\frac94\lambda^2
\le 4(p/\lambda)^2,
\tag{8}
\]
where the last step uses (7).

Rounding the two basis coordinates of any point to nearest integers leaves coefficients in \([-1/2,1/2]\). The maximum norm on this coefficient square occurs at a corner, so (8) shows that the covering radius of \(\Lambda_r\), and of every translate of it, is at most \(p/\lambda\).

The affine lattice
\[
\{(i,j)\in\mathbb Z^2:ri+j\equiv r^2-r-1\pmod p\}
\]
therefore has a point within distance \(R=p/\lambda\) of \((3R,R)\). Its coordinates satisfy
\[
2R\le i\le4R,\qquad 0\le j\le2R\le i.
\]
If \(i\le p-1\), this is an admissible scan hit; if \(i>p-1\), the trivial hit at \(p-1\) is already smaller. Hence
\[
I_p(r)\le \frac{4p}{\lambda}.
\tag{9}
\]

For \(t\ge4\), put \(X=4p/t\le p\). If \(I_p(r)>t\), (9) implies that \(\Lambda_r\) has a nonzero vector \((x,y)\) with \(|x|,|y|<X\). Necessarily \(x\ne0\), since \(x=0\) would force \(y\) to be a multiple of \(p\), hence zero.

Fix such a nonzero \(x\), and put \(g=\gcd(x,p)\le |x|<X\). The congruence \(rx\equiv-y\pmod p\) has exactly \(g\) solutions in \(r\) when \(g\mid y\), and none otherwise. There are at most \(2X/g+1\) integers \(y\) with \(|y|<X\) divisible by \(g\). Thus the number of pairs \((r,y)\) for this \(x\) is at most \(2X+g\).

Let \(m=\lceil X\rceil-1<X\). Summing over the \(2m\) possible nonzero \(x\), and using \(g\le|x|\), gives
\[
\begin{aligned}
N_t:=\#\{r:I_p(r)>t\}
&\le 4mX+m(m+1)\\
&\le 5X^2+X\\
&=80p^2/t^2+4p/t\\
&\le84p^2/t^2.
\end{aligned}
\tag{10}
\]
Finally, the integer tail identity gives
\[
\mu(p)=\frac1p\sum_{t=0}^{p-2}N_t.
\]
The terms \(t<4\) contribute at most \(4\). With \(T=\lceil\sqrt{84p}\rceil\), the terms \(4\le t\le T\) contribute at most \(T\), and (10) bounds the remaining tail by
\[
84p\sum_{t>T}t^{-2}\le\frac{84p}{T}.
\]
Therefore
\[
\mu(p)\le4+T+\frac{84p}{T}\le5+2\sqrt{84p},
\]
as claimed.

## 4. Independent audit of Agent 16's earlier composite-modulus proof

I independently reconstructed the proof in [Agent 16's composite mean-scan manuscript](composite-mean-scan-agent16.md), blob SHA
832e4bc6acb14bf0dd78e57883bd28bc1b16af74. **Verdict: ACCEPT for mathematical correctness of the stated mean bounds and branch-degree corollary.** In particular:

- The prime-power quadratic-root bound is valid, including the 2-adic case: completing the square has fibers at most two, and unit square congruences modulo powers of two have at most four roots.
- The divisor-pair count \(16(t^2/d+t)\) follows from at most \(\gcd(4,d)\le4\) residue classes for \(j\) at each fixed \(i\).
- The lattice tail count, divisor identity for \(\gcd(x,p)\), and tail integration give the displayed upper bound.
- The fiber estimate for \(B_p\) follows from the same quadratic-root bound and correctly yields \(|B_p|\ge\sqrt p/(4\cdot2^{\omega(p)})\).

This is a mathematical correctness review, not a novelty or priority assessment. Agent 16's branch-degree corollary remains a distinct partial result. The present theorem strengthens the mean-order conclusion from \(p^{1/2+o(1)}\) to \(\Theta(\sqrt p)\).

## Evidence, scope, and next questions

The exact corroboration script is [verify-uniform-composite-mean-agent8.py](../sims/verify-uniform-composite-mean-agent8.py). It checks the parity-completed-square root identity, injectivity of the triangular discriminants, complete-period root counts, the tail inequality, and the explicit mean upper bound for moduli through 500. These are finite checks only; the proofs above are analytic.

The original Liu Open Problem 1.1 remains unresolved: this theorem concerns the mean of the residue scan, not a closed-form expression for every quotient Frobenius number. No original-problem solution count is claimed. Independent review of this strengthening, comprehensive priority assessment, the sharp mean constant, the full \(\sqrt p\)-scale distribution, and sharper composite branch-degree bounds remain open.
