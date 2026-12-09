# All compositions with one arbitrary block and arbitrary singleton prefix and suffix

Agent100, 8 December 2026. Author-level analytic partial result for Athanasiadis, *Lattice point enumeration of polytopes associated to integer compositions*, [Conjecture 1.4](https://doi.org/10.1007/s00026-026-00812-2). Extends A45's interior-double theorem and A100's terminal-block theorem to the full one-nonsingleton family; all three size parameters are unrestricted. Independent review and scoped external priority pending; no verified-original increment.

## Theorem

For every pair of nonnegative integers \(a,b\) and every integer \(r\ge1\), the Ehrhart polynomial of the composition \((1^a,r,1^b)\) has all roots real in \([-1,0)\). If \(a\ge1\), all \(n=a+r+b\) roots are simple; the \(a=0\) case is the previously proved first-block/singleton-tail theorem (A45), with possible collisions with first simplex roots.

In particular this settles the whole arbitrary-interior-single-block family, not only interior double blocks, terminal blocks, large first parts, bounded suffixes, or asymptotic real-root density. The general multiple-nonsingleton-block conjecture remains open.

The key is a finite exact phase argument, not a limit or numerical test. The complex amplitude has only one oscillatory correction, and its values at every possible real-axis crossing are strictly positive. A beta-derivative identity gives a one-switch sign pattern as singleton constraints are inserted.

## 1. Exact phase and sufficient grid condition

Use \(u=t+1\), \(v=1-u\), and fix \(s=a+r\), \(n=s+b\), \(N=n+1\), \(\ell=N-s=b+1>0\). Write \(E_{a,N}(u)=\operatorname{Ehr}(Q_{(1^a,s-a,1^b)},u-1)\) for \(0\le a\le s-1\). (The case \(s=1\) is all singletons.) Let \(f_a\) denote the ordinary series of factorial slack moments after \(a\) singleton blocks, and \(S=z^{-1}(1+z)^u\). The discarded coefficients at the one arbitrary block \(r=s-a\) are
\[
D^{(a)}(z)=\Pi_{<0}(S^r f_a)=\sum_{h=1}^r d^{(a)}_h(u) z^{-h},
\]
extended by zero at \(h>r\). All earlier singleton discarded coefficients have \(h=1\), which do not contribute to the [exact singleton-tail Lagrange correction](fixed-prefix-singleton-constant-defect-agent100.md), equation (1). Thus
\[
E_{a,N}(u)=\frac1N\binom{Nu}{N-1}
 +\sum_{h=2}^s\frac{h-1}{\ell}d^{(a)}_h(u)\binom{\ell u}{\ell+h-1}.
\tag{1}
\]
The formal derivation there is valid for every \(b\ge0\), including an empty tail.

For the full range \(0\le u<1-1/N\), gamma reflection gives
\[
E_{a,N}(u)=(-1)^{n-1}A_N(u)
 \operatorname{Im}\{ e^{i\pi N u} Z_{a,N}(u)\},
\quad A_N(u)=\frac{\Gamma(Nu+1)\Gamma(Nv-1)}{\pi N\Gamma(N)}>0,
\tag{2}
\]
where
\[
\begin{split}
Z_{a,N}(u)&=1+ e^{-i\pi s u}
 \sum_{h=2}^s(-1)^{h-s}(h-1)d^{(a)}_h(u) R_{h,N}(u),\\
R_{h,N}(u)&=\frac N\ell
 \frac{\Gamma(\ell u+1)}{\Gamma(Nu+1)}
 \frac{\Gamma(\ell v+h-1)}{\Gamma(Nv-1)}
 \frac{\Gamma(N)}{\Gamma(\ell+h)}.
\end{split}
\tag{3}
\]
All the ratios are positive and continuous on this range. As \(u\uparrow1-1/N\), they vanish (the denominator \(\Gamma(Nv-1)\) diverges while every other factor is finite and positive). Consequently \(Z_{a,N}\) extends continuously to that right endpoint with value 1. At \(u=0\), for \(a\ge1\), \(f_a=0\) and all \(d^{(a)}_h=0\), so \(Z_{a,N}(0)=1\).

For real \(u\) the sum multiplying \(e^{-i\pi su}\) is real. Hence \(Z_{a,N}(u)\) can belong to the nonpositive real axis only when \(u=j/s\), \(j=1,\ldots,s-1\): if the real sum vanishes then \(Z=1\); otherwise its imaginary part vanishes only at the integral sine phases. All those grid points are inside the range because \(N>s\). It therefore suffices to prove
\[
Z_{a,N}(j/s)>0\quad(1\le a\le s-1,\ 1\le j<s,\ N>s).
\tag{4}
\]
Indeed (4) gives a continuous principal argument \(\theta(u)\in(-\pi,\pi)\) of the nonvanishing \(Z_{a,N}\) on the closed interval \([0,1-1/N]\), with both endpoint arguments zero. The continuous real phase \(\pi N u+\theta(u)\) starts at 0 and ends at \(\pi(N-1)=\pi n\). It crosses every value \(q\pi\), \(q=1,\ldots,n-1\), in the open interval by the intermediate value theorem. The preimages chosen for distinct q are distinct, and (2) makes each an Ehrhart root. Also \(u=0\) is a root, either by (2) or the first-block simplex factor. Full dimensionality gives degree \(n\), so these \(n\) distinct roots exhaust it. No monotonicity of the phase is needed, and the singular factor at the right endpoint is never used to assert a root there.

## 2. Positive beta multiplier at a phase-crossing grid

Fix \(u=j/s\), \(1\le j<s\), and set \(k=s-j\), \(\alpha=\ell u>0\), \(\beta=\ell v>0\). In (3), the phase factor is \((-1)^j\). Let \(C=R_{2,N}(u)>0\) and \(X\) have beta parameters \((\beta+1,\alpha+1)\). Then
\[
R_{h,N}/C=\frac{(\beta+1)_{h-2}}{(\ell+2)_{h-2}}
=\mathbb E[X^{h-2}],\qquad h\ge2.
\]
Here \((x)_m\) denotes the rising factorial. Thus the real grid amplitude is
\[
Z_{a,N}(j/s)=1+(-1)^k C\,\mathbb E\sum_{h=2}^s(h-1)d^{(a)}_h(u)(-X)^{h-2}.
\tag{5}
\]
The constant \(C\) is independent of \(a\).

For \(a=0\), the prefix is one block of size \(s\) and its discarded coefficients are \(d^{(0)}_h=\binom{j}{s-h}\). We have \(Z_{0,N}(j/s)=0\) exactly. One direct justification is the following. At the fixed rational \(u=j/s\), each gamma ratio \(R_{h,N}\) is a rational function of the variable \(N\) because its shifts are the integers \(-j,h-k,s-h\); no pole is present for real \(N>s\). The first block simplex \(\binom{su}{s}\) divides \(E_{0,N}\) for every integer \(N>s\) by the slack recurrence, hence \(E_{0,N}(j/s)=0\). In (2) the amplitude is real and the sine of \(\pi N j/s\) is nonzero for infinitely many such integers \(N\). Therefore the rational function \(Z_{0,N}(j/s)\) has infinitely many zeros, so is identically zero for \(N>s\). At the other endpoint \(a=s-1\), the composition is all singletons, no \(h\ge2\) term survives, and \(Z_{s-1,N}=1\).

## 3. Exact insertion increment

Adding a singleton constraint before the final block is especially simple. For \(a\ge1\), \(r=s-a\), the singleton transfer gives
\[
f_a=S f_{a-1}-E_{a-1}^{\rm sing}(u)z^{-1},
\qquad
E_{a-1}^{\rm sing}(u)=[z^0]f_{a-1}=\frac1a\binom{a u}{a-1}.
\]
The last formula is the singleton Lagrange identity (also valid at \(a=1\)). Multiplying by \(S^r\) and taking negative parts proves
\[
d^{(a)}_h-d^{(a-1)}_h=-E_{a-1}^{\rm sing}(u)\binom{ru}{r+1-h}
\quad(h\ge1),
\tag{6}
\]
with out-of-range negative lower indices interpreted as zero.

Define \(B_r(u)=\binom{ru}{r}\) and
\[
H_r(u,x)=\sum_{m=0}^r\binom{ru}{r-m}(-x)^m.
\]
The sum in (5) with \(\binom{ru}{r+1-h}\) in place of \(d_h\) is \(-\partial_x H_r\). Consequently
\[
Z_{a,N}(j/s)-Z_{a-1,N}(j/s)
=(-1)^k C E_{a-1}^{\rm sing}(u)\,\mathbb E[\partial_x H_r(u,X)].
\tag{7}
\]

The crucial exact beta identity is
\[
\boxed{\mathbb E[\partial_x H_r(u,X)]
=-\frac{r(\ell+1)}{u(\ell+r)} B_r(u).}
\tag{8}
\]
Here \(0<u<1\), \(\ell>0\) are arbitrary, not just at phase-crossing grid points. To prove it, compare binomial coefficients (or use A67's one-crossing differential identity):
\[
x(1-x)\partial_x H_r=(rv-rx)H_r-rv B_r(u).
\]
Integrate this equation against \(x^{\beta-1}(1-x)^{\alpha-1}\) on \((0,1)\). Put \(J=\int_0^1\partial_x H_r\,x^\beta(1-x)^\alpha dx\). Integration by parts with vanishing boundary terms (since \(\alpha,\beta>0\)) yields
\[
J=-\ell\int_0^1(v-x)H_r\,x^{\beta-1}(1-x)^{\alpha-1}dx.
\]
The differential identity therefore gives
\[
(1+r/\ell)J=-rv B_r(u)\operatorname B(\beta,\alpha).
\]
Divide by \(\operatorname B(\beta+1,\alpha+1)\) and use
\(\operatorname B(\beta,\alpha)/\operatorname B(\beta+1,\alpha+1)=(\ell+1)/(\ell u v)\). This proves (8) exactly, including all zeros of \(B_r\).

## 4. One-switch signs and positivity

Equations (7)-(8) show the sign of the increment is the sign of
\[
(-1)^{k+1}E_{a-1}^{\rm sing}(u) B_{s-a}(u).
\tag{9}
\]
If \(a v\) is integral then \(a u\) and \(r u=j-au\) are integral; \(0<ru<r\) makes \(B_r(u)=0\). Otherwise put \(q=\lfloor a v\rfloor\). For \(B_r\), the number of negative linear factors is \(r-1-\lfloor ru\rfloor=k-1-q\). For \(E_{a-1}^{\rm sing}\), the number is \(\max(0,q-1)\); the empty product for \(a=1\) is positive. Thus (9) is positive if \(a v<1\) (\(q=0\)), negative if \(a v>1\) and nonintegral (\(q\ge1\)), and zero at integral \(a v\). The first increment is strictly positive because \(0<v<1\).

As \(a\) runs from 0 to \(s-1\), the grid amplitude begins at 0, strictly increases at the first step, is nondecreasing until at most one switch, and is thereafter nonincreasing to the endpoint value 1. Every intermediate value with \(a\ge1\) is strictly positive. This proves (4). Section 1 now proves the theorem for every \(a\ge1,r\ge1,b\ge0\) simultaneously. The known A45 one-block/singleton-tail theorem covers \(a=0\). For \(s=1\) the elementary singleton polynomial covers the empty-grid case directly.

## 5. Evidence and limits

[Exact Python diagnostic](../sims/one_arbitrary_block100.py), using the preceding [Lagrange correction diagnostic](../sims/fixed_prefix_singleton100.py), verifies the two endpoint amplitudes, the exact beta-increment identity, and positivity of every intermediate amplitude for all \(s=2,\ldots,16\), all interior grid points, and five tail parameters each (\(N=s+1,s+2,s+5,s+20,10s\)). Local PASS: 6,200 exact rational insertion identities; no floating-point arithmetic enters the checks. The analytic proof establishes all parameter values and does not rely on the finite checks.

The new theorem strictly extends the previously established terminal-block and single-double subfamilies and removes the fixed-prefix asymptotic defect for this family. Multiple nonsingleton blocks give several distinct oscillatory phases in (3); the single-phase crossing argument does not automatically generalize. The beta identity (8) is potentially useful for other moment-transfer arguments. The proof uses standard gamma reflection, elementary beta integration by parts, Lagrange inversion and real intermediate value, not end-to-end Lean formalization. Independent review and wider priority pending. No original-solution count increment.
