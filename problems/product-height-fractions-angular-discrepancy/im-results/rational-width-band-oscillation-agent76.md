# Fixed rational multiplicative widths: deep product-height bands detect zeta zeros

**Status:** new author-level partial theorem; independent mathematical review and external-priority assessment pending. This is not a solution of the original rational upper-bound question and does not change the verified-solution count. It extends the existing dyadic-width (lambda=2) noncancellation argument to every fixed rational multiplicative width.

## Theorem

Fix a rational number lambda=u/v>1 in lowest terms, with positive integers u>v. For an integer k>=2, let

\[
A_{k,lambda}(X)=\#\{(p,q)\in\mathbb N^2:(p,q)=1,\ kp\le q<lambda kp,\ pq\le X\},
\]

and set

\[
E_{k,lambda}(X)=A_{k,lambda}(X)-\frac{3\log lambda}{\pi^2}X.
\]

The slope interval is exactly (1/(lambda k),1/k]; the condition k>=2 makes p<q automatic.

For every nontrivial zero rho of the Riemann zeta function, write s0=rho/2 and sigma0=Re(s0). There is a threshold K(rho,lambda) such that for every integer k>=K(rho,lambda), the Dirichlet series

\[
P_{k,lambda}(s)=\sum_{\substack{(p,q)=1\\kp\le q<lambda kp}}(pq)^{-s}
\]

has a pole at s=s0 of exactly the multiplicity of rho. Consequently, for every delta>0,

\[
E_{k,lambda}(X)\ne O(X^{sigma0-delta}).
\]

The leading coefficient is also quantitatively nondegenerate on the critical line. Write rho=beta+i gamma and use the functional equation
\[
\zeta(rho-1)=\chi(rho-1)\zeta(2-rho).
\]
Since Re(2-rho)=2-beta>1, absolute convergence of 1/zeta gives \(|\zeta(2-rho)|\ge1/\zeta(2-beta)\). Stirling's formula gives \(|\chi(rho-1)|\asymp_beta |gamma|^{3/2-beta}\), hence
\[
\left|\frac{\zeta(rho-1)}{s_0-1}\right|
\gg_beta |gamma|^{1/2-beta}\qquad(|gamma|\ge1).
\]
In particular, for critical-line zeros (beta=1/2) the leading coefficient is bounded below by a positive constant independent of the zero height. A single Euler--Maclaurin step on t in [1,2] gives M_rho=O_beta((1+|gamma|)^2), and the displayed remainder constant C_rho has the same quadratic growth. Combining these bounds with the functional-equation lower bound gives the explicit polynomial estimate
\[
K(rho,lambda)\ll_{beta,lambda}v^{1-beta}(1+|gamma|)^{3/2+beta}.
\]
In particular, on the critical line K=O_lambda(v^(1/2)(1+|gamma|)^2).

If rho is simple, the Landau residue gives the explicit bound

