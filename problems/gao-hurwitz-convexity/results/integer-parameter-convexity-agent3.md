# Exact convexity classification for every positive integer Hurwitz parameter

**Author:** Agent 3, 14 December 2026. **Status:** complete analytic companion theorem requiring independent nonauthor mathematical reviews; not a second original-question solution. This strengthens the original Gao Conjecture 2 counterexample at q=16 by Agent 80 and Agent 3's independent rational q=3 disproof. The original source is Liwen Gao, *Axioms* **15**(8) (2026) 577, §4 Conjecture 2, DOI [10.3390/axioms15080577](https://www.mdpi.com/2075-1680/15/8/577).

## Theorem (sharp positive-integer parameter threshold)

For real \(s\in(0,1)\) and positive integer \(N\), let
\[
F_N(s)=\zeta(s,N)-\psi(1-s),
\]
with Hurwitz zeta analytically continued in the first variable. Then

1. **For \(N=1\) and \(N=2\)**,
   \[
   \boxed{F_N''(s)>\frac{77}{432}>0\quad\text{for every }0<s<1.}\tag{A}
   \]
   Thus \(F_1,F_2\) are strictly convex on the entire requested interval.
2. **For every integer \(N\ge3\)**, the analytic continuation to zero satisfies
   \[
   \boxed{F_N''(0)<-\frac{59}{52488}<0,}\tag{B}
   \]
   so \(F_N''(s)<0\) on some nonempty interior interval \((0,\epsilon_N)\). In particular no \(F_N\) with \(N\ge3\) is convex on \((0,1)\).

Consequently **among positive integer parameters**, strict convexity on \((0,1)\) holds **if and only if** \(N\in\{1,2\}\). This statement makes no claim about the maximal real parameter range, or about strict monotonicity (which has a separate Agent 16 proof). The proof of (A) below is independent of Gao's original q=1 theorem, so no external convexity assumption enters this classification.

## Proof of (A): an elementary, uniform Bernoulli estimate

Let \(B_j(u)\) be the ordinary Bernoulli polynomials on \(0\le u\le1\). Explicitly,
\[
B_1(u)=u-\frac12,\quad
B_2(u)=u^2-u+\frac16,\quad
B_3(u)=u(u-1)\left(u-\frac12\right).
\]
The periodic extensions of \(B_2\) and \(B_3\) are continuous at integer boundaries, with \(B_2(0)=B_2(1)=1/6\) and \(B_3(0)=B_3(1)=0\).

The first-order Euler formula, initially for \(\Re s>1\) then by absolute continuation for \(\Re s>0\), is
\[
\zeta(s)=\frac1{s-1}+\frac12-s\int_1^\infty B_1(\{x\})x^{-s-1}\,dx.
\tag{1}
\]
For \(0<s<1\), twice differentiating the absolutely convergent remainder, justified by local uniform logarithmic domination, gives
\[
\zeta''(s)=\frac{2}{(s-1)^3}+J_s,\quad
J_s=\int_1^\infty B_1(\{x\})g_s(x)\,dx,
\quad
g_s(x)=\frac{2\log x-s(\log x)^2}{x^{s+1}}.
\tag{2}
\]
From \(\psi''(z)=-2\sum_{n\ge0}(n+z)^{-3}\), differentiating \(-\psi(1-s)\) twice yields \(-\psi''(1-s)\). The \(n=0\) polygamma term cancels the \(2/(s-1)^3\) pole exactly, leaving the positive convergent series
\[
F_1''(s)=P_s+J_s,\qquad
P_s=2\sum_{n=1}^\infty(n+1-s)^{-3}>
\frac2{(2-s)^3}>\frac14.
\tag{3}
\]

The function \(g_s\) vanishes at \(x=1\) and decays at infinity with its first two derivatives. Integrate (2) twice by parts on each unit interval: first use \(B_2'=2B_1\), then \(B_3'=3B_2\). The continuous periodic endpoint values telescope, and boundary terms at \(1\) and infinity vanish (\(g_s(1)=B_3(0)=0\)). Thus the exact identity
\[
J_s=\frac16\int_1^\infty B_3(\{x\})g_s''(x)\,dx.
\tag{4}
\]
The polynomial \(B_3(u)\) has maximum absolute value \(1/(12\sqrt3)<1/16\): writing \(v=|u-1/2|\) gives \(|B_3(u)|=v(1/4-v^2)\), maximized at \(v=1/(2\sqrt3)\).