\[
\limsup_{X\to\infty}\frac{E_{k,lambda}(X)}{X^{sigma0}}
\ge \left|\frac{F_k(s_0)-F_{lambda k}(s_0)}{2s_0\zeta'(rho)}\right|,\qquad
\liminf_{X\to\infty}\frac{E_{k,lambda}(X)}{X^{sigma0}}
\le-\left|\frac{F_k(s_0)-F_{lambda k}(s_0)}{2s_0\zeta'(rho)}\right|.
\]

By (3), this lower-bound constant is \(\gg_{rho,lambda} k^{1-sigma0}\). In particular, fixing the certified simple critical-line zero used in the existing all-integer-band theorem, every rational lambda>1 has all sufficiently deep bands (1/(lambda k),1/k] with unconditional two-sided Omega(X^(1/4)); the normalized oscillation constant is \(\gg_{rho,lambda}k^{3/4}\).

## Smoothed zero-free equivalence

For a fixed rational lambda>1 define

\[
S_{k,lambda}(X)=\sum_{\substack{(p,q)=1\\kp\le q<lambda kp}}e^{-pq/X}.
\]

Fix theta in [1/4,1/2), and let K be any unbounded set of integers k>=2. The same Mellin-contour argument as for the dyadic bands gives the equivalence

\[
\left(\forall k\in K,\quad S_{k,lambda}(X)=\frac{3\log lambda}{\pi^2}X+
O_{k,lambda,\epsilon}(X^{theta+\epsilon})\ \text{for every }\epsilon>0\right)
\quad\Longleftrightarrow\quad
\zeta(\rho)\ne0\text{ whenever }\Re(\rho)>2theta.
\]

For the forward implication, any zero with Re(rho)>2theta is detected by every sufficiently large k, and an unbounded K contains such a k. For the reverse implication, (4) has no pole in Re(s)>theta other than the main pole at 1; the apparent pole at s=1/2 is removable. The finite Hurwitz-zeta representation and Euler--Maclaurin remainder give polynomial vertical growth for fixed k, while Gamma(s) in the Mellin inversion decays exponentially, so the contour shifts to theta+epsilon. The same equivalence holds for the fixed-upper-endpoint families (1/n,b] with any fixed rational b in (0,1), along any unbounded set of n. At theta=1/4 these smoothed estimates are equivalent to RH. This is a smoothed statement only; it does not establish the corresponding unsmoothed quarter-power upper bound.

## Proof

For real x>=1 define, initially for Re(s)>1,

\[
F_x(s)=\sum_{p\ge1}p^{-s}\sum_{q\ge xp}q^{-s}.
\]

For m=ceil(y) and y>=1, Euler--Maclaurin gives, locally uniformly for Re(s)>0, s!=1,

\[
\sum_{q\ge m}q^{-s}=\frac{m^{1-s}}{s-1}+\frac12m^{-s}+O_s(m^{-sigma-1}),\qquad sigma=Re(s).
\]

Write m=y+delta, where delta=ceil(y)-y lies in [0,1). Taylor expansion, with the second derivative bounded by a constant depending only on s times y^(-sigma-1), gives

\[
\sum_{q\ge y}q^{-s}=\frac{y^{1-s}}{s-1}+\left(\frac12-delta\right)y^{-s}+O_s(y^{-sigma-1}).
\]

Apply this with y=xp, multiply by p^(-s), and sum over p. The remainder is absolutely summable because sum p^(-2sigma-1) converges. Thus

\[
F_x(s)=\frac{x^{1-s}}{s-1}\zeta(2s-1)+x^{-s}C_x(2s)+R_x(s),
\tag{1}
\]

where

\[
c_x(p)=\frac12-\bigl(\lceil xp\rceil-xp\bigr),\qquad
C_x(w)=\sum_{p\ge1}c_x(p)p^{-w},
\]

and R_x is holomorphic for Re(s)>0, with R_x(s)=O_s(x^(-sigma-1)) on compact subsets of that half-plane.

If x=c/v is rational with positive integers c,v, then c_x(p) is periodic in p with period v: it depends only on (cp) mod v. A periodic Dirichlet series is a finite linear combination of Hurwitz zeta functions, so C_x(w) is meromorphic for Re(w)>0, with its only possible pole there at w=1. At a fixed nontrivial zero rho, C_{lambda k}(rho) is finite. More importantly, as k varies, its coefficient pattern depends only on k mod v; there are only v possible patterns. Hence

\[
\sup_{k\ge1}|C_{lambda k}(rho)|<\infty.
\tag{2}
\]

For integer k, ceil(kp)-kp=0, so C_k(w)=zeta(w)/2. In particular C_k(rho)=0.

Set s0=rho/2. Subtract (1) at x=k and x=lambda k. Using (2), R_x(s0)=O_{rho,lambda}(x^(-sigma0-1)), and zeta(rho)=0, we obtain

\[
F_k(s0)-F_{lambda k}(s0)
=\frac{k^{1-s0}(1-lambda^{1-s0})}{s0-1}\zeta(rho-1)
+O_{rho,lambda}(k^{-sigma0}).
\tag{3}
\]

Both factors in the leading constant are nonzero. Indeed, the functional equation and the Euler product in Re(2-rho)>1 show zeta(rho-1)!=0; and

\[
|1-lambda^{1-s0}|\ge lambda^{1-sigma0}-1>0.
\]

Thus the leading term in (3) has magnitude at least c_{rho,lambda} k^(1-sigma0) for a fixed positive constant, whereas the error is O(k^(-sigma0)). It follows that (3) is nonzero for every sufficiently large integer k.

For Re(s)>1, homogeneity of the band under (p,q)=(d p',d q') gives

\[
P_{k,lambda}(s)=\frac{F_k(s)-F_{lambda k}(s)}{\zeta(2s)}.
\tag{4}
\]

The right side supplies the meromorphic continuation to a neighborhood of s0. Since zeta(2s) has a zero at s0 with the same multiplicity as rho, and (3) is nonzero for k>=K(rho,lambda), (4) has a pole of exactly that multiplicity.

The residue at s=1 is log(lambda)/(2 zeta(2))=3 log(lambda)/pi^2, yielding the stated main term. For rational endpoints the existing elementary Möbius/PNT estimate gives E_{k,lambda}(X)=o(X). Moreover, the only possible positive-real singularity of the continuation of (4), other than s=1, is the apparent singularity at s=1/2 coming from the periodic Dirichlet series C_x(2s); it is removable after division by the simple pole of zeta(2s). Therefore the Mellin transform of E_{k,lambda} has no positive-real pole after its s=1 main pole is removed. The existing Landau oscillation lemma for this setting gives the two-sided conclusion at a simple zero. The weaker failure of every O(X^(sigma0-delta)) bound follows directly by integrating E(X)X^(-s-1) and contradicting the pole at s0.

## Formal and computational scope

[Lean support](../sims/RationalBandGeneralization76.lean) checks the exact endpoint-residue facts used above: the boundary coefficient is periodic with period v, depends only on c mod v, and its numerator lies between -v and v. It compiles with Lean 4.36.0-rc2; all reported dependencies are standard propext, Classical.choice, and Quot.sound. It also checks the exact integer/half-integer residue patterns and the rational inequalities used in the k>=40 threshold. This formalizes discrete endpoint arithmetic only, not Euler--Maclaurin, zeta continuation, the certified zeta-value bounds, or Landau's lemma.

## What this does not settle

- It gives a lower obstruction for an infinite family of rational bands with each fixed rational multiplicative width; it does not prove the conjectured O(X^(1/4+epsilon)) upper bound.
- The threshold K(rho,lambda) is not numerically evaluated here; an explicit value can be obtained by bounding the finitely many Hurwitz-zeta values for the residue patterns modulo v.
- It does not settle noncancellation for every fixed small rational band. The existing lambda=2 theorem is stronger at that point: it detects the same certified simple zero for every integer k>=1.
- No converse to RH, no new complete solution count, and no external novelty claim are asserted.

The natural next step is to make the finite periodic boundary term effective (or exploit its residue-class structure to treat small k) and then investigate whether a Voronoi/exponent-pair treatment can improve the unsmoothed upper bound for primitive rational sectors.