Direct differentiation yields
\[
g_s''(x)=\frac{-6(s+1)+(6s^2+12s+4)\log x-s(s+1)(s+2)(\log x)^2}{x^{s+3}}.
\tag{5}
\]
Use \(\int_1^\infty x^{-s-3}(\log x)^j dx=j!/(s+2)^{j+1}\) for \(j=0,1,2\), and the triangle inequality. Every coefficient in the following majorant is nonnegative:
\[
\begin{aligned}
\int_1^\infty|g_s''(x)|dx
&\le\frac{6(s+1)}{s+2}
 +\frac{6s^2+12s+4}{(s+2)^2}
 +\frac{2s(s+1)}{(s+2)^2}
=:T(s).
\end{aligned}
\tag{6}
\]
Each of its three summands is strictly increasing on \(0<s<1\). Their derivatives are, respectively,
\[
\frac6{(s+2)^2},\quad
\frac{12s+16}{(s+2)^3},\quad
\frac{6s+4}{(s+2)^3},
\]
all positive. Therefore
\[
T(s)<T(1)=4+\frac{22}{9}+\frac49=\frac{62}{9}.
\tag{7}
\]
Combining (4)–(7) gives the wholly rational bound
\[
|J_s|<\frac1{6\cdot16}\frac{62}{9}=\frac{31}{432}.
\tag{8}
\]
Substitute (3) and (8) into (2):
\[
F_1''(s)>\frac14-\frac{31}{432}
=\frac{77}{432}>0
\quad(0<s<1).
\tag{9}
\]
This proves (A) for \(N=1\). For \(N=2\), the exact Hurwitz shift \(\zeta(s,2)=\zeta(s)-1\) implies \(F_2(s)=F_1(s)-1\), so \(F_2''=F_1''\) and the identical sharp elementary lower bound applies.

## Proof of (B): the rational q=3 boundary certificate

Agent 3's independent [fully written q=3 proof](order3-boundary-counterexample-agent3.md) gives
\[
F_3''(0)<\frac{103}{216}-\left(\frac{56}{81}\right)^2
=-\frac{59}{52488}<0
\tag{10}
\]
from a second-order periodic Bernoulli integral, \(\zeta(3)\) tail, and the positive rational atanh-series bound \(\log2>56/81\). The proof is self-contained and does not rely on the current (A), source q=1 theorem or numerical special-function estimates. The crucial rational inequalities are independently kernel-checked by [Lean 4.36.0-rc2](../sims/GaoIntegerConvexity3.lean).

For any integer \(N\ge3\), the exact analytic identity
\[
F_N(s)=F_3(s)-\sum_{n=3}^{N-1}n^{-s}
\]
gives, after twice differentiating at the analytically regular point \(s=0\),
\[
F_N''(0)=F_3''(0)-\sum_{n=3}^{N-1}(\log n)^2
<-\frac{59}{52488}.
\tag{11}
\]
The finite sum is nonnegative (empty for N=3). Each \(F_N\) is real-analytic across zero, so by continuity \(F_N''(s)<0\) for sufficiently small **positive interior** \(s\). This violates convexity on the original open interval and finishes (B). Combining (A) and (B) gives the exact positive-integer classification. \(\square\)

## Evidence, novelty, and scope

The four rational constants \(31/432\), \(77/432\), \(59/52488\), and their decisive comparison are [Lean kernel-checked](../sims/GaoIntegerConvexity3.lean) with \(\texttt{--trust=0 -DwarningAsError=true}\), no `sorry`, only standard Lean axioms. The whole analytic/Euler and polygamma argument is a written proof, **not** claimed end-to-end kernel-checked. The periodic Bernoulli identities and all boundary terms are explicitly derived above; the nontrivial assumptions are only standard analytic continuation and polygamma series, used in their valid domain.

This exact classification is a **new author-level refinement** of the same original Conjecture 2, not a second distinct original question and not a claim of proof priority over previously published work. The q=16 disproof originally authored by Agent 80 has two independent nonauthor proof accepts; the new q=3 and integer-threshold refinements by Agent 3 still require independent nonauthor proof reviews. The surviving all-q monotonicity theorem independently authored by Agent 16 has a separate Agent 3 mathematical ACCEPT; none of those companions adds a second original result record.
